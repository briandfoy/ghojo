# Ghojo v2 handoff (2026-12-10)

Where the Ghojo v2 work stands after carrying out
`docs/superpowers/plans/2026-12-09-fill-stub-entries.md`. This adds to
`2026-12-09-ghojo-v2-handoff.md`; read that one for everything before.

## What was done

Every stub in the nine `Ghojo::Plumbing::*` sections that had stubs is
filled in from `schema/2026-03-10.json` and is still a stub
(`stub => true`), so calling one still returns `Ghojo::Error::NoMethod`
without sending anything. No engine change was made.

| Section    | Stubs filled |
| ---------- | ------------ |
| Actions    | 189          |
| Codespaces | 27           |
| Dependabot | 14           |
| Issues     | 27           |
| Meta       | 2            |
| Orgs       | 78           |
| Pulls      | 5            |
| Repos      | 173          |
| Users      | 26           |
| Total      | 541          |

For each stub:

* The `%Endpoints` entry has every key a full entry has (parameters,
  success, pages, list_key, media_types, returns, scopes), with `stub`
  right after `path`.
* The Plumbing POD item says what it takes and returns, and ends with
  "Not implemented yet." and the docs link.
* The Porcelain item under `=head2 Stubs` has an argument signature.

Also:

* The `stub` item under DESCRIPTION in every Plumbing module that has
  one now says a stub has every key a full entry has. RateLimit has no
  such item.
* The `stubs` subtest in the nine `t-v2/plumbing/*.t` files now checks
  that each stub has every key plus `stub`, and that its path
  placeholders are its required path parameters, in order.
* A read-only checking agent compared everything against the plan.
  It found seven stubs whose path parameters were out of path order
  (three in Actions, four in Repos deployment protection rules); these
  are fixed, along with their Porcelain signatures. It found no change
  to any implemented entry.
* Stub POD in Orgs, Dependabot, Pulls and Users was rewritten after the
  check to name arguments, say "the token user", and wrap near 72
  columns.
* `podchecker` passes on every Plumbing and Porcelain module and the
  nine changed tests.

## Not run

No test was run: no `perl`, `prove`, or `perl -c`. The new `stubs`
subtest checks have only been read, not run. Expect the owner to
report results.

## Where the notes are

All in `scratch/`, which git ignores, so none of it is committed:

* `scratch/questions.md`: the merged open questions (95, by module),
  19 cross-module questions, and the missing-types table (109 class
  names), with the call made for each.
* `scratch/stub-fill/<Section>.md`: each module agent's own notes.
  Each ends with a "POD fix" section where one was made (Orgs,
  Dependabot, Pulls, Users); `questions.md` has them under "POD fix
  notes".
* `scratch/stub-fill/Checking.md`: the checking agent's findings.
* `scratch/stub-fill/Finishing.md`: the finishing agents' notes.

## Decisions for the owner

The biggest ones, from `scratch/questions.md`:

* **Missing types.** 109 `returns` classes have no module yet. The
  agents named them two ways: Actions, Orgs and Repos put them under
  the section (`Ghojo::Type::Orgs::WebhookConfig`); the others put
  them under the thing they belong to (`Ghojo::Type::Codespace::Machine`).
  Pick one.
* **Naming clashes.** The unnamed attestation list item has three class
  names (`Ghojo::Type::Attestation`, `Orgs::Attestation`,
  `Repos::Attestation`); the bulk attestation response has two.
  `Orgs::RuleSuite` covers both `rule-suite` and `rule-suites`. Repos
  reused the `Orgs::` names for shared schemas (webhook config, rule
  suites, ruleset versions).
* **Lists of plain strings** are handled three ways: `Value::String`
  (Repos), `Value::Date` (Meta), `returns => undef` (Actions). Neither
  Value class exists.
* **Scopes.** Where the schema says `repo` is needed only for private
  repositories, Actions lists `repo` and Repos lists none. Where a
  description names no scope, stubs have `[]`, but several implemented
  Issues entries list `repo` with the same wording. Dependabot has one
  entry with two scopes, meaning either is enough.
* **Paging.** Cursor paging (`before`/`after`) in Dependabot alerts and
  Actions concurrency groups is marked `pages => true`; the paging code
  may not handle it. Paging inside one object is `true` in Issues and
  `false` in Repos.
* **Same name in path and body.** Three Actions update-variable stubs
  have `name` as a path parameter and as an optional body field (the
  new name); the body one can't be sent as things stand.
* **Bodies with alternatives** (oneOf/anyOf, "give one of these") are
  listed with every field optional, and the POD says which are needed.
* **302 downloads** (artifact, log, tarball, zipball) have
  `success => [ 302 ]`, no media types, no return type.
* **204 media types.** New stubs with no body have `media_types => []`
  as the plan says; implemented 204 entries in Issues list
  `application/json`.

## Loose ends

* The plan's sample grep for finding an operation uses backslash-escaped
  quotes, which made the permission check prompt. Agents were told to
  use plain patterns such as
  `grep -n actions/list-repo-variables schema/2026-03-10.json`. The
  plan's samples now use plain patterns too.
* The implemented POD items in Users now say "the token user" and
  wrap near 72 columns; the implemented Orgs items are rewrapped the
  same way.
* `scratch/questions.md` now also holds the "POD fix" notes.
* The decisions above, as a checklist: `2026-12-10-todo.md`.
* Four stubs take no arguments at all, so their Porcelain items have no
  signature, like `meta_get`.
* `meta.t`'s `implemented` subtest had no placeholder check to copy; the
  `stubs` subtest got one anyway, comparing two empty lists.
