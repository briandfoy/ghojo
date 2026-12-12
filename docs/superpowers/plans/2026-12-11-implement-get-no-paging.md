# Implement the non-paging GET stubs in five modules

Date: 2026-12-11. Follows the POST, DELETE and PUT plans in this
folder, and works the same way: type agents first, then one agent per
module, then a read-only check, fixes, notes and a handoff. Nothing is
committed and no tests are run by the agents.

The survey is `scratch/get-survey.md`. Status is in
`scratch/implement-get/STATUS.md`. Briefs are
`scratch/implement-get/type-brief.md` and
`scratch/implement-get/module-brief.md`.

## Scope

Every stub with `method => 'GET'` and `pages => false` in:

| Module  | Stubs |
| ------- | ----- |
| Actions | 62    |
| Repos   | 63    |
| Pulls   | 2     |
| Users   | 3     |
| Issues  | 1     |
| Total   | 131   |

Also: Classroom is removed from Ghojo (a non-goal in the design).

## Decisions made in this plan

These are the calls made for the survey's questions. Each one that
leaves something open is a to-do item in the handoff.

1. **Live tests read only missing targets.** Each GET gets a live test
   against `briandfoy/ghojo-no-such-repo`, `ghojo-no-such-org`,
   `ghojo-no-such-user` or `ghojo-no-such-enterprise`, expecting
   `Ghojo::Error::NotFound` (404). A `'boolean'` check whose 404 means
   false expects false instead. `/user/...` paths with no placeholder
   for a missing target, app-only (JWT) operations, and paths where a
   404 isn't certain get no live test; they are listed in the notes.
2. **Four stats operations stay stubs.** `repos/get-code-frequency-stats`
   and `repos/get-punch-card-stats` answer arrays of integer arrays,
   which the engine can't turn into objects. `repos/get-commit-activity-stats`
   and `repos/get-contributors-stats` answer a 202 with an untyped JSON
   body while GitHub computes them. `repos/get-participation-stats` is
   implemented.
3. **`repos/get-release-asset` is JSON only.** Ghojo asks for JSON, so
   GitHub doesn't send the 302 download.
4. **No 301 changes.** Entries keep the 301 handling they have now
   (to-do item 108 stays open).
5. **404 that means "not enabled"** (`repos/check-automated-security-fixes`,
   `repos/check-immutable-releases`) stays a `NotFound` error, as the
   tables have it now. Noted for the owner.
6. **Closing-down operations** (`actions/get-workflow-run-usage`,
   `actions/get-workflow-usage`) are implemented as the schema
   describes them.
7. **Type names are the ones the tables already use.** That includes
   the six cache limit classes and one `Ruleset::Version` with `state`
   optional. Nested pieces with no schema component of their own
   (`group_members`, a CODEOWNERS error, hovercard contexts) stay plain
   hashes.
8. **Stub-status types these GETs return are finished**: each gets
   `_required` (from its schema) and a test.
9. **`repos/list-branches-for-head-commit`** returns a new
   `Repository::Branch::Short` (`name`, `commit` as a plain hash of
   `sha` and `url`, `protected`), because `Repository::Branch` types
   `commit` as a full commit.
10. **A bare array of objects needs no `list` key.** The engine already
    builds one object for each.
11. **No engine change.**

## Phase 1: types (8 agents)

All class names are under `Ghojo::Type::`. "Finish" means the class
exists but is still marked as a stub.

* **T1:** `Enterprise::`, `Organization::` and
  `Repository::ActionsCacheRetentionLimit`; the same three
  `ActionsCacheStorageLimit`; `Repository::ActionsCacheUsage`;
  `Actions::CacheUsageOrgEnterprise`.
* **T2:** `Actions::SelectedActions`, `Actions::ArtifactAndLogRetention`,
  `Actions::ForkPrContributorApproval`,
  `Actions::DefaultWorkflowPermissions`,
  `Actions::ForkPrWorkflowsPrivateRepos`,
  `Organization::ActionsPermissions`, `Repository::ActionsPermissions`,
  `Organization::SelfHostedRunnersSettings`,
  `Repository::WorkflowAccess`, `Repository::OidcCustomSub`.
* **T3:** `Organization::HostedRunner::CustomImage`,
  `Organization::HostedRunner::CustomImage::Version`,
  `Organization::HostedRunner::CuratedImage`,
  `Organization::HostedRunner::Limits`,
  `Organization::HostedRunner::MachineSpec`,
  `Runner::VersionDeprecation`, `Runner::Application`; finish
  `Runner`, `Runner::Label`, `Organization::RunnerGroup`.
* **T4:** `Repository::ConcurrencyGroup`,
  `Repository::Workflow::Run::EnvironmentApproval`,
  `Repository::Workflow::Run::Usage`, `Repository::Workflow::Usage`;
  finish `Variable`, `Repository::Workflow::Run::Job`,
  `Repository::Workflow::Run::PendingDeployment`.
* **T5:** `Repository::ParticipationStats`,
  `Repository::Traffic::Path`, `Repository::Traffic::Referrer`; finish
  `Repository::Traffic`.
* **T6:** `Repository::AutomatedSecurityFixes`,
  `Repository::ImmutableReleases`,
  `Repository::PrivateVulnerabilityReporting`,
  `Repository::CodeownersErrors`, `Repository::HashAlgorithm`,
  `Repository::PlanningStatus`,
  `Repository::PullRequest::ReviewRequest`, `User::Hovercard`.
* **T7:** `Repository::Branch::Protection::Restrictions`,
  `Repository::RuleSuite`, `Ruleset::Version`,
  `Repository::Branch::Short`; finish `Ruleset`, `Repository::Branch`,
  `Hook`, `Hook::Delivery`, `Repository::Autolink`.
* **T8:** `Repository::Pages::Deployment::Status`,
  `Repository::Pages::HealthCheck`; finish `Repository::Release`,
  `Repository::Release::Asset`, `Repository::Pages`,
  `Repository::Pages::Build`.

## Phase 2: modules (3 agents)

1. Actions (62)
2. Repos (63, of which 4 stay stubs)
3. Pulls (2), Users (3) and Issues (1)

## Phase 3: check, fixes, handoff

A read-only checking agent writes `scratch/implement-get/check-report.md`;
fix agents act on it; notes go to `scratch/questions.md` under "GET
(no paging) implementation"; to-do items follow the last one; the
handoff is `docs/superpowers/2026-12-11-get-handoff.md`.
