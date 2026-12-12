# Ghojo v2 handoff: GET stubs that don't page (2026-12-11)

Where the Ghojo v2 work stands after carrying out
`docs/superpowers/plans/2026-12-11-implement-get-no-paging.md`. This
adds to `2026-12-10-patch-handoff.md`; read that one for everything
before.

## What was done

There were 131 GET stubs with `pages => false` in five modules. 127
are now implemented. Four Repos stats stubs are left, as the plan's
decision 2 says. The paging GET stubs were not touched.

| Module  | In scope | This pass | Stubs left |
| ------- | -------- | --------- | ---------- |
| Actions | 62       | 62        | 0          |
| Repos   | 63       | 59        | 4          |
| Pulls   | 2        | 2         | 0          |
| Users   | 3        | 3         | 0          |
| Issues  | 1        | 1         | 0          |
| Total   | 131      | 127       | 4          |

Pulls has no stubs at all now. Actions has 28 left, Users 17 and
Repos 29 besides the four stats stubs, all paging GETs.

Also:

* **New types.** 46 new classes under `lib-v2/Ghojo/Type/`, each with
  a test under `t-v2/types/`, from eight type agents (T1 to T8). They
  include the six cache limit classes, `Ruleset::Version` (with
  `state` optional), and `Repository::Branch::Short` for
  `repos/list-branches-for-head-commit` (decision 9). Nested pieces
  with no schema component of their own stay plain hashes
  (decision 7).
* **Finished stub types.** 28 classes that said "This is a stub" now
  have real POD, `_required` from the schema (the intersection where
  a class serves several schemas), a `_validate`, nested objects,
  DateTimes and a test. 16 were in the plan (decision 8): `Runner`,
  `Runner::Label`, `Organization::RunnerGroup`, `Variable`,
  `Workflow::Run::Job`, `Workflow::Run::PendingDeployment`,
  `Traffic`, `Ruleset`, `Branch`, `Hook`, `Hook::Delivery`,
  `Autolink`, `Release`, `Release::Asset`, `Pages` and
  `Pages::Build`. The check found 12 more that the survey thought
  weren't stubs; fix agents F1 to F3 finished them: `App`,
  `Workflow::Run::Artifact`, `Branch::Protection`,
  `CollaboratorPermission`, `Commit::CombinedStatus`,
  `Commit::Comment`, `CommunityProfile`, `Comparison`, `DeployKey`,
  `Deployment`, `Deployment::Status` and
  `Environment::BranchPolicy`.
* **Modules.** For each operation: the table was checked against the
  schema and `stub` removed; the Plumbing POD was finished; the
  Porcelain item moved from Stubs to Methods; and the test gained
  success, media-type and scopes checks and a live 404 test. No GET
  has a required query parameter, so none has a Validation check.
* **Table fixes** (besides removing `stub`): `repos/compare-commits`
  lists `basehead` before `page` and `per_page`;
  `repos/list-branches-for-head-commit` returns `Branch::Short`;
  `repos/get-pages-health-check` has `scopes => [ 'repo' ]` and no
  `private_scopes`, as the schema says (a check fix; the entry was
  wrong before this work).
* **Classroom.** The design lists GitHub Classroom as a non-goal
  (`specs/2026-12-02-ghojo-v2-design.md`), and to-do item 72 says
  so. The three files are still there for the owner to delete (146).
* A read-only checking agent compared everything with the plan. Its
  report is `scratch/implement-get/check-report.md`. Besides the 12
  types, the fix pass:
  * made 17 new type tests use `qr/\Q$class\E/` instead of the class
    name;
  * added the empty-hash case to `t-v2/types/repository/workflow/usage.t`;
  * made `t-v2/types/runner/jit_config.t` read a label as a
    `Runner::Label` object;
  * fixed the Pages health-check scopes above.
  A fixture check (`scratch/implement-get/fixture-check.md`) found
  the three App fixtures that the new required fields broke, in
  `restrictions.t`, `deployment.t` and `deployment/status.t`; they
  were fixed. It found no other broken fixture.

## Decisions in the plan

1. Live tests read only missing targets (`ghojo-no-such-*`,
   `briandfoy/ghojo-no-such-repo`) and expect `NotFound`; a
   `boolean` check whose 404 means false expects false.
2. The four stats operations stay stubs: two answer tuples, two a
   202 with an untyped body. `get-participation-stats` is
   implemented.
3. `repos/get-release-asset` is JSON only.
4. No 301 changes (item 108 stays open).
5. A 404 that means "not enabled" stays a `NotFound`.
6. The closing-down workflow usage GETs are implemented.
7. Type names are the ones the tables use; nested pieces with no
   schema component stay plain hashes.
8. Stub-status types these GETs return are finished.
9. `repos/list-branches-for-head-commit` returns a new
   `Repository::Branch::Short`.
10. A bare array of objects needs no `list` key.
11. No engine change.

## Calls made during the work

* **Behaviour changes.** Nested values that were hashes are now
  objects: `Repository::Branch->commit` and `->protection`,
  `Hook->config`, `Runner->labels`, Release `assets`, and Deployment
  `performed_via_github_app`, among others. The finished classes'
  timestamps are DateTimes. Only `jit_config.t` read one as a hash.
* **`App` timestamps stay strings**, since `App::FromManifest`
  inherits them and its test compares strings.
* **`CustomImage::Version` `created_on`** is a DateTime though the
  schema says plain string.
* **`repos/create-deployment`'s 202** (a POST from before) failed as
  a `Mismatch` once `Repository::Deployment` had required fields,
  since that 202 has only `message`. The owner chose per-status
  `returns`: an endpoint's `returns` may be a hash keyed by status
  (engine, its POD, the design and a `returns by status` test in
  `engine.t`), and the 202 is the new
  `Repository::Deployment::MergedBranch`. Item 147, done.
* **Query rules the table can't hold** are in the POD only:
  `users/get-context-for-user` and
  `actions/get-concurrency-group-for-repository`.
* **Multi-segment path values** (`ref`, `tag`, `basehead`) are escaped
  as `%2F`; the live tests avoid `/`.
* **No live test** for the two `/user` issue-field and issue-type
  lists.
* **`_validate`** names only the first missing field, as the older
  types do.

## Not run

No test was run: no `perl` or `prove`. `podchecker` passes on every
changed file. Nothing is committed.

The PATCH work is already committed (83de493, d2571cb). The tree also
holds work that isn't the GET work: the mock GitHub plan and spec
(`plans/2026-12-11-mock-github.md`,
`specs/2026-12-11-mock-github-design.md`), `t-v2/bin/mock-github`,
`t-v2/lib/Local/Mock/` and `t-v2/mock/`, and `.claude/settings.json`.
None of those shares a file with the GET work. Commit them apart.

## Decisions for the owner

Each is an item in `2026-12-10-todo.md` (items 144 to 165). Item 120
is checked off: that work went in with 8ac9421. Item 121 stays open.

* Run the tests and the live tests (144, 145).
* Delete the Classroom files (146).
* The four stats stubs (148).
* 404 as "not enabled", and false for a missing repository (149,
  150).
* `/` in path values (151).
* Query parameters that go together or exclude each other (152).
* `App` timestamps, `created_on`, `state_details` (153 to 155).
* Plain hashes that could be types, and `Branch` for list-branches
  (156, 157).
* Array or one object (158).
* The behaviour changes (159).
* Older tests with the class name, `_validate`'s one warning, the
  ruleset history order (160 to 162).
* Operations that need a live target (163).
* Items 119 and 139, partly settled (164).
* The other GET questions (165).

## Where the notes are

All in `scratch/`, which git ignores:

* `scratch/questions.md`, under "GET (no paging) implementation":
  every open question, with the call made.
* `scratch/get-survey.md`: the survey the plan was built from.
* `scratch/implement-get/`: each type agent's notes (`Types/T1.md` to
  `T8.md`, `F1.md` to `F3.md`), the test fixes (`Types/fixes.md`),
  each module agent's notes (`Actions.md`, `Repos.md`, `Pulls.md`,
  `Users.md`, `Issues.md`), the check report, the fixture check, the
  briefs and `STATUS.md`. The other notes there are from the earlier
  GET-only pass.
