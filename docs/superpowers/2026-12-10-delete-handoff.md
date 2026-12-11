# Ghojo v2 handoff: DELETE stubs (2026-12-10)

Where the Ghojo v2 work stands after carrying out
`docs/superpowers/plans/2026-12-10-implement-delete.md`. This adds to
`2026-12-10-post-handoff.md`; read that one for everything before.

## What was done

All 196 DELETE entries are now implemented: 54 from before and 142 in
this pass. No DELETE entry is a stub. None of them pages.

| Module            | DELETEs | Before | This pass | Stubs left |
| ----------------- | ------- | ------ | --------- | ---------- |
| Actions           | 29      | 4      | 25        | 0          |
| Activity          | 4       | 0      | 4         | 0          |
| AgentAutomations  | 3       | 0      | 3         | 0          |
| AgentMerge        | 1       | 0      | 1         | 0          |
| Agents            | 6       | 0      | 6         | 0          |
| Apps              | 6       | 0      | 6         | 0          |
| Billing           | 1       | 0      | 1         | 0          |
| Campaigns         | 1       | 0      | 1         | 0          |
| CodeScanning      | 2       | 0      | 2         | 0          |
| CodeSecurity      | 3       | 0      | 3         | 0          |
| Codespaces        | 8       | 5      | 3         | 0          |
| Copilot           | 5       | 0      | 5         | 0          |
| CopilotSpaces     | 6       | 0      | 6         | 0          |
| Dependabot        | 3       | 3      | 0         | 0          |
| Gists             | 3       | 3      | 0         | 0          |
| Git               | 1       | 0      | 1         | 0          |
| HostedCompute     | 1       | 0      | 1         | 0          |
| Interactions      | 4       | 0      | 4         | 0          |
| Issues            | 13      | 8      | 5         | 0          |
| Migrations        | 5       | 0      | 5         | 0          |
| Oidc              | 2       | 0      | 2         | 0          |
| Orgs              | 20      | 14     | 6         | 0          |
| Packages          | 6       | 0      | 6         | 0          |
| PrivateRegistries | 1       | 0      | 1         | 0          |
| Projects          | 2       | 0      | 2         | 0          |
| Pulls             | 3       | 3      | 0         | 0          |
| Reactions         | 5       | 0      | 5         | 0          |
| Repos             | 32      | 3      | 29        | 0          |
| SecretScanning    | 2       | 0      | 2         | 0          |
| Teams             | 7       | 0      | 7         | 0          |
| Users             | 11      | 11     | 0         | 0          |
| Total             | 196     | 54     | 142       | 0          |

Also:

* **Types.** Four new classes under `lib-v2/Ghojo/Type/`, each with a
  test under `t-v2/types/`: `Copilot::SeatsCancelled`,
  `Billing::DeleteBudget`,
  `Repository::CodeScanningAnalysis::Deletion` and
  `Repository::Automation::TagMembership`. All four names were already
  in `scratch/type-names.md` or its "parts" rule; none was renamed.
  Each response is a bare object, so no entry needs a `list_key` for
  them.
* **Modules.** For each operation: the table was checked against the
  schema and `stub` removed; the Plumbing POD was finished; the
  Porcelain item moved from Stubs to Methods; and the test gained
  `success`, `body parameters` and `scopes` checks, a no-network
  Validation check where a body value is required, and a live 404
  test where one can't delete anything.
* **Engine.** No change.
* **Schema fixes to the tables** (besides removing `stub`):
  * `actions/delete-actions-cache-by-key`: `list_key` is now
    `actions_caches`.
  * `codespaces/delete-for-authenticated-user` and
    `codespaces/delete-from-organization` (202): `returns` is now
    `empty_object`. The `accepted` component is a JSON object with no
    properties (schema line 372592).
  * `repos/delete-deployment`: `scopes` is now `[ 'repo_deployment' ]`
    (GitHub says `repo` or `repo_deployment`), as the POST pass did for
    `repos/create-deployment`.
  * `projects/delete-item-for-org` and `projects/delete-item-for-user`:
    path parameters are now in placeholder order.
* A read-only checking agent compared everything with the plan. Its
  report, `scratch/implement-delete/check-report.md`, found no
  problems. It noted misaligned hash keys and long new POD lines in
  some tests. A fix pass realigned the keys in `codespaces.t`,
  `issues.t`, `copilot.t` and `packages.t`, and rewrapped new POD in
  `git.t`, `apps.t`, `projects.t` and `repos.t`. Only whitespace and
  line breaks changed.

## Decisions in the plan

1. A live DELETE test must never be able to delete anything. It goes
   to a target that doesn't exist and expects `NotFound` (404).
   `/user/...` paths and paths with no placeholder get a live test only
   when a made-up id makes a 404 certain.
2. Empty bodies follow the owner's ruling, "the endpoint should accept
   only what github claims to return". A 204 must have an empty body;
   `empty_object` only where the schema documents one.
3. No engine change.
4. 301 is left as it is: `issues/remove-dependency-blocked-by` and
   `issues/remove-relates-to` list `[ 200, 301 ]`, as
   `issues/remove-label` does.
5. App-only operations are implemented but get no live test.

## Calls made during the work

* **`/user/...` live tests.** Seven use an id or name that can't
  exist: id 0 for `repos/decline-invitation-for-authenticated-user`,
  `apps/remove-repo-from-installation-for-authenticated-user` and the
  two `/user/migrations/...` DELETEs; a name with the current time in
  it for `codespaces/delete-for-authenticated-user` and the two
  `/user/packages/...` DELETEs. To-do item 107 asks the owner to
  confirm.
* **No live test** for the two notification-thread DELETEs, the four
  legacy `/teams/{team_id}` DELETEs,
  `interactions/remove-restrictions-for-authenticated-user`, the two
  basic-auth Apps DELETEs and the three app-only Apps DELETEs.
* **Required query values.** `actions.t` checks that
  `delete-actions-cache-by-key` without `key` is a Validation error;
  AgentAutomations has no such check for its required query values.
* **Path order.** Where the schema lists path parameters out of path
  order (Packages, `actions/delete-environment-variable`,
  `repos/disable-deployment-protection-rule`), the tables keep path
  order, as the rest of each module does.
* **Body `oneOf`.** `repos/remove-team-access-restrictions` and
  `repos/remove-status-check-contexts` accept an object or a bare
  array; Ghojo sends the object and requires its key, as their POSTs do.

Deviations and interruptions:

* Small modules were grouped, as the plan allows: CodeScanning, Oidc
  and Projects; SecretScanning, Billing and PrivateRegistries;
  AgentMerge, Campaigns and Git. That made 21 module agents.
* The Agents agent and the AgentAutomations agent waited at permission
  prompts until the owner answered them. Nothing else stopped.

## Not run

No test was run: no `perl` or `prove`. `podchecker` passes on every
changed file. The DELETE work is commit 7505cbd.

## Decisions for the owner

Each is an item in `2026-12-10-todo.md` (items 105 to 115).

* Run the 27 module tests and four type tests.
* Operations that need a live target.
* Whether the `/user/...` live tests (id 0, time-stamped names) are
  safe enough.
* The 301 alternatives on the two new Issues DELETEs.
* `Billing::DeleteBudget`: `id` (schema) versus `budget_id` (example).
* The Codespaces 202 `empty_object`, whose schema example is `null`.
* Multi-segment path values (`git/delete-ref`'s `ref`,
  `orgs/delete-attestations-by-subject-digest`'s `subject_digest`) are
  escaped to `%2F`.
* Live tests that may get 403 or another status instead of 404.
* Required query values with no Validation check (AgentAutomations).
* `orgs_delete`'s POD (from before) doesn't say the work happens
  later.
* "Either" scopes and the other per-module questions.

## Where the notes are

All in `scratch/`, which git ignores:

* `scratch/questions.md`, under "DELETE implementation": every open
  question, with the call made.
* `scratch/implement-delete/`: each type agent's notes (`Types/*.md`),
  each module agent's notes (`<Module>.md`), the checking agent's
  report (`check-report.md`), the briefs (`module-brief.md`,
  `type-brief.md`) and `STATUS.md`.
