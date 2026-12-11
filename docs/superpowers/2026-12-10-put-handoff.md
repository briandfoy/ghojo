# Ghojo v2 handoff: PUT stubs (2026-12-10)

Where the Ghojo v2 work stands after carrying out
`docs/superpowers/plans/2026-12-10-implement-put.md`. This adds to
`2026-12-10-delete-handoff.md`; read that one for everything before.

## What was done

There were 104 PUT stubs at the start. 103 are now implemented. One is
left, `copilot/set-copilot-content-exclusion-for-organization`, as the
plan's decision 4 says. None of the 142 PUT entries pages.

| Module           | PUTs | Before | This pass | Stubs left |
| ---------------- | ---- | ------ | --------- | ---------- |
| Actions          | 42   | 5      | 37        | 0          |
| Activity         | 5    | 0      | 5         | 0          |
| AgentAutomations | 1    | 0      | 1         | 0          |
| AgentMerge       | 1    | 0      | 1         | 0          |
| Agents           | 6    | 0      | 6         | 0          |
| Apps             | 2    | 0      | 2         | 0          |
| CodeSecurity     | 2    | 0      | 2         | 0          |
| Codespaces       | 8    | 7      | 1         | 0          |
| Copilot          | 9    | 0      | 8         | 1          |
| CopilotSpaces    | 6    | 0      | 6         | 0          |
| Dependabot       | 7    | 4      | 3         | 0          |
| Gists            | 1    | 1      | 0         | 0          |
| Interactions     | 4    | 0      | 4         | 0          |
| Issues           | 4    | 3      | 1         | 0          |
| Migrations       | 1    | 0      | 1         | 0          |
| Oidc             | 1    | 0      | 1         | 0          |
| Orgs             | 12   | 9      | 3         | 0          |
| Pulls            | 5    | 3      | 2         | 0          |
| Repos            | 17   | 3      | 14        | 0          |
| Teams            | 5    | 0      | 5         | 0          |
| Users            | 3    | 3      | 0         | 0          |
| Total            | 142  | 38     | 103       | 1          |

Also:

* **Types.** Nine new classes under `lib-v2/Ghojo/Type/`, each with a
  test under `t-v2/types/`. The eight type agents wrote
  `CodeSecurity::DefaultConfiguration`,
  `Copilot::ContentExclusionMessage`,
  `Organization::CopilotCodeReviewRunner`,
  `Organization::Team::CopilotCustomizations`,
  `Repository::DependabotRunnerSettings`,
  `Repository::PullRequest::AgentMerge`,
  `Repository::PullRequest::MergeAsyncResult` and
  `Repository::PullRequest::UpdateBranchResult`. The orchestrator
  wrote `User::Notification::MarkAsReadResult` (`message`, `url`).
  `Copilot::ContentExclusionMessage` is for the one stub left. Each
  response is a bare object, so none needs a `list_key`.
* **Modules.** For each operation: the table was checked against the
  schema and `stub` removed; the Plumbing POD was finished; the
  Porcelain item moved from Stubs to Methods; and the test gained
  `success`, `body parameters` and `scopes` checks, a no-network
  Validation check where a body value is required, and a live 404
  test where one can't change anything.
* **Engine.** The owner said to finish the two Activity mark-as-read
  PUTs, whose 202 is a JSON object and whose 205 has no body. The
  engine now treats a 205 like a 204: an empty body is a success with
  no objects, and any body is a `Mismatch`. `t-v2/engine.t` has a
  `reset content` subtest. Both PUTs return `MarkAsReadResult`; only
  `activity/mark-repo-notifications-as-read` has a live 404 test.
* **Schema fixes to the tables** (besides removing `stub`):
  * `agents/create-or-update-org-secret`,
    `agents/create-or-update-repo-secret`,
    `oidc/update-oidc-custom-sub-template-for-org` and
    `actions/set-custom-oidc-sub-claim-for-repo`: `returns` is now
    `empty_object`. Each 201 is the `empty-object` component.
  * `repos/update-information-about-pages-site`: the `any_of` lost its
    `[ 'public' ]` set. `public` is in the schema's `anyOf` but not in
    the body's properties, so no caller could meet it.
  * `activity/mark-notifications-as-read` and
    `activity/mark-repo-notifications-as-read`: `returns` is now
    `MarkAsReadResult`.
* **POD fixes.** `pulls/merge-async` no longer says the result "has
  the `uuid`"; it is in `details`, and only for a 202.
  `teams/add-or-update-repo-permissions-in-org` gained `moderate`.
  `repos/create-or-update-file-contents` says `content` must be
  Base64, encoded by the caller.
* A read-only checking agent compared everything with the plan. Its
  report is `scratch/implement-put/check-report.md`. A fix pass moved
  nine PUTs implemented before today to `empty_object`, since each
  JSON 201 or 202 is an empty object in the schema: the three Actions
  secret PUTs, the three Codespaces secret PUTs, the two Dependabot
  secret PUTs, and `orgs/convert-member-to-outside-collaborator`, whose
  POD now explains `async`. The report's other findings are left for
  the owner (to-do items 119 and 120).

## Decisions in the plan

1. A live PUT test must never be able to change anything. It goes to
   a target that doesn't exist and expects `NotFound` (404).
2. Empty bodies follow the owner's ruling, "the endpoint should accept
   only what github claims to return". A 204 must have an empty body;
   `empty_object` only where the schema documents one.
3. No engine change. The owner later overrode this for the 205.
4. `copilot/set-copilot-content-exclusion-for-organization` stays a
   stub: its body is a free-form object keyed by repository name, and
   the engine sends only named body parameters.
5. Bodies with alternatives send the object form and require its key.
6. App-only operations are implemented but get no live test.

## Calls made during the work

* **Required body, no required property.** Ten PUTs mark the body
  required but no property in it. Every value stays optional, with no
  Validation check; a call with none sends `{}`.
* **No live test** for the three legacy `/teams/{team_id}` PUTs,
  `activity/set-thread-subscription`, `PUT /notifications`,
  `PUT /user/interaction-limits` and the app-only
  `apps/suspend-installation`.
* **`/user/...` live tests.**
  `apps/add-repo-to-installation-for-authenticated-user` uses
  installation id 0 and repository id 0;
  `activity/star-repo-for-authenticated-user` uses
  `briandfoy/ghojo-no-such-repo`.
* **`pulls/merge-async`.** Its 409 and 400 carry a `MergeAsyncResult`,
  but come back as errors. No engine change.
* **`Organization::Team::CopilotCustomizations`** keeps only the two
  keys GitHub's descriptions name, though the schema allows others.
* **"Either" scopes** are read as "all", as for POST and DELETE.

Deviations and interruptions:

* Small modules were grouped, as the plan allows: Pulls and Issues;
  Apps and CodeSecurity; Codespaces, AgentAutomations and AgentMerge;
  Migrations and Oidc. That made 14 module agents, then four fix
  agents (Actions, Codespaces, Dependabot, Orgs).
* The Activity agent left the two mark-as-read PUTs as stubs, since
  one `returns` couldn't serve both a JSON 202 and an empty 205. The
  owner said to finish them; the orchestrator made the engine change
  and the type. `scratch/implement-put/Activity.md` predates that.

## Not run

No test was run: no `perl` or `prove`. `podchecker` passes on every
changed file. Nothing is committed.

The tree also holds work that isn't the PUT work: raw and header
bodies in `Engine.pm`, `markdown/render-raw`,
`repos/upload-release-asset` and `orgs/list-attestations-bulk`.
Commit it apart (to-do item 120).

## Decisions for the owner

Each is an item in `2026-12-10-todo.md` (items 116 to 132).

* Run the tests and the live tests (116, 117).
* The `null` example on every `empty_object` PUT (118).
* Ten returned types with no type test (119).
* The non-PUT work in the tree, and a stray `docs =>'` in
  `Markdown.pm` (120, 121).
* Two long POD lines from the 205 change in `Engine.pm` (122).
* The content exclusion stub (123).
* The `pulls/merge-async` 409 and 400 (124).
* `CopilotCustomizations`' dropped keys (125).
* Operations that need a live target, and whether the `/user/...`
  live tests are safe enough (126, 127).
* Required bodies with no required property (128).
* `Content-Length: 0` on bodiless PUTs (129).
* More "either" scopes (130).
* Items 96 and 101, which the check fixes partly settle (131).
* The other per-module and type questions (132).

## Where the notes are

All in `scratch/`, which git ignores:

* `scratch/questions.md`, under "PUT implementation": every open
  question, with the call made.
* `scratch/implement-put/`: each type agent's notes (`Types/*.md`),
  each module agent's notes (`<Module>.md`), the checking agent's
  report (`check-report.md`), the briefs (`module-brief.md`,
  `type-brief.md`) and `STATUS.md`.
