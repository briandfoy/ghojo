# license-meta: questions and notes

Session: licenses and meta types and plumbing (2026-12-09, unattended).
Nothing is committed. No tests were run.

## 1. Open questions, and the call I made meanwhile

* **`meta/root` (`GET /`)** answers with a JSON object of about 30
  URL templates (schema `root`). No type exists for it. Should it get
  its own type (`Ghojo::Type::Root`? `Ghojo::Type::Meta::Root`?), or
  is it not worth having, since navigation URLs may go away?
  *Meanwhile:* a stub.
* **`meta/get-all-versions` (`GET /versions`)** answers with a JSON
  list of date strings, not objects. What should `returns` be? Maybe
  `Ghojo::Type::Value::Raw`, or a list of a date value type?
  *Meanwhile:* a stub.
* **`meta/get-zen` and `meta/get-octocat`** answer with plain text
  (`text/plain` and `application/octocat-stream`). I set
  `returns => 'Ghojo::Type::Value::Raw'` as told. Raw is still a stub
  owned by another session, and the engine only accepts a JSON object,
  so both fail with `Mismatch` today. Their live tests sit in a TODO
  block.
* **`licenses/get-for-repo` live test** uses `briandfoy/ghojo`, since
  I don't know whether the test repo `BurnItToTheGround/test_repo` has
  a license file. Change it to the test repo if it has one.
* **`License`'s nested `license` field.** `Ghojo::Type::Base` only
  turns user, repository, and timestamp fields into objects, so
  `License` overrides `_validate` to make its `license` field a
  `Ghojo::Type::License` (the same way `Value::Color` adjusts its
  fields in `_validate`). A `_license_fields` hook, or a general
  "field => class" map in Base, would be cleaner (see section 3).
* **Scopes for `licenses/get-for-repo`.** A private repository needs
  `repo` (or a fine-grained token with contents read). I put `[]`,
  as for the other public reads.
* **Media types for `licenses/get-for-repo`.** The schema lists only
  `application/json`; the description also mentions
  `application/vnd.github.raw+json` and `application/vnd.github.html+json`.
  I listed only `application/json`.
* **`meta/get` doc anchor** is `#get-apiname-meta-information`, as the
  schema has it. It looks odd but it is GitHub's anchor.

## 2. Skipped, and why

* `meta/root`, `meta/get-all-versions`: stubs (see above).
* `meta/deleted` in the schema is a webhook (`x-webhooks`), not an
  operation, so it isn't in the table.
* No tests run, as instructed. No `perl -c`.
* Nothing in `Ghojo::Type::Value::Raw` (another session owns it).

## 3. Changes wanted in shared files

* `lib-v2/Ghojo/Plumbing.pm`: done here when asked. `Licenses` and
  `Meta` are in `@Sections` and SEE ALSO, so `Ghojo` installs their
  methods. Merge note: other sessions will add their own sections to
  the same list.
* `lib-v2/Ghojo/Engine.pm`:
  * send query parameters (`featured`, `per_page`, `page`, `ref`,
    `s`); today they are "Unknown argument" validation errors;
  * handle a JSON list (`licenses/get-all-commonly-used`,
    `meta/get-all-versions`);
  * handle a non-JSON body for a `Value::Raw` return (`meta/get-zen`,
    `meta/get-octocat`), and send an `Accept` that allows it.
* `lib-v2/Ghojo/Type/Base.pm`: a general way to make a field another
  type (for `License->license`), instead of `_validate` in the type.

## 4. POD for Ghojo.pm and Ghojo::Plumbing

### Ghojo.pm methods

```
=item * licenses_get( license => KEY )

=item * licenses_get_p( license => KEY )

Get the license with key KEY, such as C<mit>, as a
L<Ghojo::Type::License>. See L<Ghojo::Plumbing::Licenses>.

=item * licenses_get_all_commonly_used()

=item * licenses_get_all_commonly_used_p()

Get the commonly used licenses, as L<Ghojo::Type::License> objects.
See L<Ghojo::Plumbing::Licenses>.

=item * licenses_get_for_repo( owner => OWNER, repo => REPO )

=item * licenses_get_for_repo_p( owner => OWNER, repo => REPO )

Get the license file of OWNER/REPO, as a L<Ghojo::Type::License>. See
L<Ghojo::Plumbing::Licenses>.

=item * meta_get()

=item * meta_get_p()

Get GitHub's meta information, as a L<Ghojo::Type::Meta>. See
L<Ghojo::Plumbing::Meta>.

=item * meta_get_octocat()

=item * meta_get_octocat_p()

Get the octocat as ASCII art, as a L<Ghojo::Type::Value::Raw>. See
L<Ghojo::Plumbing::Meta>.

=item * meta_get_zen()

=item * meta_get_zen_p()

Get a random sentence from the Zen of GitHub, as a
L<Ghojo::Type::Value::Raw>. See L<Ghojo::Plumbing::Meta>.
```

Stubs (list with the other stubs): `meta_get_all_versions`,
`meta_root`.

### Ghojo::Plumbing

In `@Sections`, add `Licenses` and `Meta` (sorted). In SEE ALSO:

```
=item * L<Ghojo::Plumbing::Licenses>

=item * L<Ghojo::Plumbing::Meta>
```

## 5. Files created or changed

* `lib-v2/Ghojo/Plumbing.pm` (`Licenses` and `Meta` sections)
* `lib-v2/Ghojo.pm` (loads `Ghojo::Porcelain::<Section>` for each
  section; one DESCRIPTION paragraph)
* `lib-v2/Ghojo/Porcelain/Licenses.pm`, `Meta.pm`, `RateLimit.pm`,
  `Users.pm` (new, empty). Merge note: every section the other
  sessions add to `@Sections` needs its own Porcelain module, or
  `use Ghojo` dies.
* `lib-v2/Ghojo/Type/License.pm` (filled out)
* `lib-v2/Ghojo/Type/Meta.pm` (filled out)
* `lib-v2/Ghojo/Plumbing/Licenses.pm` (new)
* `lib-v2/Ghojo/Plumbing/Meta.pm` (new)
* `t-v2/types/license.t` (new)
* `t-v2/types/meta.t` (new)
* `t-v2/plumbing/licenses.t` (new)
* `t-v2/plumbing/meta.t` (new)
* `docs/superpowers/questions/license-meta.md` (this file)
