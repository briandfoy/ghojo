# Plan: implement the PUT stubs (2026-12-10)

> **For agentic workers:** carry this out with subagents, one per
> module, as "Orchestration" says.

**Goal:** Turn 103 of the 104 PUT stubs into working operations.

**Architecture:** This is the same approach as
`plans/2026-12-10-implement-delete.md` and uses the same rules. First,
eight type agents write the missing `returns` classes. Then one agent
per `Ghojo::Plumbing` module drops `stub` from its PUT entries, checks
each one against the schema, and updates its POD, Porcelain list and
test. No two agents edit the same file. The engine needs no change.

**Spec:** `docs/superpowers/specs/2026-12-02-ghojo-v2-design.md`, with
`docs/superpowers/2026-12-10-delete-handoff.md` and the DELETE plan.

**Scope:** `scratch/put-survey.md` (git ignores it) lists all 142 PUT
entries. None of them pages. 38 are already implemented, and 104 are
stubs.

This plan runs in the session that wrote it. That session is the
orchestrator.

## Decisions made in this plan

1. **A live PUT test must never be able to change anything.** It sends
   the PUT to a target that doesn't exist and expects
   `Ghojo::Error::NotFound` (404). This is the same rule as decision 1
   of the DELETE plan: the first thing the path names must not exist.
   Use `briandfoy/ghojo-no-such-repo`, `ghojo-no-such-org`,
   `ghojo-no-such-user`, `ghojo-no-such-enterprise`, or id 0 under
   `/user/...`.
   * These get no live test, and the agent lists them under "Needs a
     live target": `activity/mark-notifications-as-read` (`/notifications`),
     `interactions/set-restrictions-for-authenticated-user`
     (`/user/interaction-limits`), and any other path where a 404
     isn't certain.
   * A PUT to `/user/starred/{owner}/{repo}` or
     `/user/following/{username}` may only name a repository or user
     that doesn't exist.
2. **Empty bodies follow the owner's ruling** that "the endpoint should
   accept only what github claims to return". A 204 must have an empty
   body. `returns => undef` accepts only an empty body. Several stubs
   have `returns => undef` but list a JSON media type for a success
   status: the two Oidc 201s, the Agents secrets 201s, and the two
   notification 202s. For each, the agent checks what the schema
   documents for that status:
   * an empty object: `returns => 'empty_object'`;
   * an object with properties: its type;
   * nothing: `media_types` for that status becomes `[]`.

   One `returns` serves every status. A 204 alternative is always an
   empty success, whatever `returns` says.
3. **No engine change.** The engine already sends a body with any
   method. It already handles 204, 304, 202 and the per-status
   `media_types`. A 205 is treated like a 204 only if the engine says
   so; if it doesn't, the agent notes it and leaves the entry as the
   schema says.
4. **One stub stays a stub:**
   `copilot/set-copilot-content-exclusion-for-organization`. Its
   request body is a free-form object keyed by repository. The engine
   sends only named body parameters, so it can't send that body. The
   Copilot agent notes why.
5. **Bodies with alternatives** (an object or a bare array, as in
   `repos/set-status-check-contexts`) send the object form and require
   its key, as the POST and DELETE twins do.
6. **App-only operations** (JWT, `/app/...`, `/installation/...`) are
   implemented but get no live test.

## Rules every agent follows

The briefs in `scratch/implement-put/` carry the "Rules every agent
follows" and "Code style" sections of
`scratch/implement-delete/module-brief.md`, word for word, with
"DELETE" changed to "PUT".

## Phase 1: eight type agents

There is one agent per class, and all eight run at once. They follow
`scratch/implement-put/type-brief.md`, and their notes go to
`scratch/implement-put/Types/X-Y.md`.

| Class                                                      | Returned by      |
| ---------------------------------------------------------- | ---------------- |
| `Ghojo::Type::Copilot::ContentExclusionMessage`            | Copilot (1)      |
| `Ghojo::Type::Organization::Team::CopilotCustomizations`   | Copilot (1)      |
| `Ghojo::Type::Organization::CopilotCodeReviewRunner`       | Copilot (1)      |
| `Ghojo::Type::CodeSecurity::DefaultConfiguration`          | CodeSecurity (2) |
| `Ghojo::Type::Repository::PullRequest::AgentMerge`         | AgentMerge (1)   |
| `Ghojo::Type::Repository::PullRequest::MergeAsyncResult`   | Pulls (1)        |
| `Ghojo::Type::Repository::PullRequest::UpdateBranchResult` | Pulls (1)        |
| `Ghojo::Type::Repository::DependabotRunnerSettings`        | Dependabot (1)   |

The operations: `copilot/set-copilot-content-exclusion-for-organization`,
`copilot/set-copilot-team-customizations`,
`copilot/set-organization-code-review-runner`,
`code-security/set-configuration-as-default` and its
`-for-enterprise` twin, `agent-merge/put-agent-merge-enrollment`,
`pulls/merge-async`, `pulls/update-branch` and
`dependabot/set-repository-runner-settings`.

`Copilot::ContentExclusionMessage` is written even though its
operation stays a stub. The class name is already in the table, and a
`returns` class must exist.

## Phase 2: module agents

Start these when all eight type agents are done. They follow
`scratch/implement-put/module-brief.md`, which is the DELETE module
brief with "PUT" for "DELETE" and the decisions above. Notes go to
`scratch/implement-put/<Module>.md`.

| Module           | Stubs | Module           | Stubs |
| ---------------- | ----- | ---------------- | ----- |
| Actions          | 37    | Pulls            | 2     |
| Repos            | 14    | Apps             | 2     |
| Copilot          | 9     | CodeSecurity     | 2     |
| Agents           | 6     | Codespaces       | 1     |
| CopilotSpaces    | 6     | Issues           | 1     |
| Activity         | 5     | AgentAutomations | 1     |
| Teams            | 5     | AgentMerge       | 1     |
| Interactions     | 4     | Migrations       | 1     |
| Orgs             | 3     | Oidc             | 1     |
| Dependabot       | 3     |                  |       |

That's 104 stubs in 19 modules. Users and Gists have PUT entries but
no stubs. Up to three one- or two-stub modules may share an agent.
No more than eight agents run at a time, and the largest modules go
first.

Notes for particular modules:

* **Repos:** `repos/create-or-update-file-contents` sends `content` as
  Base64. Its POD says so; Ghojo doesn't encode it.
  `repos/update-information-about-pages-site` has an `any_of` that
  names `public`, which isn't a body parameter (to-do item 17). The
  agent checks the schema and fixes the set or notes it.
* **Actions:** this is the long one. Work in table order, and save
  after each entry.

## Orchestration

1. Write `scratch/implement-put/type-brief.md` and `module-brief.md`
   from the DELETE briefs. Start the eight type agents in the
   background.
2. When they're done, start the module agents, eight at a time.
   Keep `scratch/implement-put/STATUS.md` current as they go.
3. Run a read-only checking agent with the DELETE plan's checks,
   applied to PUT, plus one more: every `returns => undef` entry with
   a JSON media type has been dealt with as decision 2 says. Its
   report goes to `scratch/implement-put/check-report.md`.
4. Fix what it reports, with one agent per module. Run `podchecker` on
   every changed file.
5. Merge the notes into `scratch/questions.md`, under "PUT
   implementation". Add to-do items after the last one, and write
   `docs/superpowers/2026-12-10-put-handoff.md`.
6. Don't commit, and don't run any tests.

## Done when

* No PUT entry is a stub, apart from
  `copilot/set-copilot-content-exclusion-for-organization`.
* The eight types exist, with tests.
* The POD, Porcelain lists and module tests describe the implemented
  operations, and `podchecker` passes.
* The notes are merged, the to-do list is updated, and the handoff is
  written. Nothing is committed or run.
