# Ghojo v2 handoff: PATCH stubs (2026-12-10)

Where the Ghojo v2 work stands after carrying out
`docs/superpowers/plans/2026-12-10-implement-patch.md`. This adds to
`2026-12-10-put-handoff.md`; read that one for everything before.

## What was done

There were 67 PATCH stubs at the start. All 67 are now implemented.
Decisions 4 and 5 left none: every PATCH request body is
`application/json` with named properties, so no entry needs `raw` and
none is a free-form object. None of the 80 PATCH entries pages.

| Module             | PATCHes | Before | This pass | Stubs left |
| ------------------ | ------- | ------ | --------- | ---------- |
| Actions            | 5       | 0      | 5         | 0          |
| Activity           | 1       | 0      | 1         | 0          |
| AgentAutomations   | 2       | 0      | 2         | 0          |
| Agents             | 2       | 0      | 2         | 0          |
| Apps               | 2       | 0      | 2         | 0          |
| Billing            | 1       | 0      | 1         | 0          |
| Campaigns          | 1       | 0      | 1         | 0          |
| Checks             | 2       | 0      | 2         | 0          |
| CodeQuality        | 1       | 0      | 1         | 0          |
| CodeScanning       | 4       | 0      | 4         | 0          |
| CodeSecurity       | 2       | 0      | 2         | 0          |
| Codespaces         | 1       | 0      | 1         | 0          |
| Copilot            | 2       | 0      | 2         | 0          |
| Dependabot         | 3       | 0      | 3         | 0          |
| Gists              | 2       | 2      | 0         | 0          |
| Git                | 1       | 0      | 1         | 0          |
| HostedCompute      | 1       | 0      | 1         | 0          |
| Interactions       | 2       | 0      | 2         | 0          |
| Issues             | 6       | 4      | 2         | 0          |
| Migrations         | 3       | 0      | 3         | 0          |
| Orgs               | 9       | 3      | 6         | 0          |
| PrivateRegistries  | 1       | 0      | 1         | 0          |
| Projects           | 2       | 0      | 2         | 0          |
| Pulls              | 2       | 2      | 0         | 0          |
| Repos              | 11      | 1      | 10        | 0          |
| SecretScanning     | 4       | 0      | 4         | 0          |
| SecurityAdvisories | 2       | 0      | 2         | 0          |
| Teams              | 2       | 0      | 2         | 0          |
| Users              | 3       | 1      | 2         | 0          |
| Total              | 80      | 13     | 67        | 0          |

Also:

* **Types.** Fourteen new classes under `lib-v2/Ghojo/Type/`, each with
  a test under `t-v2/types/`: `Hook::Config`, `Billing::UpdateBudget`,
  `CodeScanning::AiScanEnablement`, `CodeScanning::AiScanOrgSettings`,
  `Interactions::PullRequestCreationCap`,
  `Organization::CopilotCodeReviewSettings`,
  `Organization::SecretScanningPatternConfiguration`,
  `Repository::Branch::Protection::PullRequestReview`,
  `Repository::Branch::Protection::StatusChecks`,
  `Repository::CheckSuite::Preference`,
  `Repository::CodeQualitySetup::UpdateResponse`,
  `Repository::CodeScanningDefaultSetup::UpdateResponse`,
  `Repository::CopilotCodeReviewSettings` and
  `Repository::Import::Author`. Every name was already decided in
  `scratch/type-names.md`. Each response is a bare object, so none
  needs a `list_key`. The two `UpdateResponse` types have no required
  fields, so the `empty-object` 200 of their operations makes an empty
  object. The orchestrator wrote `Interactions::PullRequestCreationCap`
  (see "Deviations").
* **Modules.** For each operation: the table was checked against the
  schema and `stub` removed; the Plumbing POD was finished; the
  Porcelain item moved from Stubs to Methods; and the test gained
  `success`, `body parameters` and `scopes` checks, a no-network
  Validation check where a body value is required or an `any_of` is
  unmet, and a live 404 test where one can't change anything.
* **Engine.** No change.
* **Schema fixes to the tables** (besides removing `stub`):
  * `code-scanning/update-ai-scan-enablement` and
    `-for-org`: new `any_of => [ [ 'pr_scan' ], [ 'repository_scan' ] ]`
    from each body's `minProperties: 1`.
  * `projects/update-item-for-org` and `-for-user`: path parameters
    now in placeholder order.
  * No other entry needed a change. The other `any_of` sets
    (`code-scanning/update-alert`, `dependabot/update-alert`,
    `issues/update-issue-artifact`, `code-quality/update-setup`,
    `secret-scanning/update-alert` and both custom-pattern PATCHes)
    were already in the tables and match the schema.
* **Porcelain fixes.** The Actions and Agents variable PATCHes' stub
  signatures said `name => NAME`, which the table rejects; they now
  say `current_name => NAME [, new_name => NEW_NAME, ...]`.
* **Tests reshaped.** `code_quality.t` was rewritten (it checked only
  stubs); `teams.t`'s `success` subtest takes a list of statuses (both
  Teams PATCHes answer 200 or 201).
* A read-only checking agent compared everything with the plan. Its
  report is `scratch/implement-patch/check-report.md`. It found one
  real gap, a missing Validation check in `orgs.t` for
  `repository_names`, now added; the rest was lost padding, two
  rewraps, and a CodeSecurity POD line about the 304. Eleven fix
  agents fixed those. `podchecker` passes on every changed file.

## Decisions in the plan

1. A live PATCH test must never be able to change anything. It goes
   to a target that doesn't exist and expects `NotFound` (404).
2. Empty bodies follow the owner's ruling, "the endpoint should accept
   only what github claims to return". No PATCH uses `empty_object`.
3. "Change any of these" bodies: an `any_of` only where the schema has
   `anyOf` or `minProperties`; otherwise every value is optional and a
   call with none sends `{}`.
4. No engine change. No PATCH needed `raw`.
5. Free-form bodies stay stubs. None did.
6. App-only operations are implemented but get no live test.
7. "Either" scopes are read as "all".

## Calls made during the work

* **Value-dependent rules.** `checks/update`'s `anyOf` turns on the
  value of `status`, so it has no `any_of`, as `checks/create` has
  none. `secret-scanning/update-alert` (`resolution` when resolving)
  and the Dependabot and CodeScanning `update-alert`
  (`dismissed_reason` when dismissing) are the same kind. GitHub's
  422 catches them; the POD says so.
* **`null` example, `empty-object` schema** for the 200 of
  `code-quality/update-setup` and `code-scanning/update-default-setup`.
  The tables follow the schema.
* **No live test:** `teams/update-legacy`, `activity/mark-thread-as-read`,
  `users/set-primary-email-visibility-for-authenticated-user`, and the
  app-only `apps/update-webhook-config-for-app` and `apps/reset-token`.
* **`/user/...` live tests:**
  `repos/accept-invitation-for-authenticated-user` (invitation 0),
  `users/update-issue-field-for-authenticated-user` (field 0), and
  `codespaces/update-for-authenticated-user`, which sends to a made-up
  timestamped codespace name. The checking agent flagged that last one
  as outside the letter of decision 1; it is left for the owner.
* **Live tests that may get 403:** the two Orgs external-properties
  PATCHes (GitHub App only), AgentAutomations (public preview).

Deviations and interruptions:

* Small modules were grouped, as the plan allows: Apps, Agents and
  AgentAutomations; SecurityAdvisories, Issues and Billing;
  CodeSecurity, CodeQuality and Checks; Interactions and Copilot;
  Users, Codespaces and Activity; Teams, Git and Campaigns; Projects,
  HostedCompute and PrivateRegistries. That made 14 module agents.
* Agents stalled on Bash permission prompts: the
  `Interactions::PullRequestCreationCap` type agent, and the first
  Repos, Orgs and SecretScanning module agents. On the owner's "keep
  going", the orchestrator stopped them, wrote the type itself, and
  started a restart agent for each module, allowed only
  `grep -n WORD FILE` and `podchecker FILE`. The restarts found and
  finished half-done entries (four in Repos, one in SecretScanning).
* The checking agent split its work across five read-only sub-agents;
  one ran `grep -rln` outside the brief's shell rule (read-only).

## Not run

No test was run: no `perl` or `prove`. `podchecker` passes on every
changed file. Nothing is committed.

## Decisions for the owner

Each is an item in `2026-12-10-todo.md` (items 133 to 143).

* Run the tests and the live tests (133, 134).
* The Codespaces `/user/...` live test (135).
* The `null` 200 examples (136).
* Operations that need a live target (137).
* Value-dependent body rules (138).
* Type questions from the new types (139, 140).
* The Projects GET stubs still out of path order (141).
* Older PATCHes with no Validation check, and `repos/update`'s POD
  (142).
* The other PATCH questions (143).

## Where the notes are

All in `scratch/`, which git ignores:

* `scratch/questions.md`, under "PATCH implementation": every open
  question, with the call made.
* `scratch/patch-survey.md` and `scratch/patch-survey.jq`: the survey
  and the read-only jq filter that pulled the schema facts.
* `scratch/implement-patch/`: each type agent's notes (`Types/*.md`),
  each module agent's notes, the checking agent's report
  (`check-report.md`), the briefs (`type-brief.md`, `module-brief.md`,
  `check-brief.md`, `fix-brief.md`) and `STATUS.md`.
