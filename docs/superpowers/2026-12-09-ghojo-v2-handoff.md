# Ghojo v2 handoff (2026-12-09)

Where the Ghojo v2 work stands, for the session that continues it.
This replaces `2026-12-08-ghojo-v2-handoff.md`. That file still
describes the types, values, results, and errors correctly, so read
its "What's done" section too.

## Read first

1. `CLAUDE.md` (the project's) and `~/.claude/CLAUDE.md`.
2. The memory index for this project
   (`~/.claude/projects/-Users-brian-Dev-ghojo-v2/memory/MEMORY.md`).
   It holds the owner's working rules; read every file it points to.
   Several are new since the last handoff (see below).
3. `docs/superpowers/specs/2026-12-02-ghojo-v2-design.md`: the design.
4. `docs/superpowers/plans/2026-12-08-ghojo-v2-bmt-first.md`: the
   current plan (provisional).
5. `docs/superpowers/2026-12-08-ghojo-v2-handoff.md`: the earlier
   handoff, for what was done before this one.

## Where things are

* Branch `v2`. Code in `lib-v2/`, tests in `t-v2/`. Nothing pushed.
* Last commit: `95fffbd`. Uncommitted on purpose: `CLAUDE.md` (adds a
  "Start here" section) and the two newest handoff files. Commit them
  only if the owner says to.
* GitHub's OpenAPI description is in `schema/2026-03-10.json` (and the
  older `schema/2022-11-28.json`). Grep it; it's about 14 MB. Ghojo
  sends `X-GitHub-Api-Version: 2026-03-10`, and every doc link in
  `lib-v2/` is pinned with `?apiVersion=2026-03-10`.

## Testing

* The owner said in the last session: don't run tests, they'll run
  them by hand. Ask whether that still holds before running `prove`.
  Compiling with `perl -c` and checking POD with `podchecker` was fine.
* The last commits (`eb8b4b7`, `95fffbd`) were not tested. In
  particular, `Ghojo::Type::Base` now has its own `can`, and nothing
  has run the whole suite since. Expect the owner to report results.
* Live tests hit GitHub. They use the real test account and repo in
  `t-v2/.env` (`GHOJO_TEST_OWNER=BurnItToTheGround`,
  `GHOJO_TEST_REPO=test_repo`; not secret). The token comes from
  `GHOJO_TEST_TOKEN`, or from the file in `GHOJO_TEST_TOKEN_FILE`
  (default `~/.ghojo/github_token`), through `api_token` in
  `t-v2/lib/Local/TestUtils.pm`. Never put a token in a file in the
  repo.
* Unauthenticated calls share GitHub's limit of 60 an hour per
  address. A day of live runs used it up once; the unauthenticated
  subtests then fail with `RateLimited` until it resets.
* Run a single file with `prove -Ilib-v2 t-v2/plumbing/users.t`, or
  everything with `prove -r -Ilib-v2 t-v2/`.

## What's done since the last handoff

### Plumbing, engine, Ghojo object

* `Ghojo::Plumbing` lists the sections (`RateLimit`, `Users`). Each
  `Ghojo::Plumbing::*` module keeps its table in a lexical
  `%Endpoints`, keyed by operationId, and returns it from its
  `endpoints` method. No symbolic references anywhere.
* `Ghojo::Plumbing::RateLimit`: `rate-limit/get`.
* `Ghojo::Plumbing::Users`: all 55 `users` operations. Three are
  implemented (`users/get-authenticated`, `users/get-by-username`,
  `users/get-by-id`); the other 52 are stubs (`stub => true`, only
  method, path, summary, docs). I wrote the table from the schema
  with the one-off `scratch/make_users_plumbing.pl`; the real
  generator is still to come.
* `Ghojo::Engine`: `request` and `request_p`. It fills path
  placeholders, sends the version, user agent, and token headers, and
  turns each status into a result. A stub gets a `NoMethod` failure
  without sending anything.
* `Ghojo`: installs a method and a `_p` twin for every operation, with
  `Mojo::Util::monkey_patch` (`users_get_by_username`, and so on).
  `new( { token | token_file, base_url, ua } )` checks the token with
  `rate_limit_get` and returns that failure if it fails. Its POD lists
  every installed method, stubs included.

### Types

* `Ghojo::Type::User` is filled out.
* `Ghojo::Type::RateLimitResource` has `is_core`, `is_search`, and the
  other `is_*` methods. `RateLimit` drops the deprecated `rate` key now
  (this changed after the last handoff).
* `Ghojo::Type::Base` has its own `can`: an accessor for each field
  in `_accepts`, else whatever `UNIVERSAL::can` finds. Hash::AsObject's
  `can` said yes to every name. One known gap: once code calls a name
  the type doesn't accept, Hash::AsObject's `AUTOLOAD` installs a sub
  for it, and `can` then says yes. The owner chose not to handle that.

### Test helpers (`t-v2/lib/`)

* `TestEnv` loads `t-v2/.env`; values already in the environment win,
  and it refuses any key ending in `TOKEN`.
* `Local::TestUtils::api_token` finds the test token (see Testing).
* `Local::Test::Ghojo` is a Test::Mojo-style tester. It holds two
  things: the Ghojo object and the result of the last operation. Every
  check returns the tester, so checks chain, and each `call_ok`
  replaces the result. Methods:
  * `new( HASH_REF )`, `ghojo`, `result`, `objects`, `errors` (the
    last two return the result's Mojo::Collection, or an empty one)
  * `ghojo_ok`, `can_call_ok`, `call_ok`
  * `success_ok`, `failure_ok`
  * `success_isa_ok` and `error_isa_ok` (one class for all, or a list
    that must line up item by item)
  * `objects_can_ok`, `errors_can_ok`
  * `has_objects_ok`, `no_objects_ok`, `has_errors_ok`, `no_errors_ok`
  * `http_status_is`, `http_status_isnt`, `http_status_is_one_of`,
    `http_status_isnt_one_of` (these look at every error's code; a
    success keeps no status)
  * `rate_limit_ok`, `user_is( LOGIN )`
  * `subtest( NAME, CODE )` and `interstitial( CODE [, NAME] )`, which
    get the Ghojo object and the result. `interstitial` passes if the
    code returns true, catches exceptions, and can set variables a
    later step in the chain uses (a chained method's arguments are
    worked out when that method runs).
  * Every check raises `$Test::Builder::Level` by one, so a failure
    points at the test file. Each check calls Test::More directly.

### Tests

* `t-v2/plumbing/rate_limit.t` and `t-v2/plumbing/users.t` check
  their tables with targeted checks, then run live subtests as
  `Local::Test::Ghojo` chains, one step per block, separated by blank
  lines.
* Every sanity subtest now ends only its own file when it fails
  (`or do { diag ...; done_testing; exit 1 }`), never `BAIL_OUT`.

## New working rules

All but the last two are saved in memory.

* Tests check the module with targeted, literal expectations; no big
  copied hashes, and never expectations read from `schema/`.
* Test::More calls without parentheses in `.t` files.
* On failure: fail, `diag`, then `return;`. Never `return diag ...`.
* `diag` only for failures.
* No symbolic references; accessor methods and `monkey_patch`.
* Use builtins (`trim`, `true`, `false`, `load_module`) and Mojo::Util
  before writing helpers.
* No `BAIL_OUT` in sanity subtests.
* Same `new( HASH_REF )` signature for every type; after
  `my $class = ...`, never write the class name again.
* Don't use `first` inside `Local::Test::Ghojo`; a result can have
  more than one object or error.
* Prefer the editor tool for file edits. The owner stopped several
  `perl -pi` one-liners, though without saying why.

## Next

Ask the owner what's next. Likely candidates:

* The plumbing generator: write `Ghojo::Plumbing::*` tables from the
  schema, the way `scratch/make_users_plumbing.pl` did for users.
* More plumbing sections and types for what bmt uses (see the
  bmt-first plan).
* Move other tests to `Local::Test::Ghojo` where it fits.

## Loose ends

* Many older `.t` files still use parentheses on Test::More calls.
* `t-v2/result/basic.t` and `t-v2/error/basic.t` end a failed sanity
  check with `exit 255`; the rest use `exit 1`.
* Two `BAIL_OUT`s remain outside sanity subtests, where a test can't
  open a file it needs: `t-v2/test_utils.t` and `t-v2/utils/testenv.t`.
* The engine drops the HTTP status of a success, so the
  `http_status_*` checks only work on failures.
* `success_isa_ok` doesn't show a failed result's errors in its diag;
  the owner said not now.
* `call_ok` repeats the checks that `can_call_ok` makes.
* Leftovers in `scratch/` (ignored by git): `test_ghojo_smoke.t` uses
  method names that no longer exist, and `ltg_head.txt` is junk.
* From the earlier handoff: `Ghojo::Error::NotLoaded` has no `field`
  accessor yet, and the Value types Diff, HTML, Markdown, Patch, and
  Raw are stubs.
