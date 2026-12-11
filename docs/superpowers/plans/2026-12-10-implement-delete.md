# Plan: implement the DELETE stubs (2026-12-10)

> **For agentic workers:** carry this out with subagents, one per
> module, as "Orchestration" says. Steps use checkboxes for tracking.

**Goal:** Turn all 142 DELETE stubs into working operations.

**Architecture:** This works like
`plans/2026-12-10-implement-post-no-paging.md` and reuses its rules.
First, four type agents write the four missing `returns` classes. Then
one agent per `Ghojo::Plumbing` module drops `stub` from its DELETE
entries, checks each entry against the schema, and updates its POD,
Porcelain list and test. No two agents edit the same file. The engine
needs no change.

**Tech stack:** Perl v5.40, Mojolicious, Test::More.

**Spec:** `docs/superpowers/specs/2026-12-02-ghojo-v2-design.md`. Read
it with `docs/superpowers/2026-12-10-post-handoff.md` and the POST
plan.

**Scope:** `scratch/delete-survey.md` (git ignores it) lists all 196
DELETE entries. None of them pages. 54 are already implemented, and
the 142 stubs are this plan's work.

## Kickoff prompt for the new session

> Read `docs/superpowers/plans/2026-12-10-implement-delete.md` and
> carry it out, start to finish, using subagents as it says. Work
> unattended: don't stop to ask; write open questions to the files the
> plan names and keep going. Don't run perl, prove or any tests.
> Don't commit. When it's done, write the handoff the plan describes.

Start it in **Accept edits** mode, or most agents will stop at
permission prompts.

## Decisions made in this plan

1. **A live DELETE test must never be able to delete anything.** It
   sends the DELETE to a target that doesn't exist and expects
   `Ghojo::Error::NotFound` (404). The first thing the path names
   (the repository, org, user, enterprise, gist or app) must be one
   that doesn't exist: `briandfoy/ghojo-no-such-repo`,
   `ghojo-no-such-org`, `ghojo-no-such-user`,
   `ghojo-no-such-enterprise`. Never use a real repository, org or
   user with a made-up id further along the path. Some DELETEs act on
   the token user's own things with no placeholder for the owner:
   `/user/...` paths, `/installation/token`, and paths with no
   placeholder at all. These get a live test only when a made-up id
   in the path makes a 404 certain, such as
   `/user/codespaces/{codespace_name}` with a name that can't exist.
   Otherwise they get no live test, and the agent lists them in its
   notes under "Needs a live target".
2. **Empty bodies follow the owner's ruling** that "the endpoint should
   accept only what github claims to return". A 204 must have an empty
   body. `returns => undef` accepts only an empty body.
   `returns => 'empty_object'` is only for a status whose schema
   documents an empty object.
3. **No engine change.** The engine already sends a body for the 15
   DELETE stubs with body parameters, and already handles 204, 304,
   202 and the per-status `media_types`.
4. **301 is left as it is.** Two stubs (`issues/remove-dependency-blocked-by`,
   `issues/remove-relates-to`) list `[ 200, 301 ]`, as the implemented
   `issues/remove-label` does. The engine turns a 301 for an entry with
   a `returns` type into a `Mismatch`. They're implemented as the
   schema says, and the 301 question goes in the handoff for the
   owner.
5. **App-only operations** (JWT, `/app/...`, `/installation/token`)
   are implemented but get no live test.

## Rules every agent follows

Put the "Rules every agent follows" and "Code style" sections of the
POST plan, word for word, in every subagent's prompt. Add these:

* The `authenticated` subtest requires a token: copy the one in
  `t-v2/plumbing/gists.t` exactly (`ok defined $token, 'has an API
  token' or return;`). Don't make it skip.
* `media_types` is a hash keyed by success status. A status with no
  body has `[]`.
* Save your work after each entry, so it survives an interruption. A
  restarted agent skips any DELETE entry that no longer has `stub`.

## Phase 1: four type agents

One agent per class, all four at once, as Task 2 of the POST plan
describes (its files, steps and rules). The notes go to
`scratch/implement-delete/Types/X-Y.md`.

| Class                                                     | Returned by          |
| --------------------------------------------------------- | -------------------- |
| `Ghojo::Type::Copilot::SeatsCancelled`                    | Copilot (2)          |
| `Ghojo::Type::Billing::DeleteBudget`                      | Billing (1)          |
| `Ghojo::Type::Repository::CodeScanningAnalysis::Deletion` | CodeScanning (1)     |
| `Ghojo::Type::Repository::Automation::TagMembership`      | AgentAutomations (1) |

Before starting them, the orchestrator checks that `scratch/type-names.md`
and the design spec's naming rules agree with these names. If one
doesn't fit, it renames the class in the brief and records the change
in `scratch/implement-delete/STATUS.md`. The module agent then uses
the new name.

## Phase 2: module agents

Start these only when all four type agents are done.

### What implementing a stub means

For each DELETE entry in the module that has `stub => true`:

1. **Table.** In `lib-v2/Ghojo/Plumbing/<Module>.pm`, check the entry
   against the schema: parameters (path, query, then body, in schema
   order), `required`, `success`, `media_types`, `returns`, `scopes`,
   `private_scopes`, and `field` where a body name clashes with a path
   name. Fix what's wrong, then delete the `stub => true` line.
2. **Plumbing POD.** Remove "Not implemented yet." from the item. Make
   sure the item says which arguments are required and what a success
   holds. Use "This response returns no message body." for a 204, and
   for a 202 say the work happens later.
3. **Porcelain.** In `lib-v2/Ghojo/Porcelain/<Module>.pm`, move the
   item from `=head2 Stubs` into the Methods list, keeping its
   signature. If Stubs is left empty, remove the heading.
4. **Test** `t-v2/plumbing/<module>.t`:
   * Move the operation from the stub checks to the `implemented`
     checks, and fix any counts.
   * Add its expected success codes, body parameters and scopes to the
     per-operation checks (`success`, `body parameters`, `scopes`), as
     `gists.t` has them.
   * For an entry with a required body parameter, add a no-network
     check: calling it without that value gives a
     `Ghojo::Error::Validation`.
   * Add the live 404 test from decision 1 to the `authenticated`
     subtest.
5. **Notes** in `scratch/implement-delete/<Module>.md`: anything not
   done, any schema fix made to the table, every operation that has no
   live test and why, and every `empty_object` entry with the schema
   evidence for it.

At the end the agent runs `podchecker` on its three files. It reports
the number implemented, the number left as stubs and why, and the
schema fixes it made.

### The modules

One agent per module. Only that agent edits that module's
`Plumbing/<Module>.pm`, `Porcelain/<Module>.pm` and
`t-v2/plumbing/<module>.t`.

| Module            | Stubs | Module            | Stubs |
| ----------------- | ----- | ----------------- | ----- |
| Repos             | 29    | Interactions      | 4     |
| Actions           | 25    | AgentAutomations  | 3     |
| Teams             | 7     | CodeSecurity      | 3     |
| Agents            | 6     | Codespaces        | 3     |
| Apps              | 6     | CodeScanning      | 2     |
| CopilotSpaces     | 6     | Oidc              | 2     |
| Orgs              | 6     | Projects          | 2     |
| Packages          | 6     | SecretScanning    | 2     |
| Copilot           | 5     | AgentMerge        | 1     |
| Issues            | 5     | Billing           | 1     |
| Migrations        | 5     | Campaigns         | 1     |
| Reactions         | 5     | Git               | 1     |
| Activity          | 4     | HostedCompute     | 1     |
|                   |       | PrivateRegistries | 1     |

That's 142 stubs in 27 modules. Dependabot, Gists, Pulls and Users
have DELETE entries but no stubs. The orchestrator may give one agent
up to three modules of one or two stubs each, as long as each agent
still owns all of its modules' files.

## Orchestration

The new session is the orchestrator. It doesn't implement anything
itself.

1. Read this plan, the POST plan, the POST handoff,
   `scratch/delete-survey.md`, `scratch/implement-post/module-brief.md`
   and `scratch/implement-post/type-brief.md`. Write the two briefs
   for this work to `scratch/implement-delete/module-brief.md` and
   `type-brief.md`.
2. Start the four type agents in the background.
3. When all four are done, check their reports. Start the module
   agents, largest first, with no more than eight running at a time.
4. Keep `scratch/implement-delete/STATUS.md` current: what's done,
   what's running, and what's next. If the session stops (a usage
   limit), the next one picks up from there.
5. If a module agent leaves stubs it should have done, start one new
   agent for that module to finish them. Never run two agents on the
   same module at once.
6. **Checking agent** (read-only), after every module is done. For
   each module it checks that:
   * no DELETE entry has `stub`;
   * every `returns` class exists under `lib-v2/Ghojo/Type`;
   * each entry's path placeholders are its required path parameters,
     in order;
   * no non-DELETE entry changed (it compares with `git diff`);
   * the Porcelain Methods and Stubs lists match the table;
   * every `empty_object` has schema evidence for its status;
   * every live DELETE test targets something named in decision 1 as
     missing, so it can't delete anything real.

   It writes its report to `scratch/implement-delete/check-report.md`.
7. Fix what it reports, at most one agent per module. Run `podchecker`
   on every changed `.pm` and `.t`.
8. Merge the notes into `scratch/questions.md`, under "DELETE
   implementation".
9. Add to-do items to `docs/superpowers/2026-12-10-todo.md`, numbered
   after the last one, for the operations that need a live target, the
   301 question, and anything else open. Write the handoff
   `docs/superpowers/2026-12-10-delete-handoff.md`: counts per module,
   the decisions above, the calls made, and the fact that no test was
   run.
10. Don't commit.

## Review focus

* A live DELETE test that names a real repository, org or user could
  delete real data. Decision 1 and the checking agent's last check
  cover this.
* A DELETE that answers 200 with a body, as the Copilot seat
  cancellations do, must return its type, not a no-body success. The
  module agents check `returns` against the schema.
* `[ 204, 304 ]` and `[ 202, 304 ]` entries: a 304 is a success with no
  objects, and the engine already does this.
* The 15 DELETE stubs with a body must send it. The engine already
  sends a body for any method.
* `[ 200, 301 ]`: see decision 4.

## Done when

* No DELETE entry is a stub.
* The four new types exist, with tests.
* The POD, the Porcelain lists and the module tests describe the
  implemented operations.
* `podchecker` passes on every changed file.
* The notes are merged, the to-do list is updated, and the handoff is
  written.
* No test has been run and nothing is committed.
