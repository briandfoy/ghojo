# Ghojo v2: bmt First

Status: provisional, not yet approved (2026-12-08)

**Goal:** Get `~/Dev/bmt/script/bmt` running on Ghojo v2 as early as
possible by building only what it uses first. This plan cuts across the
Foundation, Generator, and Engine plans: it does the slice of each that
bmt needs, and the rest of each plan follows later.

**Spec:** `docs/superpowers/specs/2026-12-02-ghojo-v2-design.md`

**Foundation plan:** `docs/superpowers/plans/2026-12-02-ghojo-v2-foundation.md`

## What bmt uses

bmt loads Ghojo through `_ghojo`, which calls `Ghojo->new` with
`token` (from `BMT_GITHUB_TOKEN`) or `token_file` (from
`BMT_GITHUB_TOKEN_FILE`, or `~/.github/bmt.token` by default).

| bmt command                                  | v1 call                     | v2 operationId                                |
| -------------------------------------------- | --------------------------- | --------------------------------------------- |
| `show_github_labels`, `update_github_labels` | `labels`                    | `issues/list-labels-for-repo`                 |
| `update_github_labels`                       | `create_label`              | `issues/create-label`                         |
| `update_github_labels`                       | `update_label`              | `issues/update-label`                         |
| `update_github_labels`                       | `delete_label`              | `issues/delete-label`                         |
| `workflows`, `summary`                       | `list_workflow_runs`        | `actions/list-workflow-runs-for-repo`         |
| `latest_commit`                              | `get_latest_commit`         | `repos/list-commits`                          |
| `update_release_token`                       | `create_environment`        | `repos/create-or-update-environment`          |
| `update_release_token`                       | `create_environment_secret` | `actions/get-environment-public-key`          |
| `update_release_token`                       | `create_environment_secret` | `actions/create-or-update-environment-secret` |
| `create_gh`, `create_repos`, `start`         | `create_repo`               | `repos/create-for-authenticated-user`         |
| every command                                | `Ghojo->new`                | `rate-limit/get`                              |

Fields bmt reads:

* Labels: `name`, `color`, `description`
* Workflow runs: `head_commit` (`id`, `message`), `name`, `status`,
  `conclusion`
* Commits: `sha`

Result API bmt uses: `is_success`, `is_error`, `short_summary`,
`long_summary`, `values->to_array`, `Ghojo::Result->success`, and
`isa 'Ghojo::Label'`.

`update_all` runs `update_github_labels` and `update_release_token`,
so labels and environment secrets are the most used.

## Tasks

### Task 1: Finish the foundation

- [ ] Foundation Task 4: `Ghojo::Type::Base`, `Ghojo::Type::Owner`,
  and the bare `Ghojo` object.
- [ ] Foundation Task 5: the lazy collection, including `->first(N)`
  and `->all`.

### Task 2: Generator for bmt's operations only

- [ ] Pin a dated `rest-api-description` spec file.
- [ ] Generate endpoint tables and POD only for the operations in the
  table above. The rest of the spec comes later.
- [ ] Check that `actions/list-workflow-runs-for-repo` records
  `workflow_runs` as the key that holds its list.

### Task 3: Engine and credentials

- [ ] The request engine: validate arguments against the table, build
  the request, send it, update the rate-limit tracker, and return a
  result or a collection.
- [ ] Credentials from `token` and from `token_file`. The design spec
  mentions only `token`; bmt's default uses `token_file`.
- [ ] `new` calls `GET /rate_limit`; a rejected token or an
  unreachable GitHub makes the object a `Failure`.

### Task 4: Operations, in the order bmt needs them

- [ ] Labels: list, create, update, delete.
- [ ] Workflow runs: a paged list wrapped in an object.
- [ ] Latest commit: `repos/list-commits` with `->first(1)`.
- [ ] Environment and environment secret. This needs the secret
  encrypted with the repo's public key (see Decisions).
- [ ] Create a repository for the authenticated user.

Each operation gets tests in `t-v2/` that use recorded responses, so
the tests never contact GitHub.

### Task 5: Port bmt

- [ ] Point `use lib` at v2.
- [ ] Change `_ghojo` and each call site to the v2 method names.
- [ ] Change result handling: truth or `is_failure` for `is_error`,
  `->errors` for `short_summary` and `long_summary`, `->all` for
  `values->to_array`, `Ghojo::Type::Repository::Label` for
  `Ghojo::Label`, and a v2 way to make a plain success for
  `Ghojo::Result->success`.
- [ ] Run each bmt command above against a test repository.

### Task 6: Later: label-sync porcelain

bmt's `update_github_labels` is the spec's own example of porcelain
("make this repo's labels match this list"). Move it into Ghojo as the
first porcelain once the operations work.

## Decisions for the owner

* Does v2 keep bmt's v1 method names (`labels`, `create_label`, ...)
  as porcelain, or does bmt switch to the operationId names
  (`issues_list_labels_for_repo`, ...)?
* v1 encrypts environment secrets with `Sodium::FFI`. That breaks the
  "Mojolicious, `Hash::AsObject`, and core modules only" constraint.
  Allow it, make it optional, or find another way?
