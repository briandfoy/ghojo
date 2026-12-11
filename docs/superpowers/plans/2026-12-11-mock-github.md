# Mock GitHub API Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use
> superpowers:subagent-driven-development (recommended) or
> superpowers:executing-plans to implement this plan task-by-task.
> Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** A Mojolicious::Lite app that answers like `api.github.com`
with canned responses chosen by path placeholder values, and tests that
run every branch of `Ghojo::Engine` through it.

**Architecture:** One catch-all route reads the path segments left to
right (then the token) for a scenario name and renders that scenario
from one table in `t-v2/bin/mock-github`. A helper in `t-v2/lib/`
loads the app in process and makes a `Local::Test::Ghojo` tester for
it. A test-only Plumbing/Porcelain pair gives Ghojo one method per
response shape the engine handles, so tests don't depend on real
entries.

**Tech Stack:** Perl v5.40, Mojolicious (Lite, `Test::Mojo`,
`Mojo::Server`, `Mojo::Server::Daemon`), Test::More.

**Spec:** `docs/superpowers/specs/2026-12-11-mock-github-design.md`

## Global Constraints

* Perl v5.40, Mojolicious and core modules only, no `class` feature.
* Test-only code: everything lives under `t-v2/`; nothing in `lib-v2/`
  changes. No engine change.
* Tests under `t-v2/`, fixtures inline (no `__DATA__`), Test::More
  calls without parentheses, `diag` only on failure, a failed sanity
  subtest ends with `or do { diag ...; done_testing; exit 1 }`.
* Postfix dereference (`$h->%*`, `$a->@*`); `carp` in `.pm` files,
  never `warn`; method POD sits right above its sub; after
  `my $class = ...` the class name isn't written again.
* Canned bodies are written by hand and hold only fields the matching
  `Ghojo::Type` accepts. Nothing is copied from `schema/`.
* The engine tests check what the engine does today. A test for an
  open to-do item has a comment naming the item.
* Claude doesn't run `perl` or `prove`; the owner does. Claude runs
  `podchecker`. Commit only when the owner says to.

## Review Focus

* A placeholder value with an escaped `/` (`a%2Fb`) must not split
  into two segments or stop the scan: Task 1 tests
  `/repos/a%2Fb/mock-gone` gives 410.
* A query string never names a scenario: Task 1 tests
  `/users/x?s=mock-needs-auth` gives the default 404.
* Every method, not only GET, gets the scenario: Task 1 tests
  `POST` and `DELETE` to `/users/mock-needs-auth` give 401.
* A segment that only contains `mock-` (`not-mock-user`) is not a
  scenario: Task 1 tests it gives the default 404.
* A token in either form GitHub accepts (`Bearer x`, `token x`) names
  a scenario, and an unknown token name gets the 418: Task 1 tests
  all three.

---

## File structure

| File                                         | Responsibility                                                        |
| -------------------------------------------- | --------------------------------------------------------------------- |
| `t-v2/bin/mock-github`                       | The app: scenario table, choosing a scenario, rendering it, POD       |
| `t-v2/lib/Local/Mock/GitHub.pm`              | Load the app in process; make a `ua` and a `Local::Test::Ghojo`        |
| `t-v2/lib/Local/Mock/Plumbing/Shapes.pm`     | Test-only endpoint table, one entry per response shape                |
| `t-v2/lib/Local/Mock/Porcelain/Shapes.pm`    | Installs the Shapes table into Ghojo                                  |
| `t-v2/mock/app.t`                            | The app alone, with `Test::Mojo`                                      |
| `t-v2/mock/errors.t`                         | Error scenarios through Ghojo                                         |
| `t-v2/mock/successes.t`                      | Success shapes and surprises through Ghojo                            |
| `t-v2/mock/daemon.t`                         | A few scenarios against the app listening on a real port              |

## Decisions made in this plan

1. **Scenario names** are the table in Task 1 and Task 2. Every name
   starts with `mock-`.
2. **The canned user** is
   `{ login => 'mock-user', id => 1, node_id => 'U_mock1', type => 'User', site_admin => false, created_at => '2026-01-01T00:00:00Z' }`.
   The second user in lists is the same with `login => 'mock-user-2'`,
   `id => 2`, `node_id => 'U_mock2'`.
3. **Healthy rate-limit headers** on every response unless the
   scenario sets them: `X-RateLimit-Limit: 5000`,
   `X-RateLimit-Remaining: 4999`, `X-RateLimit-Used: 1`,
   `X-RateLimit-Reset:` now + 3600, `X-RateLimit-Resource: core`.
4. **Error bodies** are
   `{ message => ..., documentation_url => 'https://docs.github.com/rest' }`.
   A numeric scenario's message is
   `Mojo::Message::Response->default_message( $code )`.
5. **Redirect targets are scenarios too.** The download target is
   `/mock-downloads/mock-file`, and the failing targets are
   `/mock-downloads/404` and `/mock-downloads/500`, so no extra routes
   exist. `Location` is an absolute URL built from the request URL.
6. **The catch-all route is named `scenario`.** A test adds its own
   route ahead of it by removing it, adding its route, and adding it
   back (`$r->find('scenario')->remove`, then `$r->add_child`).
7. **`Local::Mock::GitHub->app` loads a fresh app every call**, so a
   test that adds a route changes only its own copy.

---

### Task 1: The app: choosing a scenario, defaults, and errors

**Files:**
- Create: `t-v2/bin/mock-github`
- Test: `t-v2/mock/app.t`

**Interfaces:**
- Produces: `t-v2/bin/mock-github`, loadable with
  `Mojo::Server->new->load_app( 't-v2/bin/mock-github' )` and runnable
  with `perl t-v2/bin/mock-github daemon -l http://127.0.0.1:3000`.
  The catch-all route is named `scenario`. The scenario table is a
  file-level `%Scenarios` hash: name => hash ref with `code`, and
  optional `headers` (hash ref), `json`, `body` plus `type`
  (Content-Type), `location` (path, made absolute when rendered),
  `drop` (true: close the connection).

The error scenarios (each also carries the healthy headers unless
listed):

| Name                        | Code | Headers and body                                                            |
| --------------------------- | ---- | --------------------------------------------------------------------------- |
| `mock-needs-auth`           | 401  | message `Bad credentials`                                                   |
| `mock-rate-limited`         | 403  | `X-RateLimit-Remaining: 0`, `X-RateLimit-Used: 5000`, Reset now + 60        |
| `mock-secondary-rate-limit` | 403  | `Retry-After: 60`; message `You have exceeded a secondary rate limit`       |
| `mock-too-many-requests`    | 429  | `Retry-After: 60`                                                           |
| `mock-429-bare`             | 429  | no rate-limit headers and no `Retry-After`                                  |
| `mock-missing-scope`        | 403  | `X-Accepted-OAuth-Scopes: repo`, `X-OAuth-Scopes: read:user`                |
| `mock-not-found`            | 404  | message `Not Found`                                                         |
| `mock-conflict`             | 409  | message `Conflict`, plus `details => { uuid => 'mock-uuid' }`               |
| `mock-gone`                 | 410  | message `Gone`                                                              |
| `mock-validation`           | 422  | message `Validation Failed`, `errors` with one `missing_field` on `title`   |
| `mock-server-error`         | 500  | message `Server Error`                                                      |
| `mock-bad-gateway`          | 502  | message `Bad Gateway`                                                       |
| `mock-unavailable`          | 503  | message `Service Unavailable`                                               |
| `mock-html-error`           | 500  | `text/html` body `<html><body>Server Error</body></html>`                   |
| `mock-drop`                 | none | closes the connection without a response                                    |

- [ ] **Step 1: Write the failing tests in `t-v2/mock/app.t`**

`my $t = Test::Mojo->new( Mojo::Server->new->load_app( 't-v2/bin/mock-github' ) );`
Subtests and their assertions:

* `sanity`: the app loads and is a `Mojolicious` object; ends with the
  `or do { diag; done_testing; exit 1 }` form.
* `default rate limit`: `GET /rate_limit` gives 200 and JSON with
  `/resources/core/limit` 5000 and `/resources/search/limit` 30.
* `default not found`: `GET /users/octocat` gives 404 and
  `/message` `Not Found`.
* `healthy headers`: `GET /users/octocat` has
  `X-RateLimit-Limit` 5000, `X-RateLimit-Remaining` 4999,
  `X-RateLimit-Resource` `core`, and a `X-RateLimit-Reset` greater
  than `time`.
* One subtest per error scenario above: `GET /users/<name>` gives its
  code and its headers and `/message`. `mock-rate-limited`'s
  `X-RateLimit-Reset` is within 5 seconds of `time + 60`.
  `mock-429-bare` has no `Retry-After` and no `X-RateLimit-Remaining`.
* `numeric`: `/users/404` gives 404 with `/message` `Not Found`;
  `/users/503` 503; `/users/204` 204 with an empty body; `/users/418`,
  `/users/200`, `/users/302` and `/users/150` give the default 404.
* `left to right`: `/repos/mock-needs-auth/mock-not-found` gives 401.
* `unknown name`: `/users/mock-nope` gives 418 and `/message`
  `Unknown mock scenario <mock-nope>`.
* `token`: `GET /rate_limit` with `Authorization: Bearer mock-needs-auth`
  gives 401; with `Authorization: token mock-needs-auth` gives 401;
  with `Bearer mock-nope` gives 418; with `Bearer ghp_real` gives 200.
* `path beats token`: `/users/mock-not-found` with
  `Bearer mock-needs-auth` gives 404.
* The five Review Focus cases: `/repos/a%2Fb/mock-gone` gives 410
  (a 404 can't tell the scenario from the default);
  `/users/x?s=mock-needs-auth` gives 404; `POST` and `DELETE`
  `/users/mock-needs-auth` give 401; `/users/not-mock-user` gives 404.
* `drop`: a `GET /users/mock-drop` through `$t->ua` gets no response:
  `$t->ua->get( '/users/mock-drop' )->result` dies, checked with
  `ok ! eval { ...; 1 }`.

- [ ] **Step 2: Owner runs it to see it fail**

Run: `prove -v t-v2/mock/app.t`
Expected: FAIL, the app file doesn't exist.

- [ ] **Step 3: Write `t-v2/bin/mock-github`**

Mojolicious::Lite with `use v5.40;`. One `any '/*anything' => {anything => ''}`
route named `scenario` (so `/` matches too). Choose by: decoded path
parts (`$c->req->url->path->parts`) left to right, a part is a
scenario if it starts with `mock-` or is a whole number in 400..599
or 204, 205, 304 except 418; then the `Authorization` header's value
after `Bearer ` or `token ` if it starts with `mock-`. A `mock-` name
not in `%Scenarios` renders the 418. No scenario: `GET /rate_limit`
renders the healthy rate limit (core 5000/4999, search 30/30, both
with the same reset as the headers), anything else the default 404.
`mock-drop` does `$c->render_later` and closes the stream with
`Mojo::IOLoop->stream( $c->tx->connection )->close`. The app's log
level is `fatal` unless `MOJO_LOG_LEVEL` is set. POD: NAME, SYNOPSIS
(both ways to run it), how a scenario is chosen, the scenario list,
and how a test adds a route (decision 6).

- [ ] **Step 4: Owner runs the test**

Run: `prove -v t-v2/mock/app.t` and `podchecker t-v2/bin/mock-github`
Expected: PASS; `t-v2/bin/mock-github pod syntax OK.`

- [ ] **Step 5: Commit when the owner says**

```bash
git add t-v2/bin/mock-github t-v2/mock/app.t
git commit -m "Add a mock GitHub app with error scenarios"
```

### Task 2: The app: success scenarios, redirects, and extending

**Files:**
- Modify: `t-v2/bin/mock-github`
- Test: `t-v2/mock/app.t`

**Interfaces:**
- Consumes: `%Scenarios` and the `scenario` route from Task 1.
- Produces: the success scenario names below, used by Tasks 4 and 5.

| Name                        | Code | Body and headers                                                         |
| --------------------------- | ---- | ------------------------------------------------------------------------ |
| `mock-user`                 | 200  | the canned user                                                          |
| `mock-users`                | 200  | an array of the two canned users                                         |
| `mock-wrapped-users`        | 200  | `{ total_count => 2, incomplete_results => false, items => [ users ] }`  |
| `mock-strings`              | 200  | `[ 'alpha', 'beta' ]`                                                    |
| `mock-mixed-list`           | 200  | `[ 'alpha', 1, null, { a => 1 } ]`                                       |
| `mock-emojis`               | 200  | `+1` and `-1`, each mapped to an `https://example.com/` image URL        |
| `mock-text`                 | 200  | `text/plain` body `mock text`                                            |
| `mock-empty-object`         | 200  | `{}`                                                                     |
| `mock-object-with-fields`   | 200  | `{ a => 1 }`                                                             |
| `mock-null`                 | 200  | body `null`, `application/json`                                          |
| `mock-no-body`              | 200  | empty body                                                               |
| `mock-not-json`             | 200  | `text/html` body `<html></html>`                                         |
| `mock-201`, `mock-202`      | same | the canned user                                                          |
| `mock-204`, `mock-205`      | same | no body                                                                  |
| `mock-304`                  | 304  | no body                                                                  |
| `mock-301`                  | 301  | `Location` `/users/mock-user`, no body                                   |
| `mock-302`                  | 302  | `Location` `/mock-downloads/mock-file`, no body                          |
| `mock-302-no-location`      | 302  | no `Location`, no body                                                   |
| `mock-302-to-404`           | 302  | `Location` `/mock-downloads/404`                                         |
| `mock-302-to-500`           | 302  | `Location` `/mock-downloads/500`                                         |
| `mock-file`                 | 200  | `application/octet-stream` body `mock file contents\n`                   |
| `mock-paged`                | 200  | the two users, `Link` with `rel="next"` and `rel="last"` to `?page=2`    |

- [ ] **Step 1: Add failing subtests to `t-v2/mock/app.t`**

* One subtest per row: `GET /users/<name>` gives its code,
  Content-Type, and body (`json_is` for JSON, `content_is` for the
  rest; `content_is ''` for the no-body rows). `mock-null`'s body is
  exactly `null`. Redirects: `header_like Location => qr{^http://.*/mock-downloads/mock-file\z}`
  and the like. `mock-paged`: `header_like Link => qr{rel="next"}`.
* `redirect target`: `GET /mock-downloads/mock-file` gives 200 with
  the file body; `/mock-downloads/404` gives 404.
* `extending`: load a second app, remove `scenario`, add
  `get '/users/special' => json { special => 1 }`, add `scenario` back;
  `/users/special` gives `{ special => 1 }` and `/users/mock-gone`
  still gives 410; the first app's `/users/special` still gives 404.

- [ ] **Step 2: Owner runs it to see it fail**

Run: `prove -v t-v2/mock/app.t`
Expected: FAIL on the new subtests with 418 `Unknown mock scenario`.

- [ ] **Step 3: Add the rows to `%Scenarios` and the POD list**

- [ ] **Step 4: Owner runs the test**

Run: `prove -v t-v2/mock/app.t` and `podchecker t-v2/bin/mock-github`
Expected: PASS; pod syntax OK.

- [ ] **Step 5: Commit when the owner says**

```bash
git add t-v2/bin/mock-github t-v2/mock/app.t
git commit -m "Add success and redirect scenarios to the mock"
```

### Task 3: The helper and the Shapes endpoints

**Files:**
- Create: `t-v2/lib/Local/Mock/GitHub.pm`
- Create: `t-v2/lib/Local/Mock/Plumbing/Shapes.pm`
- Create: `t-v2/lib/Local/Mock/Porcelain/Shapes.pm`
- Test: `t-v2/mock/successes.t` (first subtests only)

**Interfaces:**
- Consumes: `t-v2/bin/mock-github`; `Ghojo::Porcelain->install_plumbing`;
  `Local::Test::Ghojo->new( HASH_REF )`.
- Produces:
  * `Local::Mock::GitHub->app` → a freshly loaded app.
  * `Local::Mock::GitHub->ua( [APP] )` → a `Mojo::UserAgent` whose
    server runs APP (default: a fresh `app`).
  * `Local::Mock::GitHub->tester( [HASH_REF] )` →
    `Local::Test::Ghojo->new` with `ua`, `base_url` (the ua server's
    `nb_url`), and `namespaces => [ 'Ghojo::Porcelain', 'Local::Mock::Porcelain' ]`
    merged under HASH_REF (HASH_REF wins; it may hold `token` or its
    own `ua`).
  * Ghojo methods from the Shapes table, each taking
    `scenario => NAME` and sending to `/shapes/{scenario}`:

| Method                     | `success`             | `returns`                       | Other keys                        |
| -------------------------- | --------------------- | ------------------------------- | --------------------------------- |
| `shapes_object`            | `[ 200, 201, 202 ]`   | `Ghojo::Type::User`             |                                   |
| `shapes_list_key`          | `[ 200 ]`             | `Ghojo::Type::User`             | `list_key => 'items'`             |
| `shapes_strings`           | `[ 200 ]`             | `Ghojo::Type::Value::String`    | `list => true`                    |
| `shapes_map`               | `[ 200 ]`             | `Ghojo::Type::Emoji`            | `map => true`                     |
| `shapes_raw`               | `[ 200 ]`             | `Ghojo::Type::Value::Raw`       | `media_types => [ 'text/plain' ]` |
| `shapes_empty_object`      | `[ 200 ]`             | `empty_object`                  |                                   |
| `shapes_no_content`        | `[ 200, 204, 205 ]`   | `undef`                         | `media_types => []`               |
| `shapes_not_modified`      | `[ 200, 304 ]`        | `Ghojo::Type::User`             | `media_types` by status, 304 `[]` |
| `shapes_boolean`           | `[ 204, 404 ]`        | `boolean`                       | `media_types => []`               |
| `shapes_download`          | `[ 302 ]`             | `Ghojo::Type::Download`         | `media_types => []`               |
| `shapes_redirect`          | `[ 200, 301 ]`        | `Ghojo::Type::User`             |                                   |

Every entry is `GET`, has the one path parameter
`{ name => 'scenario', in => 'path', type => 'string', required => true }`,
`pages => false`, `scopes => []`, and, unless the table says
otherwise, `list_key => undef` and
`media_types => [ 'application/json' ]`. The operation ids are
`shapes/object` and so on, so `install_plumbing` names the methods as
above.

- [ ] **Step 1: Write the failing subtests in `t-v2/mock/successes.t`**

* `sanity`: the three modules load; `Local::Mock::GitHub` can `app`,
  `ua` and `tester`.
* `starts`: `Local::Mock::GitHub->tester->ghojo_ok` and
  `can_call_ok` for every method in the table above.
* `real entry`: `call_ok( users_get_by_username => username => 'mock-user' )->user_is( 'mock-user' )`.
* `token`: `Local::Mock::GitHub->tester( { token => 'mock-needs-auth' } )`
  `->error_isa_ok( 'Ghojo::Error::NeedsAuth' )->http_status_is( 401 )`;
  the same with `mock-rate-limited` gives `RateLimited` and 403.

- [ ] **Step 2: Owner runs it to see it fail**

Run: `prove -v t-v2/mock/successes.t`
Expected: FAIL, `Local::Mock::GitHub` can't be found.

- [ ] **Step 3: Write the three modules**

`Local::Mock::GitHub` is a package of class methods, with POD above
each sub. It finds the app file relative to its own location
(`Mojo::File->new( __FILE__ )`, three levels up to `t-v2`, then
`bin/mock-github`), so tests run from any directory. The Plumbing
module has `my %Endpoints` and `sub endpoints ( $class ) { \%Endpoints }`
like `Ghojo::Plumbing::Emojis`; the Porcelain module is one
`install_plumbing` line plus POD, like `Ghojo::Porcelain::Emojis`.

- [ ] **Step 4: Owner runs the test**

Run: `prove -v t-v2/mock/successes.t`, and `podchecker` on the three
modules
Expected: PASS; pod syntax OK.

- [ ] **Step 5: Commit when the owner says**

```bash
git add t-v2/lib/Local/Mock t-v2/mock/successes.t
git commit -m "Add the mock helper and test-only Shapes endpoints"
```

### Task 4: Error scenarios through the engine

**Files:**
- Test: `t-v2/mock/errors.t`

**Interfaces:**
- Consumes: `Local::Mock::GitHub->tester`, `shapes_object`, the
  error scenarios from Task 1.

Each subtest is one chain on one tester:
`call_ok( shapes_object => scenario => NAME )->error_isa_ok( CLASS )->http_status_is( CODE )`,
plus the extra checks listed.

| Scenario                    | Class          | Code | Extra checks                                                    |
| --------------------------- | -------------- | ---- | --------------------------------------------------------------- |
| `mock-needs-auth`           | `NeedsAuth`    | 401  | message `Bad credentials`                                       |
| `mock-rate-limited`         | `RateLimited`  | 403  | `next_allowed` within 5 s of `time + 60`                        |
| `mock-secondary-rate-limit` | `RateLimited`  | 403  | `next_allowed` within 5 s of `time + 60`                        |
| `mock-too-many-requests`    | `RateLimited`  | 429  |                                                                 |
| `mock-429-bare`             | `Unclassified` | 429  |                                                                 |
| `mock-missing-scope`        | `MissingScope` | 403  | `needed` is `[ 'repo' ]`, `has` is `[ 'read:user' ]`            |
| `mock-not-found`            | `NotFound`     | 404  |                                                                 |
| `404` (numeric)             | `NotFound`     | 404  |                                                                 |
| `mock-conflict`             | `Unclassified` | 409  | message `Conflict`; comment: items 89, 124 (body not surfaced)  |
| `mock-gone`                 | `Unclassified` | 410  |                                                                 |
| `mock-validation`           | `Validation`   | 422  | message `Validation Failed`                                     |
| `mock-server-error`         | `ServerError`  | 500  |                                                                 |
| `mock-bad-gateway`          | `ServerError`  | 502  |                                                                 |
| `mock-unavailable`          | `ServerError`  | 503  |                                                                 |
| `mock-html-error`           | `ServerError`  | 500  | message `Internal Server Error`                                 |
| `mock-drop`                 | `ServerError`  | none | message starts `Could not reach GitHub`; no `http_status_is`    |
| `mock-nope`                 | `Unclassified` | 418  | message `Unknown mock scenario <mock-nope>`                     |

The method names for `next_allowed`, `needed` and `has` are the ones
the `Ghojo::Error::*` classes define; read them before writing the
checks, and use `interstitial` or `subtest` to reach the error.

- [ ] **Step 1: Write `t-v2/mock/errors.t`**

A `sanity` subtest, then one subtest per row. The rows already
describe today's engine, so this file should pass on its first run.

- [ ] **Step 2: Owner runs it**

Run: `prove -v t-v2/mock/errors.t`
Expected: PASS. A failure means the engine doesn't do what the table
says: record the actual result in `scratch/questions.md` and leave
the test expecting the table's value until the owner decides.

- [ ] **Step 3: Commit when the owner says**

```bash
git add t-v2/mock/errors.t
git commit -m "Test the engine's error handling against the mock"
```

### Task 5: Success shapes and surprises through the engine

**Files:**
- Modify: `t-v2/mock/successes.t`

**Interfaces:**
- Consumes: Task 3's methods and helper, Task 2's scenarios.

| Method                | Scenario                  | Expected today                                                                |
| --------------------- | ------------------------- | ----------------------------------------------------------------------------- |
| `shapes_object`       | `mock-user`               | one `User`, login `mock-user`                                                 |
| `shapes_object`       | `mock-users`              | two `User`s, logins `mock-user`, `mock-user-2`                                |
| `shapes_object`       | `mock-201`, `mock-202`    | one `User`                                                                    |
| `shapes_object`       | `mock-paged`              | two `User`s, no more; comment: items 14, 15 (Link not followed)               |
| `shapes_object`       | `mock-strings`            | `Mismatch`, message `An element of the response is not a JSON object`         |
| `shapes_object`       | `mock-null`               | `Mismatch`, message `The response is not a JSON object or array`              |
| `shapes_object`       | `mock-not-json`           | `Mismatch`, same message                                                      |
| `shapes_object`       | `mock-204`                | `Mismatch`, code 204 (not in `success`)                                       |
| `shapes_object`       | `mock-301`                | `Unclassified`, 301; comment: item 108                                        |
| `shapes_list_key`     | `mock-wrapped-users`      | two `User`s; `extras` has `total_count` 2, `incomplete_results` false         |
| `shapes_list_key`     | `mock-users`              | `Mismatch`, message names `<items>`                                           |
| `shapes_strings`      | `mock-strings`            | two `Value::String`s, `alpha` and `beta`                                      |
| `shapes_strings`      | `mock-mixed-list`         | `Mismatch`, message `An element of the response is not a plain value`         |
| `shapes_strings`      | `mock-user`               | `Mismatch`, message `The response is not a JSON array`                        |
| `shapes_map`          | `mock-emojis`             | two `Emoji`s, keys `+1` and `-1` in that order                                |
| `shapes_raw`          | `mock-text`               | one `Value::Raw`, content `mock text`                                         |
| `shapes_empty_object` | `mock-empty-object`       | success, no objects                                                           |
| `shapes_empty_object` | `mock-object-with-fields` | `Mismatch`; comment: items 91, 110, 118, 136                                  |
| `shapes_empty_object` | `mock-null`               | `Mismatch`; same comment                                                      |
| `shapes_empty_object` | `mock-no-body`            | `Mismatch`; same comment                                                      |
| `shapes_no_content`   | `mock-204`, `mock-205`    | success, no objects                                                           |
| `shapes_no_content`   | `mock-no-body`            | success, no objects                                                           |
| `shapes_no_content`   | `mock-user`               | `Mismatch`, message `The response has a body, but should not`                 |
| `shapes_not_modified` | `mock-304`                | success, no objects                                                           |
| `shapes_boolean`      | `mock-204`                | success, one object, `true`                                                   |
| `shapes_boolean`      | `404`                     | success, one object, `false`                                                  |
| `shapes_download`     | `mock-302`                | one `Download` of `mock-file` (checks below)                                  |
| `shapes_download`     | `mock-302-no-location`    | `Mismatch`, message `The redirect has no Location header`                     |
| `shapes_download`     | `mock-302-to-404`         | `NotFound`, 404                                                               |
| `shapes_download`     | `mock-302-to-500`         | `ServerError`, 500                                                            |
| `shapes_redirect`     | `mock-301`                | `Mismatch` (a 301 has no JSON body); comment: item 108                        |

The `mock-302` download's content is `mock file contents\n`, its
content type `application/octet-stream`, and its url ends in
`/mock-downloads/mock-file`.

One more row uses a real entry: `orgs_check_membership_for_user` with
`org => 'mock-302', username => 'octocat'` gets `failure_ok` only, with
a comment naming item 104. The engine treats that 302 as a download
of a `boolean`, and what that gives today is for the owner's run to
show.

- [ ] **Step 1: Add one subtest per row to `t-v2/mock/successes.t`**

Use `success_isa_ok`, `no_objects_ok`, `error_isa_ok`,
`http_status_is` and `subtest` from `Local::Test::Ghojo`. Each
`Mismatch` row also checks the error's message where the table gives
one.

- [ ] **Step 2: Owner runs it**

Run: `prove -v t-v2/mock/successes.t`
Expected: PASS. As in Task 4, a row that fails goes to
`scratch/questions.md` with the actual result; the owner decides
whether the test or the table changes.

- [ ] **Step 3: Commit when the owner says**

```bash
git add t-v2/mock/successes.t
git commit -m "Test the engine's response shapes against the mock"
```

### Task 6: The app on a real port

**Files:**
- Test: `t-v2/mock/daemon.t`

**Interfaces:**
- Consumes: `Local::Mock::GitHub->app` and `->tester`.

- [ ] **Step 1: Write `t-v2/mock/daemon.t`**

If `GHOJO_MOCK_URL` is set, use it as `base_url` (the owner ran
`perl t-v2/bin/mock-github daemon -l ...` by hand). Otherwise start
`Mojo::Server::Daemon->new( app => Local::Mock::GitHub->app, listen => [ 'http://127.0.0.1' ], silent => true )->start`
and build `http://127.0.0.1:<port>` from `$daemon->ports->[0]`. Then
`Local::Mock::GitHub->tester( { ua => Mojo::UserAgent->new, base_url => $url } )`
and check: `ghojo_ok`; `users_get_by_username` with `mock-user`
gives `user_is( 'mock-user' )`; `shapes_object` with
`mock-rate-limited` gives `RateLimited` and 403; `shapes_download`
with `mock-302` gives one `Download` with the file contents.

- [ ] **Step 2: Owner runs it both ways**

Run: `prove -v t-v2/mock/daemon.t`; then, with the app running in
another terminal on port 3000,
`GHOJO_MOCK_URL=http://127.0.0.1:3000 prove -v t-v2/mock/daemon.t`
Expected: PASS both times.

- [ ] **Step 3: Commit when the owner says**

```bash
git add t-v2/mock/daemon.t
git commit -m "Test the mock app on a real port"
```
