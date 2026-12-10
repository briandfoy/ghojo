# Pulls session: questions and notes (2026-12-09)

Worktree `pulls-0eac28`, branch `claude/pulls-0eac28`. Nothing is
committed and no test was run, as the brief said. `podchecker` passes
on every file below.

## 1. Open questions, and the call I made meanwhile

1. **Diff and patch media types for `pulls/get`.** The brief said to
   name `Ghojo::Type::Value::Diff` and `Value::Patch` in `returns` and
   `media_types`. `returns` is one class name today, and the engine
   calls `load_module( $endpoint->{returns} )`, so a hash there would
   break `pulls_get` (the die lands in the promise's `catch` and comes
   back as a misleading `ServerError`). Meanwhile: `returns` stays
   `Ghojo::Type::Repository::PullRequest`, `media_types` lists
   `application/json`, `application/vnd.github.diff`, and
   `application/vnd.github.patch`, and the POD for `pulls/get` names
   Value::Diff and Value::Patch. Proposal: let `returns` be either a
   class name or a hash of media type to class, e.g.
   `{ 'application/json' => '...PullRequest', 'application/vnd.github.diff' => 'Ghojo::Type::Value::Diff', 'application/vnd.github.patch' => 'Ghojo::Type::Value::Patch' }`,
   and have the engine pick by the response's `Content-Type`. The
   engine also always sends `Accept: application/vnd.github+json`, so
   there's no way to ask for a diff yet.
2. **`pulls/check-if-merged` as 'boolean'.** GitHub answers 204 for
   merged and 404 for not merged, so I put `success => [ 204, 404 ]`
   and `returns => 'boolean'`. But 404 also means "no such pull request"
   or "no access", which then reads as "not merged". Design for every
   case says the caller should be able to tell those apart, and GitHub
   doesn't. Options: keep it (simple, ambiguous), or make 404 a
   `NotFound` failure and have porcelain decide. The engine doesn't
   handle `'boolean'` yet either (see section 3).
3. **`head` and `base` stay plain hashes.** I didn't make a type for a
   pull request's branch ends (no `PullRequest::Ref` stub exists).
   Inside them, `repo` becomes a `Ghojo::Type::Repository` and `user` a
   `Ghojo::Type::User`; `label`, `ref`, and `sha` stay strings. Should
   there be a type (the design wants every thing as its type, and a
   branch identity is planned)?
4. **`auto_merge`, `stack`, `_links` stay plain hashes.** `auto_merge`
   holds a user (`enabled_by`) that I did not turn into a User. Say if
   you want that.
5. **Custom body media types.** Most pulls operations accept
   `application/vnd.github.raw+json`, `.text+json`, `.html+json`, and
   `.full+json` (and `vnd.github-commitcomment.*` for reviews and
   comments), which add `body_text` and `body_html`. The schema lists
   only `application/json` for the responses, so `media_types` lists
   only that. Review and ReviewComment accept `body_html` and
   `body_text`; PullRequest doesn't, since its schema doesn't list
   them. Should PullRequest accept them too?
6. **Scopes.** The pulls descriptions name no classic scope, so every
   `scopes` is `[]`.
7. **`pulls/list-files` returns `Ghojo::Type::Repository::Commit::File`**
   (the `diff-entry` type, a stub owned by whoever does commits).
8. **Live tests use `octocat/Hello-World` pull 1347**, not the test
   repo, because I don't know whether `BurnItToTheGround/test_repo`
   has any pull requests. Read-only.

## 2. Skipped, and why

* Stubs (no type for the response yet):
  * `pulls/list-requested-reviewers`: returns `pull-request-review-request`
    (`users` and `teams`); no type exists.
  * `pulls/merge-async`, `pulls/get-merge-async-result`: return
    `pull-request-merge-async-result`; no type exists. merge-async also
    treats 200, 202, 400 and 409 as answers with the same body.
  * `pulls/request-copilot-code-review`: returns
    `copilot-code-review-request`; no type exists.
  * `pulls/update-branch`: returns an ad hoc `{ message, url }` object
    with a 202; no type exists.
* No live tests for the list operations or `check-if-merged`: the
  engine can't handle a JSON array or a 204/404 boolean yet, so they'd
  fail for engine reasons. Add them once the engine can.
* Didn't run any test, `perl -c`, or `prove`, per the brief.

## 3. Changes wanted in shared files

* `lib-v2/Ghojo/Plumbing.pm`: add `Pulls` to the section list that
  `Ghojo::Plumbing->sections` returns, and
  `=item * L<Ghojo::Plumbing::Pulls>` to SEE ALSO.
* `lib-v2/Ghojo/Porcelain/Pulls.pm` (new here) installs the `pulls_*`
  methods through `Ghojo::Porcelain->install_plumbing`. It needs
  `Ghojo::Porcelain` from the license-meta merge; until that lands, it
  doesn't load and the "Ghojo methods", "unauthenticated", and
  "authenticated" subtests in `t-v2/plumbing/pulls.t` fail.
* `lib-v2/Ghojo/Engine.pm`:
  * It sends no body parameters: every argument that isn't a path
    placeholder is an `Unknown argument` validation error. So the
    write operations (create, update, merge, reviews, comments) can't
    work yet. (The brief said the engine sends body parameters; this
    copy doesn't.)
  * No query parameters, and no JSON arrays (known).
  * `returns => 'boolean'`: map a success status to `true` (204) or
    `false` (404 for check-if-merged) without reading a body.
  * `returns => undef` (`pulls/delete-review-comment`, 204): succeed
    without reading a body. Today the 204 has no JSON, so it becomes a
    `Mismatch`.
  * Media types by `Content-Type` (question 1).
* `lib-v2/Ghojo.pm`: the POD lines below.

## 4. POD for `Ghojo.pm` and `Ghojo::Plumbing`

### Plumbing methods (add under `=head2 Plumbing methods`)

```
=item * pulls_check_if_merged( owner => OWNER, repo => REPO, pull_number => NUMBER )

=item * pulls_check_if_merged_p( owner => OWNER, repo => REPO, pull_number => NUMBER )

Whether the pull request has been merged, as true or false. See
L<Ghojo::Plumbing::Pulls>.

=item * pulls_create( owner => OWNER, repo => REPO, head => BRANCH, base => BRANCH, ARGS )

=item * pulls_create_p( owner => OWNER, repo => REPO, head => BRANCH, base => BRANCH, ARGS )

Open a pull request to merge HEAD into BASE, as a
L<Ghojo::Type::Repository::PullRequest>. ARGS can have C<title>,
C<body>, C<head_repo>, C<maintainer_can_modify>, C<draft>, and C<issue>.
See L<Ghojo::Plumbing::Pulls>.

=item * pulls_create_reply_for_review_comment( owner => OWNER, repo => REPO, pull_number => NUMBER, comment_id => ID, body => TEXT )

=item * pulls_create_reply_for_review_comment_p( owner => OWNER, repo => REPO, pull_number => NUMBER, comment_id => ID, body => TEXT )

Reply to a review comment, as a
L<Ghojo::Type::Repository::PullRequest::ReviewComment>. See
L<Ghojo::Plumbing::Pulls>.

=item * pulls_create_review( owner => OWNER, repo => REPO, pull_number => NUMBER, ARGS )

=item * pulls_create_review_p( owner => OWNER, repo => REPO, pull_number => NUMBER, ARGS )

Start or submit a review, as a
L<Ghojo::Type::Repository::PullRequest::Review>. ARGS can have
C<commit_id>, C<body>, C<event>, and C<comments>. See
L<Ghojo::Plumbing::Pulls>.

=item * pulls_create_review_comment( owner => OWNER, repo => REPO, pull_number => NUMBER, body => TEXT, commit_id => SHA, path => PATH, ARGS )

=item * pulls_create_review_comment_p( owner => OWNER, repo => REPO, pull_number => NUMBER, body => TEXT, commit_id => SHA, path => PATH, ARGS )

Comment on the pull request's diff, as a
L<Ghojo::Type::Repository::PullRequest::ReviewComment>. ARGS can have
C<line>, C<side>, C<start_line>, C<start_side>, C<subject_type>,
C<in_reply_to>, and C<position>. See L<Ghojo::Plumbing::Pulls>.

=item * pulls_delete_pending_review( owner => OWNER, repo => REPO, pull_number => NUMBER, review_id => ID )

=item * pulls_delete_pending_review_p( owner => OWNER, repo => REPO, pull_number => NUMBER, review_id => ID )

Delete a review that hasn't been submitted, and get it back as a
L<Ghojo::Type::Repository::PullRequest::Review>. See
L<Ghojo::Plumbing::Pulls>.

=item * pulls_delete_review_comment( owner => OWNER, repo => REPO, comment_id => ID )

=item * pulls_delete_review_comment_p( owner => OWNER, repo => REPO, comment_id => ID )

Delete a review comment. See L<Ghojo::Plumbing::Pulls>.

=item * pulls_dismiss_review( owner => OWNER, repo => REPO, pull_number => NUMBER, review_id => ID, message => TEXT )

=item * pulls_dismiss_review_p( owner => OWNER, repo => REPO, pull_number => NUMBER, review_id => ID, message => TEXT )

Dismiss a review, as a L<Ghojo::Type::Repository::PullRequest::Review>.
See L<Ghojo::Plumbing::Pulls>.

=item * pulls_get( owner => OWNER, repo => REPO, pull_number => NUMBER )

=item * pulls_get_p( owner => OWNER, repo => REPO, pull_number => NUMBER )

Get the pull request, as a L<Ghojo::Type::Repository::PullRequest>.
See L<Ghojo::Plumbing::Pulls>.

=item * pulls_get_review( owner => OWNER, repo => REPO, pull_number => NUMBER, review_id => ID )

=item * pulls_get_review_p( owner => OWNER, repo => REPO, pull_number => NUMBER, review_id => ID )

Get a review, as a L<Ghojo::Type::Repository::PullRequest::Review>.
See L<Ghojo::Plumbing::Pulls>.

=item * pulls_get_review_comment( owner => OWNER, repo => REPO, comment_id => ID )

=item * pulls_get_review_comment_p( owner => OWNER, repo => REPO, comment_id => ID )

Get a review comment, as a
L<Ghojo::Type::Repository::PullRequest::ReviewComment>. See
L<Ghojo::Plumbing::Pulls>.

=item * pulls_list( owner => OWNER, repo => REPO, ARGS )

=item * pulls_list_p( owner => OWNER, repo => REPO, ARGS )

List the repository's pull requests, as
L<Ghojo::Type::Repository::PullRequest> objects. ARGS can have
C<state>, C<head>, C<base>, C<sort>, and C<direction>. See
L<Ghojo::Plumbing::Pulls>.

=item * pulls_list_comments_for_review( owner => OWNER, repo => REPO, pull_number => NUMBER, review_id => ID )

=item * pulls_list_comments_for_review_p( owner => OWNER, repo => REPO, pull_number => NUMBER, review_id => ID )

List a review's comments, as
L<Ghojo::Type::Repository::PullRequest::ReviewComment> objects. See
L<Ghojo::Plumbing::Pulls>.

=item * pulls_list_commits( owner => OWNER, repo => REPO, pull_number => NUMBER )

=item * pulls_list_commits_p( owner => OWNER, repo => REPO, pull_number => NUMBER )

List the pull request's commits, at most 250, as
L<Ghojo::Type::Repository::Commit> objects. See
L<Ghojo::Plumbing::Pulls>.

=item * pulls_list_files( owner => OWNER, repo => REPO, pull_number => NUMBER )

=item * pulls_list_files_p( owner => OWNER, repo => REPO, pull_number => NUMBER )

List the files the pull request changes, at most 3000, as
L<Ghojo::Type::Repository::Commit::File> objects. See
L<Ghojo::Plumbing::Pulls>.

=item * pulls_list_review_comments( owner => OWNER, repo => REPO, pull_number => NUMBER, ARGS )

=item * pulls_list_review_comments_p( owner => OWNER, repo => REPO, pull_number => NUMBER, ARGS )

List the pull request's review comments, as
L<Ghojo::Type::Repository::PullRequest::ReviewComment> objects. ARGS
can have C<sort>, C<direction>, and C<since>. See
L<Ghojo::Plumbing::Pulls>.

=item * pulls_list_review_comments_for_repo( owner => OWNER, repo => REPO, ARGS )

=item * pulls_list_review_comments_for_repo_p( owner => OWNER, repo => REPO, ARGS )

List the review comments on all the repository's pull requests, as
L<Ghojo::Type::Repository::PullRequest::ReviewComment> objects. ARGS
can have C<sort>, C<direction>, and C<since>. See
L<Ghojo::Plumbing::Pulls>.

=item * pulls_list_reviews( owner => OWNER, repo => REPO, pull_number => NUMBER )

=item * pulls_list_reviews_p( owner => OWNER, repo => REPO, pull_number => NUMBER )

List the pull request's reviews, oldest first, as
L<Ghojo::Type::Repository::PullRequest::Review> objects. See
L<Ghojo::Plumbing::Pulls>.

=item * pulls_merge( owner => OWNER, repo => REPO, pull_number => NUMBER, ARGS )

=item * pulls_merge_p( owner => OWNER, repo => REPO, pull_number => NUMBER, ARGS )

Merge the pull request, as a
L<Ghojo::Type::Repository::PullRequest::MergeResult>. ARGS can have
C<commit_title>, C<commit_message>, C<sha>, and C<merge_method>. See
L<Ghojo::Plumbing::Pulls>.

=item * pulls_remove_requested_reviewers( owner => OWNER, repo => REPO, pull_number => NUMBER, reviewers => LOGINS, ARGS )

=item * pulls_remove_requested_reviewers_p( owner => OWNER, repo => REPO, pull_number => NUMBER, reviewers => LOGINS, ARGS )

Take back review requests, and get the pull request as a
L<Ghojo::Type::Repository::PullRequest>. LOGINS is an array reference;
ARGS can have C<team_reviewers>, an array reference of team slugs. See
L<Ghojo::Plumbing::Pulls>.

=item * pulls_request_reviewers( owner => OWNER, repo => REPO, pull_number => NUMBER, ARGS )

=item * pulls_request_reviewers_p( owner => OWNER, repo => REPO, pull_number => NUMBER, ARGS )

Ask users or teams to review the pull request, and get it as a
L<Ghojo::Type::Repository::PullRequest>. ARGS has C<reviewers>, an
array reference of logins, C<team_reviewers>, an array reference of
team slugs, or both. See L<Ghojo::Plumbing::Pulls>.

=item * pulls_rerequest_reviewers( owner => OWNER, repo => REPO, pull_number => NUMBER, ARGS )

=item * pulls_rerequest_reviewers_p( owner => OWNER, repo => REPO, pull_number => NUMBER, ARGS )

Ask users or teams to review the pull request again, and get it as a
L<Ghojo::Type::Repository::PullRequest>. ARGS is as for
C<pulls_request_reviewers>. See L<Ghojo::Plumbing::Pulls>.

=item * pulls_submit_review( owner => OWNER, repo => REPO, pull_number => NUMBER, review_id => ID, event => EVENT, ARGS )

=item * pulls_submit_review_p( owner => OWNER, repo => REPO, pull_number => NUMBER, review_id => ID, event => EVENT, ARGS )

Submit a pending review with EVENT (C<APPROVE>, C<REQUEST_CHANGES>, or
C<COMMENT>), as a L<Ghojo::Type::Repository::PullRequest::Review>. ARGS
can have C<body>. See L<Ghojo::Plumbing::Pulls>.

=item * pulls_update( owner => OWNER, repo => REPO, pull_number => NUMBER, ARGS )

=item * pulls_update_p( owner => OWNER, repo => REPO, pull_number => NUMBER, ARGS )

Change the pull request, as a L<Ghojo::Type::Repository::PullRequest>.
ARGS can have C<title>, C<body>, C<state>, C<base>, and
C<maintainer_can_modify>. See L<Ghojo::Plumbing::Pulls>.

=item * pulls_update_review( owner => OWNER, repo => REPO, pull_number => NUMBER, review_id => ID, body => TEXT )

=item * pulls_update_review_p( owner => OWNER, repo => REPO, pull_number => NUMBER, review_id => ID, body => TEXT )

Change a review's text, as a
L<Ghojo::Type::Repository::PullRequest::Review>. See
L<Ghojo::Plumbing::Pulls>.

=item * pulls_update_review_comment( owner => OWNER, repo => REPO, comment_id => ID, body => TEXT )

=item * pulls_update_review_comment_p( owner => OWNER, repo => REPO, comment_id => ID, body => TEXT )

Change a review comment's text, as a
L<Ghojo::Type::Repository::PullRequest::ReviewComment>. See
L<Ghojo::Plumbing::Pulls>.
```

### Stubs (add under `=head2 Stubs`, in whatever form that list uses)

* `pulls_get_merge_async_result`
* `pulls_list_requested_reviewers`
* `pulls_merge_async`
* `pulls_request_copilot_code_review`
* `pulls_update_branch`

### `Ghojo::Plumbing`

Add `Pulls` to the list `Ghojo::Plumbing->sections` returns, and in
SEE ALSO:

```
=item * L<Ghojo::Plumbing::Pulls>
```

## 5. Files created or changed

* Changed (filled out the stubs):
  * `lib-v2/Ghojo/Type/Repository/PullRequest.pm`
  * `lib-v2/Ghojo/Type/Repository/PullRequest/Review.pm`
  * `lib-v2/Ghojo/Type/Repository/PullRequest/ReviewComment.pm`
  * `lib-v2/Ghojo/Type/Repository/PullRequest/MergeResult.pm`
* Created:
  * `lib-v2/Ghojo/Plumbing/Pulls.pm`
  * `lib-v2/Ghojo/Porcelain/Pulls.pm`
  * `t-v2/plumbing/pulls.t`
  * `t-v2/types/repository/pull_request.t`
  * `t-v2/types/repository/pull_request/review.t`
  * `t-v2/types/repository/pull_request/review_comment.t`
  * `t-v2/types/repository/pull_request/merge_result.t`
  * `docs/superpowers/questions/pulls.md` (this file)

## Notes for whoever runs the tests

* PullRequest now uses `Ghojo::Type::Organization::Team`,
  `Repository::Milestone`, and `ReactionRollup` (ReviewComment), which
  are still stubs owned by other sessions. If one of them drops a key
  from `_accepts`, the "does not warn" checks in my type tests will
  catch it.
* `Workflow::Run` builds PullRequest objects from the minimal shape;
  `t-v2/types/repository/workflow/run.t` should still pass (its pull
  request fixture has no `repo` in `head` or `base`).
* I'm not sure whether Hash::AsObject answers a method named `_links`;
  the `fields` subtests call `$object->_links`. If that fails, it's a
  Hash::AsObject question, not a fixture problem.
