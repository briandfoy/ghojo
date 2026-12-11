# Mock GitHub API for engine tests (design, 2026-12-11)

## Intent

A Mojolicious app that stands in for `api.github.com`, so the tests
can check how `Ghojo::Engine` handles every kind of response GitHub
can send, without a token, a network, or a live target. The owner's
reason: "test how the engine handles each kind of response."

Many open to-do items (`docs/superpowers/2026-12-10-todo.md`) are
about responses live GitHub won't produce on demand: `null` or no
body where `{}` is expected (91, 110, 118, 136), a 409 with a body
(89, 124), a 302 that isn't a download (104), a 301 (108), rate
limits, and server errors. The mock makes each of those a canned,
repeatable response.

## Goals

* Every branch of `Ghojo::Engine`'s `_result`, `_error` and
  `_download_p` can be reached by some request to the mock.
* A test picks the response by the value it gives a path
  placeholder, such as
  `users_get_by_username( username => 'mock-rate-limited' )`. Any
  Plumbing method with a placeholder can be driven into any scenario.
* The same app runs two ways (owner's decision):
  * in the test's process, with no port: the test makes a
    `Mojo::UserAgent`, sets `$ua->server->app( $app )`, and passes
    that `ua` to `Ghojo->new`;
  * as a real web server on a port. Ghojo gets the host and port
    from its `base_url`, such as `http://127.0.0.1:3000`, as it does
    today. No engine change.
* A test that passes in process passes against the running server.

## Non-goals

* Mocking individual endpoints realistically. The mock doesn't know
  which operation a request is for, and doesn't check the request
  against the schema.
* Generating routes or bodies from `schema/2026-03-10.json`.
* Replacing the live tests of the Plumbing sections.
* State across requests (a budget that counts down, a resource that
  is created then fetched). A test that needs it adds its own route
  to the app (see "Extending").
* Recording or checking what the engine sent (body encoding, escaped
  `/`, `Content-Length`). Useful later, not part of this.
* Slow responses and timeouts: the engine has no timeout setting yet.

## Anti-goals

* A test that passes because of the mock's default answer rather
  than the scenario it asked for. An unknown scenario name must not
  look like any real scenario.
* Canned bodies copied from the schema's examples: those examples are
  the source of the `null` versus `{}` confusion.

## Constraints

* The design doc's constraints apply: Perl v5.40, Mojolicious and
  core modules only, no `class` feature.
* The app is test support, not part of the shipped library.
* The project's test rules apply: tests under `t-v2/`, fixtures
  inline, Test::More calls without parentheses, `diag` only on
  failure.

## Approaches

| Approach                                     | Trade-offs                                                                                                                                                                 |
| -------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **A. One catch-all route, scenario in path** | Any endpoint can produce any failure from one table. Success bodies don't know the endpoint, so tests pick an endpoint whose `returns` fits the canned body.               |
| B. Hand-written routes per real endpoint     | Explicit, but each failure case is another route, and only the endpoints given routes are covered. Tests endpoints more than the engine.                                    |
| C. Routes generated from the schema          | Most realistic, but the schema's examples carry the `null`/`{}` problems, and it is far more than testing the engine needs.                                                 |

The owner picked A.

## How it works

### Where it lives (my call)

One Mojolicious::Lite file, `t-v2/bin/mock-github`, ending in
`app->start`. It runs as a server with
`perl t-v2/bin/mock-github daemon -l http://127.0.0.1:3000`, and a
test loads it in process with
`Mojo::Server->new->load_app( 't-v2/bin/mock-github' )`. A small
helper in `t-v2/lib/` (name left to the builder) makes the `ua` and
the Ghojo object, so a test is one line.

### Choosing a scenario

The mock looks at the request's path segments from left to right and
uses the first one that names a scenario:

* A segment starting with `mock-` names a scenario by word, such as
  `mock-rate-limited`.
* A segment that is a whole number from 400 to 599, or 204, 205 or
  304, names the plain status scenario for that code (my call), so
  placeholders that take ids work too: `account_id => 404` gets a
  404. Plain 4xx and 5xx scenarios send GitHub's usual error body
  for that status (`{"message": ..., "documentation_url": ...}`);
  204, 205 and 304 send no body. Other numbers are not scenarios: a
  1xx would leave the client waiting forever, and 2xx and 3xx need
  bodies or headers that only the named scenarios give.
* A `mock-` segment the table doesn't know gets status 418 with the
  message `Unknown mock scenario <name>` (my call). No named
  scenario uses 418, and the number 418 is excluded from the numeric
  rule, so only a misspelled name produces it. Since several real
  scenarios also end in `Unclassified`, every engine test checks the
  status as well as the error class (my call), so a misspelling
  fails.

The token can name a scenario too (my call): a token of
`mock-<name>` applies that scenario to every request that names none
in its path. This is the only way to reach `/rate_limit`, which has
no placeholder, so it is how a test makes `Ghojo->new` fail.

With no scenario anywhere:

* `GET /rate_limit` answers a canned, healthy rate limit, so
  `Ghojo->new` starts.
* Anything else gets GitHub's 404 `Not Found` body.

Every response, as on GitHub, carries `X-RateLimit-Limit`,
`X-RateLimit-Remaining`, `X-RateLimit-Reset`, `X-RateLimit-Used` and
`X-RateLimit-Resource`, with healthy values unless the scenario sets
them.

### The scenarios

Names are the builder's to settle; this is the list of cases the
engine distinguishes, and each needs one.

Errors, with the result the engine gives today:

| Scenario                 | Response                                                                    | Engine result         |
| ------------------------ | --------------------------------------------------------------------------- | --------------------- |
| needs auth               | 401, `Bad credentials`                                                      | `NeedsAuth`           |
| rate limited             | 403, `X-RateLimit-Remaining: 0`, `X-RateLimit-Reset` a minute ahead         | `RateLimited`         |
| secondary rate limit     | 403 with `Retry-After: 60`                                                  | `RateLimited`         |
| too many requests        | 429 with `Retry-After: 60`                                                  | `RateLimited`         |
| 429 without headers      | 429, no rate-limit or `Retry-After` header                                  | `Unclassified`        |
| missing scope            | 403, `X-Accepted-OAuth-Scopes: repo`, `X-OAuth-Scopes: read:user`           | `MissingScope`        |
| not found                | 404                                                                         | `NotFound`            |
| conflict                 | 409 with a JSON body carrying extra fields (like `pulls/merge-async`'s)     | `Unclassified`        |
| gone                     | 410                                                                         | `Unclassified`        |
| validation               | 422 with an `errors` array                                                  | `Validation`          |
| server errors            | 500, 502, 503                                                               | `ServerError`         |
| error with no JSON       | 500 with an HTML body                                                       | `ServerError`         |
| connection dropped       | the connection closes with no response (how is the builder's call)          | `ServerError`         |

Successes and success-shaped surprises. The mock doesn't know the
endpoint, so each test calls an endpoint whose `success` and
`returns` make the case it wants:

| Scenario              | Response                                                          |
| --------------------- | ----------------------------------------------------------------- |
| user                  | 200, one hand-written user object                                 |
| users                 | 200, a JSON array of two user objects                             |
| wrapped list          | 200, two users under `items`, with `total_count`                  |
| strings               | 200, a JSON array of plain strings                                |
| mixed list            | 200, a JSON array with a string, a number, `null` and an object   |
| empty object          | 200, `{}`                                                         |
| object with fields    | 200, `{"a": 1}` (for `empty_object` mismatches)                   |
| null                  | 200, body `null`                                                  |
| no body               | 200, empty body                                                   |
| not JSON              | 200, `text/html` body                                             |
| 201, 202              | the status with the user object                                   |
| 204, 205              | no body                                                           |
| 204 with body         | 204 that sends a body anyway                                      |
| 304                   | no body                                                           |
| 301                   | `Location` to another mock path                                   |
| 302 download          | `Location` to a mock path serving fixed bytes and a Content-Type  |
| 302 without Location  | 302 with no `Location`                                            |
| 302 to a failure      | `Location` to a mock path that answers 404, or one answering 500  |
| paged                 | 200, the users array with a `Link: <...>; rel="next"` header      |

Canned bodies are written by hand, small, and kept in the app file.
They hold only fields the matching `Ghojo::Type` accepts, so a
success scenario gives no warnings.

### Extending

The app is an ordinary Mojolicious::Lite app, so a test that needs
something the table lacks (a budget that counts down, a specific
endpoint's body) adds a route to the app object before the catch-all
is reached, or the builder provides a hook for it. Which of these is
the builder's call.

## Tests

* `t-v2/mock/` (name left to the builder) tests the app by itself
  with `Test::Mojo`: each scenario's status, headers and body, the
  left-to-right choice, numeric segments, the token scenario, the
  unknown name, and the defaults.
* An engine test runs every scenario through a Ghojo call and checks
  the error class or result, and the HTTP status, with
  `Local::Test::Ghojo`. These replace nothing; they add offline
  coverage.
* The calls go through a test-only module under `t-v2/lib/`, loaded
  with Ghojo's `namespaces`, whose endpoint entries are made for each
  case: one entry per needed combination of `success`, `returns`,
  `list`, `list_key`, `map` and `media_types` (my call). Real
  Plumbing entries are stubs for some shapes (the 302 downloads) or
  still changing, so tying the engine tests to them would leave
  branches unreachable and break the tests for reasons that have
  nothing to do with the engine. A few real Plumbing calls, such as
  `users_get_by_username`, also run, as a check that the mock works
  with real entries.
* Every engine test checks what the engine does today, including the
  cases the to-do list leaves open: a 301 (item 108), a 302 that
  isn't a download (104), `null` or no body for `empty_object` (91,
  110, 118, 136), a 409 body that isn't surfaced (89, 124), and a
  `Link` header that isn't followed (14, 15). Each such test has a
  comment naming its to-do item, and changes when that item is
  settled. (Owner's decision.)
* One test starts the app as a server on a free port and runs a few
  scenarios through `base_url`, to keep the two modes the same. The
  owner runs the tests.

## Left to the builder

* Scenario names, the helper's name, and the test file names.
* How the connection-dropped scenario closes the connection.
* How tests add their own routes.
* The test-only module's name and the exact entries it needs.
* Which real Plumbing calls the smoke check uses.
