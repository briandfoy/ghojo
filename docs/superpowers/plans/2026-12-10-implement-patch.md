# Plan: implement the PATCH stubs (2026-12-10)

> **For agentic workers:** carry this out with subagents, one per
> module, as "Orchestration" says.

**Goal:** Turn the 67 PATCH stubs into working operations.

**Architecture:** This works the same way as
`plans/2026-12-10-implement-put.md` and follows the same rules. A
survey comes first. Then one type agent writes each missing `returns`
class. Then one agent per `Ghojo::Plumbing` module drops `stub` from
that module's PATCH entries, checks each entry against the schema, and
updates the module's POD, Porcelain list and test. No two agents edit
the same file. The engine should need no change.

**Spec:** `docs/superpowers/specs/2026-12-02-ghojo-v2-design.md`, with
`docs/superpowers/2026-12-10-put-handoff.md` and the PUT plan.

**Scope:** 80 entries in the Plumbing tables use PATCH. 13 are already
implemented, and 67 are stubs.

This plan runs in its own session. That session is the orchestrator.

## Before starting

The working tree must hold no uncommitted changes under `lib-v2/` or
`t-v2/`. The PUT pass and the rest of the POST pass both touch the
same Plumbing modules and tests as this one. Check with
`git status --short lib-v2 t-v2`. If anything shows, write that to
`scratch/questions.md`, stop, and tell the owner. Don't start the
agents.

## Decisions made in this plan

1. **A live PATCH test must never be able to change anything.** It
   sends the PATCH to a target that doesn't exist and expects
   `Ghojo::Error::NotFound` (404). This is decision 1 of the PUT plan:
   the first thing the path names must not exist. Use
   `briandfoy/ghojo-no-such-repo`, `ghojo-no-such-org`,
   `ghojo-no-such-user`, `ghojo-no-such-enterprise`, or id 0 under
   `/user/...`.
   * A PATCH whose path starts at `/user` (such as
     `users/update-authenticated`) gets no live test unless an id in
     the path can be 0. The agent lists it under "Needs a live target".
     So does any other path where a 404 isn't certain.
2. **Empty bodies follow the owner's ruling** that "the endpoint should
   accept only what github claims to return". A 204 or 205 must have an
   empty body. `returns => undef` accepts only an empty body.
   `returns => 'empty_object'` is used only where the schema documents
   an empty object for that status. One `returns` serves every status.
3. **Bodies where nothing is required.** Many PATCH bodies are "change
   any of these". The rule depends on what the schema says:
   * the schema has `anyOf` or `minProperties: 1`: the entry gets an
     `any_of` with one set per property, so a call has to send at
     least one;
   * the schema says neither: every value stays optional and has no
     Validation check, and a call with none sends `{}`, as the PUT
     pass decided for its ten such bodies.
4. **No engine change.** The engine already sends a JSON body with any
   method, and handles 204, 205, 304 and per-status `media_types`. It
   can also send a `raw` body and `header` parameters. If a PATCH's
   request body isn't `application/json`, the agent checks whether
   `raw` covers it. If it doesn't, the entry stays a stub and the
   agent notes why.
5. **Free-form bodies stay stubs.** A body that is an object keyed by
   caller-chosen names (`additionalProperties` with no named
   properties) can't be sent as named body parameters. That entry
   stays a stub, like `copilot/set-copilot-content-exclusion-for-organization`.
6. **App-only operations** (JWT, `/app/...`, `/installation/...`) are
   implemented but get no live test.
7. **"Either" scopes** are read as "all", as in the earlier passes.

## Rules every agent follows

The briefs in `scratch/implement-patch/` carry the "Rules every agent
follows" and "Code style" sections of
`scratch/implement-put/module-brief.md`, word for word, with "PUT"
changed to "PATCH".

## Phase 0: survey

The orchestrator writes `scratch/patch-survey.md`. For each of the 67
stubs it records:

* the operationId;
* the module;
* the success statuses;
* the `returns` value in the table;
* whether that class exists under `lib-v2/Ghojo/Type/`;
* whether the request body is required, and whether it has `anyOf` or
  `minProperties`;
* the request body's media type.

Then it lists the `returns` classes that don't exist yet. Each name
comes from `scratch/type-names.md` or its "parts" rule. A missing
class whose schema is already covered by an existing class under
another name is a question for the owner, not a new class.

## Phase 1: type agents

There is one agent per missing class, and all of them run at once. No
more than eight run at a time. They follow
`scratch/implement-patch/type-brief.md`, which is the PUT type brief
with the class list replaced. Their notes go to
`scratch/implement-patch/Types/X-Y.md`. If the survey finds no missing
classes, skip this phase.

## Phase 2: module agents

Start these when every type agent is done. They follow
`scratch/implement-patch/module-brief.md`, which is the PUT module
brief with "PATCH" for "PUT" and the decisions above. Notes go to
`scratch/implement-patch/<Module>.md`.

| Module             | Stubs | Module            | Stubs |
| ------------------ | ----- | ----------------- | ----- |
| Repos              | 10    | Checks            | 2     |
| Orgs               | 6     | Apps              | 2     |
| Actions            | 5     | Agents            | 2     |
| SecretScanning     | 4     | AgentAutomations  | 2     |
| CodeScanning       | 4     | PrivateRegistries | 1     |
| Migrations         | 3     | HostedCompute     | 1     |
| Dependabot         | 3     | Git               | 1     |
| Users              | 2     | Codespaces        | 1     |
| Teams              | 2     | CodeQuality       | 1     |
| SecurityAdvisories | 2     | Campaigns         | 1     |
| Projects           | 2     | Billing           | 1     |
| Issues             | 2     | Activity          | 1     |
| Interactions       | 2     |                   |       |
| Copilot            | 2     |                   |       |
| CodeSecurity       | 2     |                   |       |

That's 67 stubs in 27 modules. Up to three of the one- or two-stub
modules may share an agent. No more than eight agents run at a time,
and the largest modules go first.

Notes for particular modules:

* **Projects:** the POST handoff's "Projects path order" says 16
  Projects stubs list their path parameters out of placeholder order. Fix the order in the PATCH
  entries this pass touches. Note the others.
* **Users:** `users/update-authenticated` is already implemented, so
  it shows the Users style. The two Users stubs follow it.
* **Repos:** `repos/update` is already implemented and long. Check that
  the new entries use the same `any_of` treatment as decision 3, and
  leave `repos/update` alone unless the check agent finds it wrong.

## Orchestration

1. Check "Before starting". Then do Phase 0.
2. Write `scratch/implement-patch/type-brief.md` and `module-brief.md`
   from the PUT briefs. Start the type agents in the background.
3. When they're done, start the module agents, eight at a time. Keep
   `scratch/implement-patch/STATUS.md` current as they go.
4. Run a read-only checking agent with the PUT plan's checks, applied
   to PATCH, plus one more: every entry with an `any_of` has a schema
   `anyOf` or `minProperties`, and every one with neither has no
   `any_of`. Its report goes to `scratch/implement-patch/check-report.md`.
5. Fix what it reports, with one agent per module. Run `podchecker` on
   every changed file.
6. Merge the notes into `scratch/questions.md`, under "PATCH
   implementation". Add to-do items after the last one in
   `docs/superpowers/2026-12-10-todo.md`, and write
   `docs/superpowers/2026-12-10-patch-handoff.md` in the shape of the
   PUT handoff.
7. Don't commit, and don't run any tests: no `perl` or `prove`.

## Done when

* No PATCH entry is a stub, apart from the ones that decision 4 or 5
  leaves, each with its reason in the handoff.
* Every `returns` class exists and has a test.
* The POD, Porcelain lists and module tests describe the implemented
  operations, and `podchecker` passes.
* The notes are merged, the to-do list is updated, and the handoff is
  written. Nothing is committed or run.
