# Ghojo v2 handoff: POST stubs (2026-12-10)

Where the Ghojo v2 work stands after carrying out
`docs/superpowers/plans/2026-12-10-implement-post-no-paging.md`. This
adds to `2026-12-10-ghojo-v2-handoff.md`; read that one for everything
before.

## What was done

199 POST entries that don't page are in scope. 197 are implemented:
25 from before and 172 in this pass. Two stay stubs. The two POST
entries that page (`orgs/list-attestations-bulk`,
`users/list-attestations-bulk`) are out of scope and still stubs.

| Module             | In scope | Before | This pass | Stubs left |
| ------------------ | -------- | ------ | --------- | ---------- |
| Actions            | 24       | 0      | 24        | 0          |
| AgentAutomations   | 3        | 0      | 3         | 0          |
| AgentTasks         | 1        | 0      | 1         | 0          |
| Agents             | 2        | 0      | 2         | 0          |
| Apps               | 5        | 0      | 5         | 0          |
| Billing            | 1        | 0      | 1         | 0          |
| Campaigns          | 1        | 0      | 1         | 0          |
| Checks             | 4        | 0      | 4         | 0          |
| CodeScanning       | 4        | 0      | 4         | 0          |
| CodeSecurity       | 4        | 0      | 4         | 0          |
| Codespaces         | 9        | 0      | 9         | 0          |
| Copilot            | 3        | 0      | 3         | 0          |
| CopilotSpaces      | 6        | 0      | 6         | 0          |
| Credentials        | 1        | 0      | 1         | 0          |
| DependencyGraph    | 1        | 0      | 1         | 0          |
| Gists              | 3        | 3      | 0         | 0          |
| Git                | 5        | 0      | 5         | 0          |
| HostedCompute      | 1        | 0      | 1         | 0          |
| Issues             | 13       | 6      | 7         | 0          |
| Markdown           | 2        | 0      | 1         | 1          |
| Migrations         | 2        | 0      | 2         | 0          |
| Oidc               | 2        | 0      | 2         | 0          |
| Orgs               | 17       | 2      | 15        | 0          |
| Packages           | 6        | 0      | 6         | 0          |
| PrivateRegistries  | 1        | 0      | 1         | 0          |
| Projects           | 8        | 0      | 8         | 0          |
| PullRequestStacks  | 3        | 0      | 3         | 0          |
| Pulls              | 8        | 7      | 1         | 0          |
| Reactions          | 5        | 0      | 5         | 0          |
| Repos              | 37       | 2      | 34        | 1          |
| SecretScanning     | 3        | 0      | 3         | 0          |
| SecurityAdvisories | 5        | 0      | 5         | 0          |
| Teams              | 1        | 0      | 1         | 0          |
| Users              | 8        | 5      | 3         | 0          |
| Total              | 199      | 25     | 172       | 2          |

The two stubs left:

* `markdown/render-raw` sends a `text/plain` body.
* `repos/upload-release-asset` sends raw bytes. It now has
  `base_url => 'https://uploads.github.com'`.

The engine sends only JSON bodies, so both wait.

Also:

* **Engine** (`lib-v2/Ghojo/Engine.pm`, `t-v2/engine.t`). A 204 is a
  success with no objects, even when the entry has a `returns`. A
  response with no JSON media type becomes one `returns` object. An
  entry's own `base_url` is used instead of the engine's. New
  subtests: `no content alternative`, `no content with a body`,
  `not json`, `boolean body`, `endpoint base url`,
  `media types list` and `empty json`.
* **Types.** 48 new classes under `lib-v2/Ghojo/Type/`, each with a
  test under `t-v2/types/`.
* **Modules.** For each operation: the table was checked against the
  schema and `stub` removed; the Plumbing POD was finished; the
  Porcelain item moved from Stubs to Methods; and the test gained
  `success`, `body parameters` and `scopes` checks, a no-network
  Validation check, and a live 404 test.
* A read-only checking agent compared everything with the plan. Its
  report is `scratch/implement-post/check-report.md`. A fix pass dealt
  with what it found: 13 `empty_object` changes, one Projects
  parameter order, lost padding in six tables, and two POD sentences.

## Decisions in the plan

1. No live test may change anything on GitHub. A live test sends a
   POST to a target that doesn't exist and expects 404. Only
   `markdown/render` gets a real success test. A POST with no
   placeholder in its path gets no live test.
2. A 204 is a success with no objects. Its body must be empty.
3. A response that isn't JSON is one object, made from the body.
4. An entry can have its own `base_url`.
5. `markdown/render-raw` and `repos/upload-release-asset` stay stubs.
6. App-only operations are implemented but get no live test.

## Calls made during the work

By the orchestrator:

* **Required fields in types.** A class whose schema has required
  fields has `_required` and a `_validate`. `_validate` checks each
  field with `exists`, carps naming the class and the field, and
  returns false, so `new` returns nothing. A class with no required
  fields has no `_validate`.
* **`media_types`.** The engine accepts the per-status hash form and
  the old array form.
* **`Value::HTML`** takes `{ content => BODY }` for a body that isn't
  JSON, as the other `Value::*` body types do. The plan said a plain
  string.

By the owner, on empty bodies: "the endpoint should accept only what
github claims to return".

* `returns => undef` accepts only an empty body.
* `returns => 'empty_object'` accepts only `{}`. It is set only where
  the schema documents an empty object for that status.
* A 204 must have an empty body, or it is a `Mismatch`.
* A fix pass changed 13 entries to `empty_object`: nine in Actions,
  two in Checks, one in Apps and one in SecurityAdvisories. 22 entries
  use it now. The PUT `create-or-update-*-secret` entries were not
  audited.

Deviations and interruptions:

* Phase 2 started before the last three types were done. The plan
  says to wait for all of Phase 1.
* Three agents were stopped by the usage limit and resumed.

## Not run

No test was run: no `perl` or `prove`. `podchecker` passes on every
changed file. Nothing is committed.

## Decisions for the owner

Each is an item in `2026-12-10-todo.md` (items 78 to 103).

* **Projects path order.** 16 Projects GET, PATCH and DELETE stubs
  list their path parameters out of placeholder order. They were wrong
  when committed. The `stubs` order check in `projects.t` will fail.
* **`orgs/list-issue-types`.** Its `scopes` changed from `[]` to
  `[ 'read:org' ]` with no note, possibly by another session.
* **Repos 204 entries.** Their `media_types` were converted to the
  hash form by something outside this work.
* **`orgs/delete` and `orgs/convert-member-to-outside-collaborator`**
  answer a JSON 202 but have `returns => undef`.
* **Campaigns.** The schema contradicts itself about
  `secret_scanning_alerts`. The table follows the `oneOf`.
* **Copilot enterprise policy.**
  `copilot/add-organizations-to-enterprise-coding-agent-policy` has no
  `any_of`, so a call can send `{}`.
* **"Either" scopes.** Copilot, SecurityAdvisories, CodeScanning and
  Orgs entries, and `repos/delete-deployment`, list scopes GitHub
  means as alternatives, but the table reads them as "all".
* **Live 404 tests** may get 403 or 422 instead.
* **Engine questions:** booleans in Mojo::JSON are unverified; a 409
  becomes `Unclassified`; `credentials/revoke` needs a call without
  the token; every `empty_object` entry's schema example is `null`;
  Orgs `return_records => false` may drop the list.
* **Needs a live target:** `codespaces/create-for-authenticated-user`,
  `migrations/start-for-authenticated-user`, `credentials/revoke`, the
  three Users POSTs, the four org fine-grained token operations, and
  the JWT and basic-auth Apps operations.

## Loose ends

* `scratch/implement-post/orgs-returns-block.txt` is a stray file.
  Delete it.

## Where the notes are

All in `scratch/`, which git ignores:

* `scratch/questions.md`, under "POST implementation": every open
  question, with the call made, by Engine, Types and module.
* `scratch/implement-post/`: the engine agent's notes (`Engine.md`),
  each type agent's notes (`Types/*.md`), each module agent's notes
  (`<Module>.md`), the checking agent's report (`check-report.md`),
  the empty-body audit (`empty-object-audit.md`), the briefs
  (`module-brief.md`, `type-brief.md`) and `STATUS.md`.
