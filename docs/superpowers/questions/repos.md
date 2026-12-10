# Repos session: questions and notes (2026-12-09)

Worktree `repos-dbb6fc`, branch `claude/repos-dbb6fc`. Nothing is
committed. No tests were run (as instructed); every `.pm` I wrote passes
`podchecker`.

## 1. Open questions, and the call I made meanwhile

1. **What "the repos category" means.** Only 74 operations have
   `x-github.category` `repos`; 204 have an `operationId` that starts
   with `repos/` (contents, commits, environments, branches, pages,
   releases, webhooks, and so on are in other categories). The task said
   "about 200" and listed contents, commits, and environments, so
   `Ghojo::Plumbing::Repos` holds all 204 `repos/` operations. If the
   plumbing should be split by `x-github.category` instead, the commits,
   deployments, branches, pages, releases, webhooks, collaborators,
   metrics, and orgs (rulesets) ones move out.
2. **A `Repository::Content` parent type.** I added
   `Ghojo::Type::Repository::Content`. Its `new` picks the subclass from
   `type` (`dir`, `file`, `submodule`, `symlink`); anything else stays in
   the parent. `repos/get-content` returns it, since GitHub can't say
   ahead of time what a path is. The four subclasses inherit from it and
   keep their own `_accepts`. It uses `load_module` (with
   `no warnings qw(experimental::builtin)`, as the engine does). OK?
3. **`Content::Directory` holds one directory**, not the
   `content-directory` array. A directory item in a listing is a
   Directory; asked for as `application/vnd.github.object`, the directory
   has `entries`, which `new` turns into Content objects. I added
   `entries` and `encoding` to its `_accepts` (the `content-tree` schema
   has them).
4. **`Content::File` keeps `submodule_git_url` and `target`**, because
   the stub's `_accepts` (from the schema) had them. The POD says they
   belong to the other kinds. Drop them?
5. **`license` and `code_of_conduct` in `Repository`** stay plain hashes.
   `Ghojo::Type::License` and `CodeOfConduct` belong to other sessions;
   building them in `Repository->new` is a one-line change each once
   they're filled out.
6. **`Repository->owner` and `organization` are `Ghojo::Type::User`**
   (via `_user_fields`), though the owner can be an organization. The
   schema calls both `simple-user`. Should they be `Ghojo::Type::Owner`?
7. **`Tag->commit`** stays a hash of `sha` and `url` (not a
   `Repository::Commit`), since that's all GitHub sends.
8. **`Contributor` inherits from Base, not User.** It's a short user
   record plus `contributions`, or an anonymous one with only `name`,
   `email`, `type`, and `contributions`.
9. **Scopes.** I put `[ 'repo' ]` on the writes, `[ 'delete_repo' ]` on
   `repos/delete`, and `[]` on the reads. Creating a public repository
   also works with `public_repo`; the table can't say "either".
10. **`repos/get-commit` has `page`/`per_page`** (they page the commit's
    files), but I set `pages => false`, since the response is one
    object.
11. **`repos/list-contributors` succeeds with 204** for an empty
    repository, so `success` is `[ 200, 204 ]`.
12. **Topic.** `Ghojo::Type::Repository::Topic` was a stub; I filled it
    out (one field, `names`) because the topics operations return it.
    Tell me if another session owns it.

## 2. Skipped, and why

* **180 of the 204 operations are stubs.** I implemented the 24 the
  task listed first (see section 4). Others that look simple next:
  `repos/list-branches`, `get-branch`, `list-forks`, `list-teams`,
  `list-public`, `compare-commits`, `get-hash-algorithm`,
  `check-vulnerability-alerts`, `check-automated-security-fixes`, the
  `get-*-stats` and traffic ones, and the release ones (once
  `Repository::Release` is filled out).
* **`Repository::Environment` and `Repository::Commit`** I checked and
  didn't change. Suggestions:
  * Both still have a `__DATA__` section; the rules say to drop it.
  * `Commit`'s POD says `author`, `committer` (from the commits
    endpoints) are `Ghojo::Type::User` and `files` is a list of
    `Repository::Commit::File`, but `new` builds neither; they stay
    hashes. Either build them in a `new` (only when the commit has a
    `commit` key, since the other shapes use identities) or change the
    POD.
  * `Environment`'s fields match the `environment` schema.
* **Live tests** in `t-v2/plumbing/repos.t` only read (get, get-commit,
  list-languages, get-all-topics, a 404). I left out get-content and
  get-readme because I don't know what the test repository holds, and
  the list operations because the engine can't take arrays yet.
* **I couldn't verify anything by running it**: no `perl -c`, no
  `prove`.

## 3. Changes wanted in shared files

* **`lib-v2/Ghojo/Plumbing.pm`**: add `Repos` to its section list
  (sorted: `RateLimit Repos Users`) and `L<Ghojo::Plumbing::Repos>` to
  SEE ALSO.
* **`lib-v2/Ghojo/Porcelain.pm`** comes from the merge. Until it does,
  `Ghojo::Porcelain::Repos` (which calls its `install_plumbing`) can't
  load, and the "Ghojo methods", "unauthenticated", and "authenticated"
  subtests of `t-v2/plumbing/repos.t` fail.
* **`lib-v2/Ghojo/Engine.pm`** (known limits, noted, not fixed):
  * In this worktree, `request_p` treats every argument that isn't a
    path placeholder as an "Unknown argument", so it sends neither
    query nor body parameters. The writes (create, update, contents,
    environments, topics) can't work until it sends body parameters.
  * It expects a JSON object, so every list operation fails with
    `Mismatch`, and `repos/get-all-environments` (an object that wraps
    the list under `environments`) would build one empty Environment
    and carp about `total_count` and `environments`.
  * A 204 (`repos/delete`, `repos/delete-an-environment`) has no body,
    so the engine reports `Mismatch` instead of success.
  * It `url_escape`s each path value, which turns `/` into `%2F`. The
    `{path}` of the contents operations and the `{dir}` of
    `repos/get-readme-in-directory` are multi-segment
    (`x-multi-segment` in the schema), so nested paths break. They need
    to be escaped by segment.
  * It always sends `Accept: application/vnd.github+json`, so the other
    media types (`application/vnd.github.object`, `.raw`, `.diff`,
    `.patch`, `.sha`) can't be asked for yet.
* **`lib-v2/Ghojo/Type/Base.pm`**: none.
* **`lib-v2/Ghojo.pm`**: the POD lines below.

## 4. POD for `Ghojo.pm` and `Ghojo::Plumbing`

For `Ghojo.pm`, under "Plumbing methods" (sorted with the others). Each
line pair is the method and its `_p` twin; each paragraph ends with
"See L<Ghojo::Plumbing::Repos>."

```
=item * repos_create_for_authenticated_user( name => NAME, ... )

=item * repos_create_for_authenticated_user_p( name => NAME, ... )

Create a repository for the user the token belongs to, as a
L<Ghojo::Type::Repository>. See L<Ghojo::Plumbing::Repos>.

=item * repos_create_in_org( org => ORG, name => NAME, ... )

=item * repos_create_in_org_p( org => ORG, name => NAME, ... )

Create a repository in the organization ORG, as a
L<Ghojo::Type::Repository>. See L<Ghojo::Plumbing::Repos>.

=item * repos_create_or_update_environment( owner => OWNER, repo => REPO, environment_name => NAME, ... )

=item * repos_create_or_update_environment_p( owner => OWNER, repo => REPO, environment_name => NAME, ... )

Create or change the deployment environment NAME, as a
L<Ghojo::Type::Repository::Environment>. See L<Ghojo::Plumbing::Repos>.

=item * repos_create_or_update_file_contents( owner => OWNER, repo => REPO, path => PATH, message => MESSAGE, content => BASE64, ... )

=item * repos_create_or_update_file_contents_p( owner => OWNER, repo => REPO, path => PATH, message => MESSAGE, content => BASE64, ... )

Create or change the file at PATH in one commit, as a
L<Ghojo::Type::Repository::Content::FileCommit>. To change a file, also
give its current C<sha>. See L<Ghojo::Plumbing::Repos>.

=item * repos_delete( owner => OWNER, repo => REPO )

=item * repos_delete_p( owner => OWNER, repo => REPO )

Delete the repository. See L<Ghojo::Plumbing::Repos>.

=item * repos_delete_an_environment( owner => OWNER, repo => REPO, environment_name => NAME )

=item * repos_delete_an_environment_p( owner => OWNER, repo => REPO, environment_name => NAME )

Delete the deployment environment NAME. See L<Ghojo::Plumbing::Repos>.

=item * repos_delete_file( owner => OWNER, repo => REPO, path => PATH, message => MESSAGE, sha => SHA, ... )

=item * repos_delete_file_p( owner => OWNER, repo => REPO, path => PATH, message => MESSAGE, sha => SHA, ... )

Delete the file at PATH in one commit, as a
L<Ghojo::Type::Repository::Content::FileCommit>. See
L<Ghojo::Plumbing::Repos>.

=item * repos_get( owner => OWNER, repo => REPO )

=item * repos_get_p( owner => OWNER, repo => REPO )

Get the repository, as a L<Ghojo::Type::Repository>. See
L<Ghojo::Plumbing::Repos>.

=item * repos_get_all_environments( owner => OWNER, repo => REPO )

=item * repos_get_all_environments_p( owner => OWNER, repo => REPO )

List the repository's deployment environments, as
L<Ghojo::Type::Repository::Environment> objects. See
L<Ghojo::Plumbing::Repos>.

=item * repos_get_all_topics( owner => OWNER, repo => REPO )

=item * repos_get_all_topics_p( owner => OWNER, repo => REPO )

Get the repository's topics, as a L<Ghojo::Type::Repository::Topic>.
See L<Ghojo::Plumbing::Repos>.

=item * repos_get_commit( owner => OWNER, repo => REPO, ref => REF )

=item * repos_get_commit_p( owner => OWNER, repo => REPO, ref => REF )

Get the commit that REF (a SHA, branch, or tag) names, as a
L<Ghojo::Type::Repository::Commit>. See L<Ghojo::Plumbing::Repos>.

=item * repos_get_content( owner => OWNER, repo => REPO, path => PATH )

=item * repos_get_content_p( owner => OWNER, repo => REPO, path => PATH )

Get what is at PATH, as a L<Ghojo::Type::Repository::Content> of the
kind it is. See L<Ghojo::Plumbing::Repos>.

=item * repos_get_environment( owner => OWNER, repo => REPO, environment_name => NAME )

=item * repos_get_environment_p( owner => OWNER, repo => REPO, environment_name => NAME )

Get the deployment environment NAME, as a
L<Ghojo::Type::Repository::Environment>. See L<Ghojo::Plumbing::Repos>.

=item * repos_get_readme( owner => OWNER, repo => REPO )

=item * repos_get_readme_p( owner => OWNER, repo => REPO )

Get the repository's README, as a
L<Ghojo::Type::Repository::Content::File>. See L<Ghojo::Plumbing::Repos>.

=item * repos_get_readme_in_directory( owner => OWNER, repo => REPO, dir => DIR )

=item * repos_get_readme_in_directory_p( owner => OWNER, repo => REPO, dir => DIR )

Get the README in the directory DIR, as a
L<Ghojo::Type::Repository::Content::File>. See L<Ghojo::Plumbing::Repos>.

=item * repos_list_commits( owner => OWNER, repo => REPO )

=item * repos_list_commits_p( owner => OWNER, repo => REPO )

List the repository's commits, as L<Ghojo::Type::Repository::Commit>
objects. See L<Ghojo::Plumbing::Repos>.

=item * repos_list_contributors( owner => OWNER, repo => REPO )

=item * repos_list_contributors_p( owner => OWNER, repo => REPO )

List the repository's contributors, as
L<Ghojo::Type::Repository::Contributor> objects. See
L<Ghojo::Plumbing::Repos>.

=item * repos_list_for_authenticated_user

=item * repos_list_for_authenticated_user_p

List the repositories the token's user can see, as
L<Ghojo::Type::Repository> objects. See L<Ghojo::Plumbing::Repos>.

=item * repos_list_for_org( org => ORG )

=item * repos_list_for_org_p( org => ORG )

List the organization's repositories, as L<Ghojo::Type::Repository>
objects. See L<Ghojo::Plumbing::Repos>.

=item * repos_list_for_user( username => USERNAME )

=item * repos_list_for_user_p( username => USERNAME )

List the user's repositories, as L<Ghojo::Type::Repository> objects.
See L<Ghojo::Plumbing::Repos>.

=item * repos_list_languages( owner => OWNER, repo => REPO )

=item * repos_list_languages_p( owner => OWNER, repo => REPO )

Get the repository's languages, as a
L<Ghojo::Type::Repository::Language>. See L<Ghojo::Plumbing::Repos>.

=item * repos_list_tags( owner => OWNER, repo => REPO )

=item * repos_list_tags_p( owner => OWNER, repo => REPO )

List the repository's tags, as L<Ghojo::Type::Repository::Tag>
objects. See L<Ghojo::Plumbing::Repos>.

=item * repos_replace_all_topics( owner => OWNER, repo => REPO, names => [ TOPIC, ... ] )

=item * repos_replace_all_topics_p( owner => OWNER, repo => REPO, names => [ TOPIC, ... ] )

Replace the repository's topics, as a
L<Ghojo::Type::Repository::Topic>. See L<Ghojo::Plumbing::Repos>.

=item * repos_update( owner => OWNER, repo => REPO, ... )

=item * repos_update_p( owner => OWNER, repo => REPO, ... )

Change the repository's settings, as a L<Ghojo::Type::Repository>. See
L<Ghojo::Plumbing::Repos>.
```

The 180 stubs go under "Stubs" in `Ghojo.pm` the way the users stubs
do: one `=item *` per method name (`repos_accept_invitation_for_authenticated_user`
through `repos_upload_release_asset`, the `operationId` with `/` and
`-` turned into `_`), each with its `_p` twin.

For `Ghojo::Plumbing`: add `Repos` to the list that `sections` returns
(between `RateLimit` and `Users`), and in SEE ALSO, between RateLimit
and Users:

```
=item * L<Ghojo::Plumbing::Repos>
```

## 5. Files created or changed

Created:

* `lib-v2/Ghojo/Plumbing/Repos.pm`
* `lib-v2/Ghojo/Porcelain/Repos.pm`
* `lib-v2/Ghojo/Type/Repository/Content.pm`
* `t-v2/plumbing/repos.t`
* `t-v2/types/repository.t`
* `t-v2/types/repository/content.t`
* `t-v2/types/repository/content/directory.t`
* `t-v2/types/repository/content/file.t`
* `t-v2/types/repository/content/file_commit.t`
* `t-v2/types/repository/content/submodule.t`
* `t-v2/types/repository/content/symlink.t`
* `t-v2/types/repository/contributor.t`
* `t-v2/types/repository/tag.t`
* `t-v2/types/repository/topic.t`
* `docs/superpowers/questions/repos.md` (this file)

Filled out (were stubs):

* `lib-v2/Ghojo/Type/Repository.pm`
* `lib-v2/Ghojo/Type/Repository/Content/Directory.pm`
* `lib-v2/Ghojo/Type/Repository/Content/File.pm`
* `lib-v2/Ghojo/Type/Repository/Content/FileCommit.pm`
* `lib-v2/Ghojo/Type/Repository/Content/Submodule.pm`
* `lib-v2/Ghojo/Type/Repository/Content/Symlink.pm`
* `lib-v2/Ghojo/Type/Repository/Contributor.pm`
* `lib-v2/Ghojo/Type/Repository/Tag.pm`
* `lib-v2/Ghojo/Type/Repository/Topic.pm`
