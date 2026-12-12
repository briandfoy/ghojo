# Ghojo v2 design

Date: 2026-12-02
Branch: `v2` (from `master`)
Status: provisionally approved 2026-12-02, not yet fully approved

## Why v2

Ghojo v1 is a half-built Perl interface to the GitHub REST API. It
covers a small part of the API, endpoints are added by hand one at a
time, coverage is tracked in a hand-kept CSV and scraped v3 docs, and
paging and rate limiting never got finished. v2 is an experiment that
starts over: new code, reusing only ideas from v1.

What v2 should feel like to a user:

* one object, whether or not they have a token
* every endpoint GitHub documents is reachable
* listing calls just return the list, without the user handling pages
  in ordinary cases
* the library looks after rate limits for them, politely
* convenience methods return what people probably wanted, without
  making them chain several low-level calls

## Goals

1. **One object.** No public/authenticated split in the user-facing
   design. A user makes a Ghojo object with or without a token and
   calls anything. If GitHub refuses (needs auth, missing scope), the
   result says so clearly. (v1 split these into `Ghojo::PublicUser`
   and `Ghojo::AuthenticatedUser` and reblessed; v2 drops that. A
   better design that achieves the goal is welcome.)
2. **Full coverage from GitHub's spec.** The endpoint layer comes from
   GitHub's official OpenAPI description, `github/rest-api-description`,
   not from hand-written subs.
3. **Two layers.**
   * *Low level:* one central request engine. Each endpoint supplies a
     description (verb, path, parameters, expected status, paging,
     response shape); the engine does the rest. No endpoint rebuilds
     the request itself.
   * *Convenience layer* on top: methods that return what people
     usually want and that do multi-step work for them.
4. **Paging out of the way when reasonable.** Users should not have
   to manage pages or iterators for ordinary calls, but they can when a
   result set is large.
5. **Sensible limits by default** on every call, overridable by the
   caller.
6. **Smart, polite rate-limit handling** (details below).
7. **A plan / estimate feature** that tells the user, before a big
   job, how big it is and whether it fits the budget.
8. **No exceptions, ever.** Every call returns a result object.
9. **Fluent by design.** Method pipelines are a core principle.
   Listings use `Mojo::Collection` and its method names; lazy lists
   keep `grep`, `map`, `first`, `head` and `each` lazy, and methods
   that need everything (`sort`, `uniq`, `reduce`, `size`) fetch up
   to the cap and continue as a `Mojo::Collection`. Errors flow
   through a pipeline as false results instead of breaking it.
   (Owner's decision; the lazy/eager split is the builder's call.)
10. **Promises underneath, blocking on the surface.** The engine is
    built on Mojo promises. Ordinary methods block and return result
    objects; `_p` methods return promises for code already inside an
    event loop. Promises always resolve with a result object and never
    reject, keeping "no exceptions". Requests still go one at a time.
    (Owner's decision.)
11. **Prepared queries.** `$gh->query` builds a pipeline that sends
    nothing until it runs: `->plan` estimates the whole pipeline,
    `->run` executes it blocking, `->run_p` as a promise. A query can
    be run again, for example after a rate-limit stop. (Owner's
    decision.)

## Nice to have

* **Reusable queries with placeholders** (DBI-style: prepare
  `repos(?)` once, then `->run( 'briandfoy' )`). Not needed at
  first, but the query design must not rule it out. (Owner's
  decision.)
* **Making App installation tokens** from the App ID and private key,
  renewing them before the one-hour expiry. When added: support both
  `Crypt::OpenSSL::RSA` and `CryptX` (at least 0.088_001); choose by
  `GHOJO_RSA_MODULE`, else the first installed in that order; neither
  is a hard dependency; a missing module is an error result, never a
  silent fallback. (Owner's decision.)

## Non-goals

* Reusing v1 code. Ideas only.
* Keeping v1's API. v2 can break compatibility.
* Hand-writing low-level endpoint subs.
* GitHub Classroom. Ghojo deliberately leaves out the `classroom/`
  operations: GitHub shut Classroom down, and all six of its
  operations answer only `410 Gone`. There is no Classroom plumbing
  or porcelain module.

## Anti-goals

These would make v2 a failure even if it technically worked:

* A plain call that silently stalls for a long time or drains the
  hourly budget because it fetched far more than the caller expected.
* Hammering GitHub with call after call that it is already rejecting.
* A program that silently sleeps for many minutes and looks hung.
* Any code path that dies instead of returning a result.

## Constraints

* Perl v5.40 or later. (Owner's decision.)
* Built around Mojolicious. Otherwise core modules only, unless
  there's a very compelling reason. (Owner's decision.)
* libsodium is a required dependency (for secrets). (Owner's
  decision.)
* `Hash::AsObject` is a required dependency: types are built on it
  for now, as v1's `Ghojo::Data` was. (Owner's decision.)
* Use Mojo's pieces where they exist: `Mojo::UserAgent`, `Mojo::URL`,
  `Mojo::JSON`, `Mojo::Collection`.
* Never use the `class` feature. Plain blessed objects. (Owner's
  decision.)
* Easy for casual contributors (no `Dist::Zilla`), carried over
  from v1.
* The logger is swappable: any object with the `Mojo::Log` interface
  (`trace`, `debug`, `info`, `warn`, `error`, `fatal`), passed to
  `new`. The default is a `Mojo::Log`. `Log::Log4perl` is not a
  consideration. A general plugin system is out of scope for now.
  (Owner's decision.)
* GitHub REST API version header (v1 used `2022-11-28`); v2 should
  take the version from the spec it was generated from.

## Approaches considered

### How the low level is built from the spec

| Approach                         | Trade-offs                                                                                                                                  |
| -------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------- |
| **1. Generate ahead of time**    | Real per-endpoint POD on CPAN, fast load, regeneration shows as a readable diff. Cost: large generated files, a regeneration step to run.   |
| 2. Ship spec, build at run time  | Little code, update by swapping a file. Cost: spec is ~10 MB JSON, slow load, no per-method POD, harder to discover and debug.               |
| 3. Hand-write, spec only checks  | Full control. Cost: coverage grows one endpoint at a time again, which is what v2 is trying to escape.                                       |

**Chosen: 1.** The generated part is mostly *data* (an endpoint table)
plus POD, read by one engine, which keeps v1's "one central query"
idea instead of hundreds of near-identical subs.

### How listing calls handle paging

| Approach                              | Trade-offs                                                                                                     |
| ------------------------------------- | -------------------------------------------------------------------------------------------------------------- |
| 1. Fetch all, `limit`, separate iter  | Simple to explain; two methods per listing; forgetting the limit stalls.                                        |
| **2. Lazy list-like object**          | Small sets feel like plain lists; big sets get control from the same object. Errors surface on use, not call.   |
| 3. Fetch all up to a cap              | Safe; but users quietly get partial data unless they check.                                                     |

**Chosen: 2 combined with 3's default cap.** A listing call returns a
lazy list result immediately. It has a default cap on how many items it
will fetch, which the caller can raise or remove.

### Blocking or async

Considered: blocking only; async inside with a blocking surface
(Mojo's own style); async only. **Chosen: async inside, blocking
surface, plus prepared queries** that hide promises. Async-only would
turn pipelines into `->then` chains, and GitHub's advice to avoid
concurrent requests removes most of its speed benefit; its real gain
is not blocking an event loop, which the `_p` methods provide.

### How errors reach the user

Considered: result objects everywhere, exceptions everywhere, or
results low and exceptions high. **Chosen: result objects everywhere,
no exceptions, ever** (the owner's decision).

## The design

### Result objects

Every call, at every layer, returns a result object.

* Result objects are mostly meant for internal use only. Ghojo's
  layers pass them to each other; user code mostly works with the
  objects they hold. (Owner's decision.)
* Classes carry the outcome, but user code never checks `isa`: it
  uses the result's truth and its methods (`is_success`,
  `has_error`). `Ghojo::Result::Base` (overloads, shared accessors),
  `Ghojo::Result::Success` (true; wraps one type or a
  `Ghojo::Collection`) and `Ghojo::Result::Failure` (false).
  (Owner's decision.)
* `Success` and `Failure` have the same interface. `Base` defines
  every method with a default answer, for example `is_success` and
  `is_failure` both false, and each subclass overrides only what
  differs: `Success` makes `is_success` true, `Failure` makes
  `is_failure` true. `Base`'s boolean overload asks `is_success`, so
  each class booleanizes correctly without its own overload.
  (Owner's decision.)
* A result means a wire transaction was asked for: it happened, or
  Ghojo refused it before sending because it could already tell the
  request would fail. Reading a field the
  object already holds returns the plain value. A field read that
  needs a fetch (an identity, or a partial record with auto-expand
  on) returns a result, which dispatches methods to the value and
  stringifies like it, so the caller's code doesn't change. `Base`
  overloads `""`: a `Success` stringifies to its value, a `Failure`
  to its first error's message. (Owner's decision.)
* A `Success` wrapping a boolean is that boolean in boolean context;
  a `Failure` is false. `is_success`, `is_failure` and `->else` tell
  a failed call from a false value. (Owner's decision.)
* JSON booleans are stored as `builtin::true` and `builtin::false`,
  converted from Mojo::JSON's boolean objects when a response is
  stored. (Owner's decision.)
* Results branch like promises. `->then( $cb )` runs `$cb` only on a
  `Success`, with `$_` set to the wrapped object (what the caller
  asked for, not the result), and returns what `$cb` returns, as a
  result. `->else( $cb )` runs `$cb` only on a `Failure`, with `$_`
  set to the `Failure`. Each passes the other kind of result through
  untouched, so chains carry failures along. Defaults live in `Base`;
  `Success` and `Failure` override. A collection's `->then` fetches
  its first page before choosing a branch. (Owner's decision.)
* A `Failure` holds its errors plus the rest of the result: items
  gathered so far, the request and response (for debugging), object
  state. (Owner's decision.)
* Each error is its own object: `Ghojo::Error::Base` and kinds that
  inherit from it (`NotFound`, `NeedsAuth`, `MissingScope`,
  `RateLimited` with its next-allowed time, `Validation`, `Mismatch`,
  `ServerError`, `NotLoaded`, `Unclassified`). GitHub's own `errors`
  arrays map one-to-one. (Owner's decision; the list of kinds is the
  builder's call.)
* Results and errors are read-only.

* **Boolean overload:** true on success, false on error.
  `if( my $r = $gh->... ) { ... }` reads naturally.
* **Acts like the thing it wraps.** On success, the result stands in
  for its data: method calls, hash access and array dereference reach
  through to the wrapped value (`$r->name`, `$r->{name}`, `@$r`).
* **Every result has `->errors`**, a Mojo::Collection of
  `Ghojo::Error::*` instances, defined in `Ghojo::Result::Base`. A
  `Success` has an empty one; a `Failure` holds its errors. Each error
  carries its message, its code, and anything specific to its kind
  (e.g. the next-allowed time on `RateLimited`). (Owner's decision.)
* **Lazy lists are results too.** A list that hits a problem part way
  keeps the items it already got, becomes false, and carries the error
  (including the next-allowed time). `->each` and `->all` stop cleanly
  at that point; nothing dies.

Truth:

* A result is **true when the response matches what the endpoint
  table expects**: an expected HTTP status and the expected kind of
  body (none for 204, an array for listings, and so on). An empty
  list that was expected is true. A 2xx that doesn't match (wrong
  status, unexpected body shape) is false, and the error says what
  was expected and what arrived. (Owner's decision.)

* A `Failure` is a null object: it accepts any method, does nothing,
  and returns itself, so chains never die. (Owner's decision.)

Builder's calls on failures and errors:

* Writes (POST, PATCH) are never resent automatically, even with
  `wait => 1`, because repeating them may not be safe. Multi-step
  jobs that change things report what they did and didn't do.
* "No exceptions" covers Ghojo's own errors. Programmer errors
  (unknown method, missing required argument) come back as error
  results. If the user's own callback dies inside `->each`, that
  exception passes through untouched.

### The single object

`Ghojo->new( { token => ... } )` or `Ghojo->new( {} )`. All low-level
and convenience methods exist on that one object. Whether a call needs
auth or particular scopes comes from the spec; the engine can warn
before sending (no token, known-missing scope) and classifies GitHub's
refusal clearly afterward.

`new` makes one `GET /rate_limit` call, with or without a token. It
works for every kind of credential and doesn't count against the
rate limit. A rejected token or an unreachable GitHub makes `$gh` a
`Failure` (`NeedsAuth`, `ServerError`, ...), so `unless $gh` means
"couldn't start." The response seeds the rate-limit tracker and, for
classic tokens, records the token's scopes (`X-OAuth-Scopes`).
(Owner's decision.)

Scopes and permissions (owner's decision):

* The spec has no structured scope data. The table generator reads
  the classic scope each operation names in its prose ("need the
  `repo` scope"). Fine-grained permissions aren't in the spec.
* Ghojo also learns what an operation needs from GitHub's answers
  (`X-Accepted-OAuth-Scopes`, `X-Accepted-GitHub-Permissions`) and
  remembers it per operation.
* When Ghojo can tell before sending that an operation will fail (no
  token for an operation that needs one, or a classic token missing a
  known scope), it refuses without sending and returns a `Failure`
  with `NeedsAuth` or `MissingScope`.
* Otherwise it sends. A refusal from GitHub becomes `MissingScope`
  naming what the operation needs and what the token has.

### Credentials

v2 supports all three kinds of GitHub credential (owner's decision):

* classic personal access tokens (scopes reported in `X-OAuth-Scopes`,
  so Ghojo can warn about a missing scope before sending)
* fine-grained personal access tokens (per-resource permissions, no
  scope header; Ghojo interprets refusals after the fact)
* GitHub App installation tokens (their own rate-limit budget per
  installation). For now Ghojo accepts installation tokens made
  elsewhere. Where the token comes from is swappable, so making
  tokens can be added later (see "Nice to have"). (Owner's
  decision.)

The rate-limit tracker is keyed so these budgets stay separate.

`$gh->token_user` returns the User a personal access token (classic
or fine-grained) belongs to, asking GitHub once (`GET /user`) and
caching the answer. With no token, an App installation token, or a
token GitHub rejects, it returns a `Failure`. There is no `me`:
Ghojo can't know whose token it has without asking. (Owner's
decision.)

### Low level: endpoint table and request engine

* A generator script in the repo reads `rest-api-description` and
  writes Perl modules containing:
  * an **endpoint table**: for each operation, verb, path template,
    path/query/body parameters with types and required flags, expected
    success status(es), whether it pages, the result key for paged
    responses that wrap the list in an object, media types, and
    whatever auth/scope information the spec gives
  * **POD** for each operation (summary, parameters, link to GitHub's
    docs)
* Low-level method names come from the spec's `operationId`, e.g.
  `issues/list-labels-for-repo` becomes `issues_list_labels_for_repo`.
* One **request engine** takes an operation name and arguments,
  validates them against the table, builds the URL and headers, checks
  the rate-limit tracker, sends the request, updates the tracker from
  the response, and returns a result (single value or lazy list).
* The generated output is committed, so users never run the
  generator; maintainers rerun it when GitHub updates the spec and
  review the diff.
* The spec is versioned. Ghojo is generated once from a pinned,
  dated spec file, the output is committed, and it is regenerated in
  the repo only when a release needs something new. (Owner's
  decision.)

#### Endpoint table decisions

The owner decided these on 2026-12-10 (to-do items 9 to 19):

* **Lists of plain values.** An operation that answers with a JSON
  list of plain values, such as template names or API version dates,
  has `list => true`. The engine turns each value into one object of
  the entry's `returns` class, a `Ghojo::Type::Value::*` class such
  as `Value::String` or `Value::Date`, and the result holds them all.
  This matches `map => true`, where each name and value of a JSON
  object becomes one `returns` object.
* **A type for each status.** When an operation's success statuses
  answer with different things, its `returns` is a hash keyed by
  status, like `media_types`, such as `repos/create-deployment`'s
  `{ 201 => 'Ghojo::Type::Repository::Deployment',
  202 => 'Ghojo::Type::Repository::Deployment::MergedBranch' }`. A
  status the hash doesn't name has no body. (Owner's decision,
  2026-12-11.)
* **Scopes for private repositories.** When GitHub says a scope is
  needed only for a private repository (usually `repo`), the entry
  lists it in a separate `private_scopes` key, such as
  `private_scopes => [ 'repo' ]`. `scopes` holds what every call
  needs.
* **No named scope.** When GitHub's description names no scope,
  `scopes` is empty. Fill it in only if a call runs into trouble.
* **Several scopes.** `scopes` means all of the listed scopes are
  needed. Some entries list scopes GitHub gives as alternatives;
  fix those if a call runs into trouble.
* **Media types by status.** `media_types` is a hash whose keys are
  the success statuses and whose values are arrays of the media types
  a response with that status can have, such as
  `{ 201 => [ 'application/json' ], 204 => [] }`. A body of `{}` is
  JSON, so its status lists `application/json`.
* **No body.** A success status with no body, such as a 204, has an
  empty array in `media_types`, and the operation's POD says "This
  response returns no message body." Its success holds zero objects,
  which is an ordinary success.
* **Downloads by redirect.** An operation that answers only with a
  302 to a short-lived URL (artifacts, logs, tarballs, zipballs)
  keeps the `Location` URL, fetches its contents, and returns one
  type object holding both.
* **Bodies with alternatives.** When the schema gives a body's
  required fields as `anyOf` or `oneOf`, the entry has an `any_of`
  or `one_of` key: a list of field sets, each set the fields that
  must be given together, such as
  `any_of => [ [ 'state' ], [ 'assignee' ], [ 'validity' ] ]`. For
  `any_of` at least one set must be complete; for `one_of` exactly
  one. Otherwise the engine returns a `Validation` error without
  sending the request.
* **Argument names that clash.** When an operation uses one name for
  two things, such as a variable's current name in the path and its
  new name in the body, the arguments get distinct names
  (`current_name`, `new_name`). A query or body parameter whose
  argument name differs from GitHub's has a `field` key with
  GitHub's name, such as `field => 'name'`.

### Module layout

Three layers: plumbing does the work, types are the things, porcelain
is the friendly layer. (Owner's decision.)

* `Ghojo::Plumbing::<Section>` (generated, one per `x-github.category`,
  51 today): an `%Endpoints` table plus POD, no code. Plumbing returns
  one type, a collection of a type, or another type.
* `Ghojo::Type::<Thing>` (generated): one complete thing. A type that
  applies to only one kind of thing lives under it, without repeating
  its name: `Ghojo::Type::Repository::Issue::Comment`, not
  `IssueComment`. (Owner's decision.) Base class `Ghojo::Type::Base`
  (hand-written; the generator never writes `Base`) is, for now, a
  subclass of `Hash::AsObject`. Its `new` keeps only the keys the
  class's `_accepts` lists, carps about the rest, and returns nothing
  if `_validate` (true by default) fails. A weak reference to Ghojo,
  the path values a type came from, and `->expand` come later, with
  the request layer. (Owner's decision.)
* `Ghojo::Porcelain::<Topic>` (hand-written): behaviors, not types
  and not inherited from types. A behavior takes one or more types
  and returns one or more types. (Owner's decision.)
* A type reaches its behaviors through one method that returns a
  set bound to that type and its Ghojo: `$repo->tasks`. Calling a
  behavior returns a task you can `->plan`, `->run` or `->run_p`,
  the same thing a prepared query is. (Owner's decision; the names
  `tasks` and task are the builder's working names.)
* Currying rules for task sets (owner's decision):
  * Each operation has one home type: the most specific addressed
    thing in its path, skipping relation segments (`/members/`,
    `/repositories/`, ...). Its curried form appears only there; the
    plumbing method on `Ghojo` always exists too.
  * Currying fills in only the home's own address; everything else
    is a named argument.
  * Any type can stand in for the strings it replaces, anywhere (a
    Repository for `owner`+`repo` or `repository_id`).
  * No inheriting methods along the path: `$issue->repository->...`
    is explicit.
  * Names come from the `operationId` with the home's noun dropped,
    plus a small hand-kept rename table.
  * Paths that name two unrelated things stay plumbing-only.
* `Ghojo` installs every plumbing method and its `_p` twin from the
  tables at load time, and has the promotion methods. (Owner's
  decision.)
* Calls go downward only: Porcelain -> Ghojo -> Engine -> RateLimit,
  Cache, Credential, Pager. Types reach Ghojo through their weak
  reference.
* Generated and hand-written code never share a file.
* Read-only by interface (no setters): results, errors, endpoint
  tables, plans. Types are not read-only for now, because
  `Hash::AsObject` lets a method with an argument set its field. Changing by nature: Collection, RateLimit,
  Cache, Query. (Owner's decision.)

### Common things as objects, cached

Arguments that appear everywhere, such as OWNER and REPO, accept a
plain string or, better, an object that represents the thing
(an owner or repo object). Ghojo caches these objects as far as it
can, so it doesn't make calls for information it already has.

Freshness (owner's decision, may change later): by default a call
uses the cached version. A `fresh => 1` option on a call forces a
re-fetch. Builder's call: the re-fetch is a conditional request with
the cached `ETag`, so a `304 Not Modified` confirms the cached copy
without counting against the rate limit.

### Types

Everything has a type. Every response schema maps to a class under
`Ghojo::Type::`, and most string inputs are promoted to a type: a
username to a `Ghojo::Type::User`, `owner`+`repo` to a
`Ghojo::Type::Repository`, and so on. (Owner's decision.)

* **Named types** cover the common things (128 stubs today:
  Repository, Repository::Issue, Repository::PullRequest,
  Repository::Label, Repository::Branch, Repository::Commit,
  Repository::Workflow, Secret, ...). Schema variants (`minimal-`,
  `simple-`, `full-`, `nullable-`) collapse into one type.
* **Grouping:** a type that applies to only one kind of thing lives
  under that thing, without repeating its name:
  `Repository::Release::Asset`, `Repository::Issue::Comment`,
  `Organization::Team::Membership`, `User::Email`. A type is grouped
  by what it belongs to, not by every path that returns it: issues
  and alerts are under `Repository::` even though org and user
  endpoints also list them. Types several kinds of thing use (Secret,
  Hook, Reaction, Event, Verification) stay at the top. (Owner's
  decision; the placements are the builder's calls.)
* **Every other schema** gets a generated type named after it, under
  its section, e.g. `Ghojo::Type::Actions::ArtifactAndLogRetention`.
* **Webhook payloads** get types too, under `Ghojo::Type::Webhook::`.
  (Owner's decision.)
* **Promotion depends on the path**, not just the parameter name:
  `comment_id` under `/issues/comments/` is a
  `Repository::Issue::Comment`, under `/pulls/comments/` a
  `Repository::PullRequest::ReviewComment`.
* **Owners:** `Ghojo::Type::Owner` is an unresolved login.
  `Ghojo::Type::User` and `Ghojo::Type::Organization` are its
  reified forms and inherit from it; resolving an Owner returns a new
  User or Organization object. (Owner's decision.)
* **Identity objects** are cheap, interned per `Ghojo`, and need no
  call to create: `Ghojo::Type::FullName` (owner + repository name),
  `Ghojo::Type::Owner` (a login), and a branch identity (FullName +
  branch name). `$gh->repository( $owner, $name )` returns the
  FullName. Operations that need only the address run from it
  directly; asking for a data field fetches the full record once
  (cached, keyed by the identity) under the same rules as
  auto-expand. The user never takes an extra step to get from the
  identity to the data. (Owner's decision.)
* A field that names another thing returns that thing's type
  (`default_branch`, `owner`, `parent`), not a string.
  `$repo->branch( $name )` requires a name; `undef` or no argument
  is a `Validation` failure. (Owner's decision.)
* Accessors use GitHub's field names (`sha`, `message`, `tree`)
  unless a name would mislead. (Owner's decision.)
* A branch's tip commit is `$branch->head`, git's word for it, not
  GitHub's `commit` field. (Owner's decision.)
* A type is an object that can contain other objects. When a
  response is stored, every value that represents a thing, whether a
  JSON object or a string such as `full_name` or `sha`, becomes its
  type. (Owner's decision.)
* A commit is one `Ghojo::Type::Repository::Commit` holding both GitHub's and
  git's halves of the response (`sha`, `message`, `tree`, `parents`,
  `verification`, `html_url`); there is no separate git-commit type.
  `author` and `committer` are the identities recorded in the commit
  (name, email, date). Each has `->owner`: the Owner GitHub matched,
  or a `Failure` (NotFound) when there is no match. Commit has no
  `owner` of its own, since author and committer can differ.
  (Owner's decision.)
* Design for every case, not the usual one: when something can
  differ (author vs committer) or be missing (no matched account),
  the interface makes the caller choose or returns a `Failure`.
  (Owner's decision.)
* **Partial records:** a type built from a partial schema has only
  some fields. `->expand` returns a new, complete object and is
  idempotent; the original is unchanged. (Owner's decision.)
  By default, asking for a missing field expands automatically;
  `Ghojo->new( { auto_expand => 0 } )` turns that off, and a missing
  field then returns an error result saying to expand. (Owner's
  decision.)
* **Values:** timestamps are `Time::Piece` objects; label colors and
  non-JSON bodies (Markdown, HTML, raw, diff, patch) have small value
  types; choices from a fixed list stay strings, checked against the
  spec. (Builder's calls.)
* Each type holds a weak reference to the `Ghojo` that made it and
  the path values it came from, so its own methods (`$label->delete`)
  need no extra arguments.

### Convenience layer

The hand-written layer lives under `Ghojo::Porcelain::`, beside the
generated `Ghojo::Type::`. Porcelain is not a type: it takes types
and returns types, doing the multi-step work people usually want
(for example "make this repo's labels match this list"). (Owner's
decision.) Which porcelain to write first is left to the builder,
guided by v1's `examples/` directory.

Promoting a string to a type is a method on the `Ghojo` object, e.g.
`$gh->user( 'briandfoy' )`, `$gh->repository( 'briandfoy', 'ghojo' )`.
(Owner's decision.)

How Porcelain and Types relate (how users reach porcelain, and
whether types gain porcelain methods) is still open; see "Open
questions for the owner".

### Paging

* A listing call returns a lazy list result right away, before any
  request is sent, or after the first page (builder's call).
* `->first(N)` fetches only as many pages as needed.
* `->each(sub { ... })` walks items, fetching pages as it goes.
* `->all` fetches everything up to the cap.
* Every listing has a **default cap**; the caller can raise or remove
  it per call. Stopping at the cap is still a **true** result, with
  `->truncated` set so the caller can tell. (Owner's decision.)
* Pages use GitHub's maximum page size (100) to save calls.

### Rate limits and pacing

Principles:

* **Trust "used up"; don't trust "calls left".** Once a response shows
  the budget is exhausted, believe it until the reset. A positive
  remaining count is only a hint, because other Ghojo objects, other
  processes, or other activity on the same account may be spending the
  same budget.
* **Don't call when we know we can't.** If the tracker's next-allowed
  time is in the future, the call returns a rate-limited error
  immediately, with that time, without contacting GitHub.
* **Be polite.** Never send call after call that GitHub is rejecting.

Mechanics:

* A **tracker** keeps state per budget. GitHub has separate budgets
  (core, search, and others); the tracker keeps each separately, keyed
  by the resource GitHub names in its rate-limit headers.
* Ghojo objects in the same process using the same credentials
  **share one tracker**. (GitHub's primary limit is per user, so
  sharing per token is a lower bound; the builder may key by user once
  it's known.)
* Every response updates the tracker from its rate-limit headers.
* When a call is refused for rate limiting, the tracker records a
  **next-allowed time**:
  * primary limit exhausted: GitHub's reset time, exactly
  * secondary limit with `Retry-After`: that value
  * secondary limit without it, or repeated 5xx server errors:
    **exponential backoff**, starting at 60 s (GitHub's guidance),
    doubling, capped around 30 min, reset after a success
* **Default on hitting a limit mid-job: stop and return** what was
  gathered, with the error and the next-allowed time.
* **Opt-in waiting** (e.g. `wait => 1`): sleep until the next-allowed
  time and continue.
* Rejections that arrive mid-job (because something else spent the
  budget) are normal and handled the same way.

### Plan / estimate

Before a big job, `plan` reports:

* how many items a listing will return
* how many calls that takes
* the budget remaining (as a hint; a snapshot, not a promise)
* whether it fits, and roughly how long it will take

Counting is cheap: request one item per page and read the page count
from the `Link` header's `last` relation (one call); search endpoints
return a total directly. Some endpoints give neither; the plan says
"unknown" for those.

`plan` works on a single listing and on a whole prepared query,
as far as each step can estimate its own cost.

## Left to the builder

* Module names and file layout within the one-module-per-section rule.
* How the generator fetches and pins a spec version (`api.github.com`
  vs GHES variants: start with `api.github.com` only).
* Default cap values per listing.
* How time estimates in `plan` are computed.
* Logging details, within the swappable-logger design.
* Test strategy, including recorded responses so tests don't hit
  GitHub.
* Which convenience methods come first.

## Open questions for the owner

None at the moment.
