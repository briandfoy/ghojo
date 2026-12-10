# Plan: implement the POST stubs that don't page (2026-12-10)

> **For agentic workers:** carry this out with subagents, one per
> module, as "Orchestration" says. Steps use checkboxes for tracking.

**Goal:** Turn the 174 POST stubs that don't page into working
operations, except the two that need a body that isn't JSON.

**Architecture:** First, one engine agent fixes the two response cases
the engine can't handle. At the same time, one agent per class writes
each type module these operations return that doesn't exist yet. Then one agent
per `Ghojo::Plumbing` module drops `stub` from its POST entries, checks
each entry against the schema, and updates its POD, Porcelain list and
test. No two agents edit the same file.

**Tech stack:** Perl v5.40, Mojolicious (`Mojo::UserAgent`,
`Mojo::Promise`, `Mojo::JSON`), Test::More.

**Spec:** `docs/superpowers/specs/2026-12-02-ghojo-v2-design.md`. Read
it with the newest handoff in `docs/superpowers/`.

**Scope:** `scratch/post-no-paging.md` (git ignores it) lists every
POST entry, with its module, path, success codes, `returns` and media
types. The two POST entries that page (`orgs/list-attestations-bulk`,
`users/list-attestations-bulk`) are out of scope. So are the 25
non-paging POST entries already implemented (Gists, Issues, Orgs, Pulls,
Repos, Users), apart from the 204 engine fix that may affect them.

## Kickoff prompt for the new session

Paste this into a new session started in `/Users/brian/Dev/ghojo-v2`
on branch `v2`, in **Accept edits** (or Auto) permission mode:

> Read `docs/superpowers/plans/2026-12-10-implement-post-no-paging.md`
> and carry it out, start to finish, using subagents as it says. Work
> unattended: don't stop to ask; write open questions to the files the
> plan names and keep going. Don't run perl, prove or any tests.
> When it's done, commit the result on `v2` (don't push) and write the
> handoff the plan describes.

To review before committing, delete the "commit" sentence.

## Decisions made in this plan

The owner should confirm these before kickoff.

1. **No live test may change anything on GitHub.** A live test of a
   POST sends it to a target that doesn't exist, such as the repository
   `briandfoy/ghojo-no-such-repo` or the org `ghojo-no-such-org`, and
   expects `Ghojo::Error::NotFound` (404). That proves the method, path
   and token reach GitHub, with no side effect. The one exception is
   `markdown/render`, which changes nothing, so it gets a real success
   test. A POST with no placeholder in its path (`/user/codespaces`,
   `/credentials/revoke`) gets no live test. Its agent lists it in its
   notes under "Needs a live target".
2. **A 204 is a success with no objects.** A 204 has no media type, so
   the engine checks that its body is empty: an empty body is a
   success, and a body is a `Mismatch`. This holds even when the entry
   has a `returns` type for its other success codes, as `repos/merge`
   (`[ 201, 204 ]`) and three other mixed entries do.
3. **A response that isn't JSON is one object.** When none of an
   entry's `media_types` is JSON (`application/json` or a `+json`
   type), the engine passes the whole response body, as a string, to
   `returns->new`. This covers `markdown/render` (`Value::HTML`).
4. **An endpoint can have its own `base_url`.** When an entry has a
   `base_url` key (a whole origin, such as `https://uploads.github.com`),
   the engine sends the request there. Otherwise it uses the `base_url`
   the `Ghojo` object was made with, which defaults to
   `https://api.github.com`. Only `repos/upload-release-asset` has
   one; the schema gives no other operation its own server.
5. **Two stubs stay stubs:** `markdown/render-raw` sends `text/plain`,
   and `repos/upload-release-asset` sends the file's raw bytes. The
   engine sends only JSON bodies. Their notes say why.
6. **App-only operations** (Apps, `/app/...` paths) need a JWT, which
   Ghojo can't make. They're implemented, but get no live test.

## Rules every agent follows

Put these, word for word, in every subagent's prompt.

* Use the Read, Edit and Write tools for files. Never use the shell
  to read or write a file: no `cat`, `sed`, `echo >`, heredocs,
  `perl -pi`.
* Run one plain shell command at a time with absolute paths: no `cd`,
  `&&`, `||`, `;`, `$(...)`, backticks or redirection. A pipe only
  between read-only commands, such as `grep ... | head`.
* Keep `grep` patterns plain: no `|`, `(`, `$`, `%`, `*` or `;`, even
  in quotes. Run several simple greps, or Read the file at an offset.
* Never run `perl`, `prove`, `cover`, `curl`, or anything that
  installs, deletes or moves files. `podchecker` is allowed.
* Get every GitHub fact from `/Users/brian/Dev/ghojo-v2/schema/2026-03-10.json`
  (14 MB). Never read it whole. Grep for a bare word, such as
  `grep -n repos/merge /Users/brian/Dev/ghojo-v2/schema/2026-03-10.json`,
  then Read about 150 lines from the hit.
* Edit only the files your brief names. Other agents are editing other
  files at the same time.
* Don't stop to ask. Make the call, and write the question and the
  call you made to your own notes file.
* Don't commit.

Code style (from the owner's standing rules):

* Plain blessed objects; no `class` feature. Every type's `new` takes
  one hash ref, `new( HASH_REF )`; the `Value::*` types take one plain
  string.
* Postfix dereference only: `$h->%*`, `$a->@*`.
* After `my $class = ...`, never write the class name again.
* In `.pm` files, warn with `carp`, never `warn`. No `no strict 'refs'`.
* Use the `/a` flag on a regex only when it has `\d`, `\w` or another
  shortcut.
* Use `builtin` (`true`, `false`, `trim`) and `Mojo::Util` before
  writing a helper.
* Method POD sits right above its sub. POD says what a method does for
  the caller, never how the code works. Say "the token user". Wrap
  near 72 columns. "This response returns no message body." is the
  phrase for a 204.
* Tests go under `t-v2/`. Test::More calls without parentheses. No
  `__DATA__`; fixtures go inline. Diag only on failure, and on failure
  `fail`, `diag`, then `return;`. Tests state the expected values; no
  copied hashes, nothing read from `schema/`.

## Phase 1: engine and types (in parallel)

### Task 1: engine agent

**Files:**
- Modify: `lib-v2/Ghojo/Engine.pm` (`request_p`, `_result`, and the
  POD above `request`)
- Test: `t-v2/engine.t` (uses a `Mojolicious` app as a fake GitHub)
- Notes: `scratch/implement-post/Engine.md`

**Produces:** `request` / `request_p` return a success with no objects
for a 204. For an entry with no JSON media type, they return one
`returns` object made from the response body string. An entry with a
`base_url` key is sent to that origin instead of the engine's
`base_url`.

- [ ] **Step 1: Write failing subtests in `t-v2/engine.t`**, beside
  `no body` and `mismatch`, using the file's fake-app pattern:
  * `no content alternative`: an entry with `success => [ 201, 204 ]`
    and a `returns` type; the fake answers 204 with no body. Expect
    success, zero objects, no errors.
  * `no content with a body`: the same entry, but the fake answers 204
    with a body. Expect a `Ghojo::Error::Mismatch`, as `no body` does
    for a `returns => undef` entry.
  * `not json`: an entry with `media_types => [ 'text/html' ]` and
    `returns => 'Ghojo::Type::Value::HTML'`; the fake answers 200
    `text/html` with `<p>Hello</p>`. Expect one object whose value is
    `<p>Hello</p>`.
  * `boolean body`: an entry with a boolean body parameter, called
    with `builtin::true` and `builtin::false`. The fake app echoes the
    raw request body; expect the JSON to contain `true` and `false`,
    not `1` and `0`.
  * `endpoint base url`: a second fake app on its own user agent, as
    the `download` subtest makes one. An entry whose `base_url` is that
    app's `nb_url` reaches the second app, not the engine's. The same
    entry without `base_url` reaches the engine's app.
- [ ] **Step 2:** Don't run the tests (the owner does). Read the
  subtests against `_result` and say in the notes which ones should
  fail now.
- [ ] **Step 3: Change `_result`.** After the 304 line, a 204 has no
  media type, so check that its body is empty: return
  `Ghojo::Result::Base->simple_success` when it is, and a `Mismatch`
  failure when it isn't. Before `$res->json`, when no entry in
  `media_types` matches `json`, build one `returns` object from
  `$res->body`, with the same `Mismatch` if `new` returns undef. If the
  `boolean body` subtest shows Mojo::JSON sends `1`/`0` for builtin
  booleans, write that in the notes as an open question; don't work
  around it.
- [ ] **Step 4: Change `request_p`.** Build the URL from the entry's
  `base_url` when it's defined (a `Mojo::URL` made from it), and from
  `$self->{base_url}` otherwise. Send the token to it the same way.
- [ ] **Step 5:** Update the engine's POD for all three cases, and run
  `podchecker` on `Engine.pm` and `engine.t`.

### Task 2: type agents, one per class

The orchestrator takes the `returns` classes in
`scratch/post-no-paging.md` that have no module under
`lib-v2/Ghojo/Type/`. There are 48. It skips `Value::String` and any
other class that turns out to exist. Each remaining class gets its own
agent.

**Files, for its class `Ghojo::Type::X::Y`:**
- Create: `lib-v2/Ghojo/Type/X/Y.pm`
- Test: `t-v2/types/x/y.t` (lower-case path, underscores, as the
  existing type tests are named)
- Notes: `scratch/implement-post/Types/X-Y.md`

**Produces:** a loadable class with `new( HASH_REF )` and one accessor
per schema field. Module agents rely on these class names exactly as
they appear in the `returns` values.

- [ ] **Step 1:** Find the schema the class stands for. Look in the
  operation's success response, and use `scratch/type-names.md` for
  names already decided.
- [ ] **Step 2: Write the type test**, copying the layout of
  `t-v2/types/code_of_conduct.t`: build an object from an inline hash
  with every required field, check each accessor's value, and check
  that `new` returns undef when a required field is missing.
- [ ] **Step 3: Write the module**, copying the layout and POD of
  `lib-v2/Ghojo/Type/CodeOfConduct.pm`. Fill in the "It comes from
  these API schemas:" list. A field that is another schema object
  becomes that object's type. If that type is another of the 48, use
  the class name it was given and add a note, but don't create it:
  its own agent writes it at the same time. If no type covers the
  object, keep it a plain hash and add a note.
- [ ] **Step 4:** Run `podchecker` on both new files.

A class that two modules both return is written once, by its own type
agent. Module agents never create or edit type modules. A module agent
that needs a change to a type writes it in its notes.

## Phase 2: module agents

Start these only after Phase 1 is done.

### What implementing a stub means

For each POST entry in the module that has `stub => true` and
`pages => false`, except the two in decision 5:

1. **Table.** In `lib-v2/Ghojo/Plumbing/<Module>.pm`, check the entry
   against the schema: parameters (path, query, then body, in schema
   order), `required`, `success`, `media_types`, `returns`, `scopes`,
   `private_scopes`, `any_of`/`one_of`, and `field` where a body name
   clashes with a path name. Fix what's wrong, then delete the
   `stub => true` line.
2. **Plumbing POD.** Remove "Not implemented yet." from the item. Make
   sure the item says which arguments are required and what a success
   holds. Use "This response returns no message body." for a 204.
3. **Porcelain.** In `lib-v2/Ghojo/Porcelain/<Module>.pm`, move the
   item from `=head2 Stubs` into the Methods list, keeping its
   signature. If Stubs is left empty, remove the heading, as
   CodesOfConduct did.
4. **Test** `t-v2/plumbing/<module>.t`:
   * Move the operation from the stub checks to the `implemented`
     checks, and fix any counts.
   * Add its expected success codes and body parameters to the
     per-operation checks that `gists.t` has (`success`,
     `body parameters`, `scopes`), adding those subtests if the file
     lacks them.
   * Add a no-network check: calling it with a required body value
     missing gives a `Ghojo::Error::Validation`. Calling it with
     `any_of`/`one_of` unmet gives the same.
   * Add the live 404 test from decision 1, in an `authenticated`
     subtest that skips without a token, as `gists.t` does.
5. **Notes.** Add a line for anything not done, any schema fix made to
   the table, and every operation that has no live test, with the
   reason.

At the end the agent runs `podchecker` on its three files. It reports
the number implemented, the number left as stubs and why, and the
schema fixes it made.

### The modules

One agent per module. Only that agent edits that module's
`Plumbing/<Module>.pm`, `Porcelain/<Module>.pm` and
`t-v2/plumbing/<module>.t`. Its notes go to
`scratch/implement-post/<Module>.md`.

| Module             | Stubs | Module            | Stubs |
| ------------------ | ----- | ----------------- | ----- |
| Repos              | 35    | Checks            | 4     |
| Actions            | 24    | CodeScanning      | 4     |
| Orgs               | 15    | CodeSecurity      | 4     |
| Codespaces         | 9     | AgentAutomations  | 3     |
| Projects           | 8     | Copilot           | 3     |
| Issues             | 7     | PullRequestStacks | 3     |
| CopilotSpaces      | 6     | SecretScanning    | 3     |
| Packages           | 6     | Users             | 3     |
| Apps               | 5     | Agents            | 2     |
| Git                | 5     | Markdown          | 2     |
| Reactions          | 5     | Migrations        | 2     |
| SecurityAdvisories | 5     | Oidc              | 2     |

These have 1 each: AgentTasks, Billing, Campaigns, Credentials,
DependencyGraph, HostedCompute, PrivateRegistries, Pulls, Teams. That
makes 174 in 33 modules. 172 are implemented, and `markdown/render-raw`
and `repos/upload-release-asset` stay stubs.

The one-stub modules are small. The orchestrator may give one agent up
to three of them, as long as each agent still owns all of its modules'
files.

The Repos agent also gives `repos/upload-release-asset` the line
`base_url => 'https://uploads.github.com',` right after `path`
(decision 4), and it stays a stub. It documents `base_url` with the
other keys under DESCRIPTION in `Plumbing/Repos.pm`. In `repos.t`,
every entry's key check allows `base_url` as an extra key, as it
allows `stub`. A new subtest checks that `repos/upload-release-asset`
has `https://uploads.github.com` and that no other entry has a
`base_url`.

Repos and Actions are long. Their agents work in table order and save
each entry as they go. A restarted agent skips any POST entry that no
longer has `stub`.

## Orchestration

The new session is the orchestrator. It doesn't implement anything
itself.

1. Read this plan, the newest handoff, `scratch/post-no-paging.md`,
   `lib-v2/Ghojo/Engine.pm`, `t-v2/plumbing/gists.t`, and one
   implemented POST entry (`gists/create` in
   `lib-v2/Ghojo/Plumbing/Gists.pm`).
2. List the missing type classes (Task 2). Start the engine agent and
   the first 12 type agents in the background. Each time a type agent
   finishes, start the next one, so about 12 are running at a time,
   until all 48 are done. If an agent fails or leaves its class
   unfinished, start one new agent for that class.
3. When the engine agent and every type agent are done, check their
   reports. Start the module agents,
   largest first, with no more than eight running at a time. Each
   brief holds the rules, "What implementing a stub means", its file
   names, its notes file, and the list of type classes Phase 1
   created.
4. If a module agent leaves stubs it should have done, start one new
   agent for that module to finish them. Never run two agents on the
   same module at once.
5. **Checking agent** (read-only), after every module is done. For
   each module it checks that:
   * every non-paging POST entry has no `stub`, except the two in
     decision 5;
   * every `returns` class, and every class a new type module names
     for one of its fields, exists under `lib-v2/Ghojo/Type`;
   * each entry's path placeholders are its required path parameters,
     in order;
   * no GET, paging or already-implemented entry changed (it compares
     with `git diff`);
   * the Porcelain Methods and Stubs lists match the table;
   * no live test can succeed in a way that changes GitHub.

   It reports each problem with the file and line.
6. Fix what it reports, at most one agent per module. Run `podchecker`
   on every changed `.pm` and `.t`.
7. Merge the notes into `scratch/questions.md`, under "POST
   implementation".
8. Update `docs/superpowers/2026-12-10-todo.md`. Add items for the
   operations that need a live target, for the two remaining stubs,
   and for the open engine questions. Write the handoff
   `docs/superpowers/<date>-ghojo-v2-handoff.md` with the counts per
   module, the decisions above, and the fact that no test was run.
9. Commit on `v2` if the kickoff prompt said to. Never push.

## Review focus

These are the failure modes a person is most likely to hit that the
module tests don't pin. Each line names where it's covered.

* A 204 alternative on an entry with a type, such as `repos/merge`
  when there's nothing to merge, must succeed with no objects
  (Task 1, `no content alternative`).
* Boolean body values must reach GitHub as JSON `true`/`false`
  (Task 1, `boolean body`).
* A body name that's also a path name (like item 18's `name`) must not
  be lost. The module agents check `field`, and the checking agent
  confirms it.
* A 202 operation (fork, transfer, cancel) returns before GitHub has
  done the work. Its POD must say the work happens later. The module
  agents do this in step 2.
* `any_of`/`one_of` entries must refuse a call with nothing chosen,
  without sending it. The module tests' Validation check covers this.

## Done when

* All 172 targeted stubs are implemented. `markdown/render-raw` and
  `repos/upload-release-asset` are stubs, with the reason in the
  notes.
* The engine handles a 204 alternative, a response that isn't JSON,
  and an entry's own `base_url`, with subtests in `t-v2/engine.t`.
* `repos/upload-release-asset` has
  `base_url => 'https://uploads.github.com'`.
* Every `returns` class exists, and each new class has a type test.
* POD, Porcelain lists and the module tests describe the implemented
  operations.
* `podchecker` passes on every changed file.
* The notes are merged, the to-do list is updated, and the handoff is
  written.
* No test has been run; the owner runs them.
