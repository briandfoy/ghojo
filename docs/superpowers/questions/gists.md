# Gists session: questions and notes

Session: gists (worktree `gists-47ea51`, branch `claude/gists-47ea51`).
Nothing is committed, and no test was run.

## 1. Open questions, and the call I made meanwhile

1. **The gist's own `user` field.** GitHub's schema says `gist-simple`'s
   top-level `user` is a nullable *string*, but the `user` inside
   `fork_of` is a user object. Every example sends `"user": null`.
   Call: `Ghojo::Type::Gist::new` makes `user` a `Ghojo::Type::User`
   only when it's a hash; a string stays a string. `user` is not in
   `_user_fields`, since `Ghojo::Type::User->new` on a string would die.
2. **`forks` items.** The schema says `items: {}`. Real responses send
   `{ id, url, user, created_at, updated_at }`. Call: `forks` stays a
   list of plain hashes. They could become `Ghojo::Type::Gist` objects
   (every key fits), if you want that.
3. **Gist files.** The file object is defined inline (filename, type,
   language, raw_url, size, truncated, content, encoding). Call: no
   `Ghojo::Type::Gist::File`; `files` stays a hash of hashes. Easy to add
   later, like `Repository::Commit::File`.
4. **`history` items** have no named schema (`items: {}`), but the
   examples are `gist-commit` records. Call: `Gist::new` makes each one a
   `Ghojo::Type::Gist::Commit`, and `fork_of` a `Ghojo::Type::Gist`. I
   overrode `new` the way `Ghojo::Type::RateLimit` does.
5. **`gists/check-is-starred`.** 204 means starred; 404 means not
   starred (or no such gist). Call: `returns => 'boolean'`,
   `success => [ 204, 304 ]`. The engine will need to answer true on 204
   and false on 404 for a `boolean` operation. With today's engine a 404
   is a `NotFound` failure.
6. **Scopes.** The schema has no scope data. Call: `[ 'gist' ]` for every
   operation that changes something (create, update, delete, fork, star,
   unstar, and the comment writes), `[]` for reads. GitHub documents the
   `gist` scope as write access to gists; I'm less sure about the comment
   writes needing it.
7. **304 in `success`.** I followed the users table: 2xx plus 304 when
   the schema lists 304. That puts 304 on `gists/create`, `create-comment`,
   `fork`, `star`, `unstar`, and the deletes, because the schema lists it
   there. Looks odd for writes but matches the schema.
8. **`public` on `gists/create`** is `oneOf` boolean or the strings
   `"true"`/`"false"`. Call: `type => 'boolean'`.
9. **Media types.** The get/update/comment operations accept custom media
   types (`application/vnd.github.raw+json`, and, in GitHub's docs,
   `.text+json`, `.html+json`, `.full+json`). The schema's response
   content is only `application/json`, so `media_types` is
   `[ 'application/json' ]`, and `[]` for operations with no body.
10. **`gists/update` body.** At least one of `description` or `files` is
    required; neither alone is. Both are `required => false`. A `null`
    file value deletes that file, which the engine must send as JSON null.

## 2. Skipped, and why

* No tests run (per instructions). No `perl -c`.
* The live tests only look for a gist that doesn't exist. The test
  account may have no gists, and I didn't want to add a new `.env` key
  (`GHOJO_TEST_GIST`) for a known gist. With one, the live tests could
  get a gist, its comments, and its revisions.
* No live tests for writes (create, update, delete, star, fork, comments).
* The `Ghojo methods`, `unauthenticated`, and `authenticated` subtests in
  `t-v2/plumbing/gists.t` need `Ghojo::Porcelain` (with
  `install_plumbing`) and the new `Ghojo->new` that loads
  `Ghojo::Porcelain::*`. Both come from the license-meta worktree at
  merge, so they fail in this worktree alone. The `Ghojo methods`
  subtest starts with `require_ok 'Ghojo::Porcelain::Gists'`.

## 3. Changes wanted in shared files

* `lib-v2/Ghojo/Plumbing.pm`: add `Gists` to the section list that
  `Ghojo::Plumbing->sections` returns, and
  `=item * L<Ghojo::Plumbing::Gists>` to SEE ALSO.
* `lib-v2/Ghojo/Engine.pm` (known limits, not fixed):
  * send query parameters (`since`, `per_page`, `page`);
  * accept a JSON array for list operations (7 here) and follow `Link`
    pages;
  * succeed with no body when `returns` is undef (204 for delete, star,
    unstar, delete-comment); today a 204 becomes a `Mismatch`;
  * `returns => 'boolean'`: true on 204, false on 404
    (`gists/check-is-starred`);
  * send body parameters as JSON, keeping `undef` values as `null` inside
    `files` for `gists/update`;
  * the engine compares `success` codes from the table, so a 201 must be
    in it (it is).
* `t-v2/.env`: maybe `GHOJO_TEST_GIST` for a public gist owned by the
  test account, for live reads.

## 4. POD for `Ghojo.pm` and `Ghojo::Plumbing`

Lines for `Ghojo.pm`'s method list (each also has a `_p` twin):

```
=item * gists_check_is_starred( gist_id => ID )

Check if a gist is starred. See L<Ghojo::Plumbing::Gists>.

=item * gists_create( files => HASH_REF [, description => STRING, public => BOOLEAN ] )

Create a gist. Returns a L<Ghojo::Type::Gist>.

=item * gists_create_comment( gist_id => ID, body => STRING )

Create a gist comment. Returns a L<Ghojo::Type::Gist::Comment>.

=item * gists_delete( gist_id => ID )

Delete a gist.

=item * gists_delete_comment( gist_id => ID, comment_id => ID )

Delete a gist comment.

=item * gists_fork( gist_id => ID )

Fork a gist. Returns a L<Ghojo::Type::Gist>.

=item * gists_get( gist_id => ID )

Get a gist. Returns a L<Ghojo::Type::Gist>.

=item * gists_get_comment( gist_id => ID, comment_id => ID )

Get a gist comment. Returns a L<Ghojo::Type::Gist::Comment>.

=item * gists_get_revision( gist_id => ID, sha => SHA )

Get a gist revision. Returns a L<Ghojo::Type::Gist>.

=item * gists_list( [ since => TIMESTAMP, per_page => N, page => N ] )

List gists for the authenticated user. Returns L<Ghojo::Type::Gist> objects.

=item * gists_list_comments( gist_id => ID [, per_page => N, page => N ] )

List gist comments. Returns L<Ghojo::Type::Gist::Comment> objects.

=item * gists_list_commits( gist_id => ID [, per_page => N, page => N ] )

List gist commits. Returns L<Ghojo::Type::Gist::Commit> objects.

=item * gists_list_for_user( username => LOGIN [, since => TIMESTAMP, per_page => N, page => N ] )

List gists for a user. Returns L<Ghojo::Type::Gist> objects.

=item * gists_list_forks( gist_id => ID [, per_page => N, page => N ] )

List gist forks. Returns L<Ghojo::Type::Gist> objects.

=item * gists_list_public( [ since => TIMESTAMP, per_page => N, page => N ] )

List public gists. Returns L<Ghojo::Type::Gist> objects.

=item * gists_list_starred( [ since => TIMESTAMP, per_page => N, page => N ] )

List starred gists. Returns L<Ghojo::Type::Gist> objects.

=item * gists_star( gist_id => ID )

Star a gist.

=item * gists_unstar( gist_id => ID )

Unstar a gist.

=item * gists_update( gist_id => ID [, description => STRING, files => HASH_REF ] )

Update a gist. Returns a L<Ghojo::Type::Gist>.

=item * gists_update_comment( gist_id => ID, comment_id => ID, body => STRING )

Update a gist comment. Returns a L<Ghojo::Type::Gist::Comment>.
```

`Ghojo::Porcelain::Gists` installs these methods when `Ghojo` loads it.

For `Ghojo::Plumbing`: add `Gists` to the list `sections` returns
(sorted, it comes first), and in SEE ALSO:

```
=item * L<Ghojo::Plumbing::Gists>
```

## 5. Files created or changed

* `lib-v2/Ghojo/Type/Gist.pm` (filled out; overrides `new`)
* `lib-v2/Ghojo/Type/Gist/Comment.pm` (filled out)
* `lib-v2/Ghojo/Type/Gist/Commit.pm` (filled out)
* `lib-v2/Ghojo/Plumbing/Gists.pm` (new; 20 operations, all implemented)
* `lib-v2/Ghojo/Porcelain/Gists.pm` (new; installs the gists methods)
* `t-v2/types/gist.t` (new)
* `t-v2/types/gist/comment.t` (new)
* `t-v2/types/gist/commit.t` (new)
* `t-v2/plumbing/gists.t` (new)
* `docs/superpowers/questions/gists.md` (this file)
