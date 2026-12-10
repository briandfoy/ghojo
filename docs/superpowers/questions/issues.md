# Issues session: questions and notes (2026-12-09)

This was an unattended session. Nothing is committed and no tests were
run. `podchecker` passes on every `.pm` file listed below.

## 1. Open questions, and what I did for now

1. **Nested types aren't converted.** `Ghojo::Type::Base` converts only
   user, repository, and timestamp fields. An issue's `milestone`,
   `labels`, `assignees` (a list of users), `pinned_comment`, `type`,
   `performed_via_github_app`, and `reactions` stay plain hashes or
   lists. For now, the POD calls each one "a hash with the fields of a
   L<...>" instead of claiming it's that class. Should Base get a
   general `_type_fields` (field => class, with a way to mark list
   fields)? That would also let `assignees` become a list of users.
2. **Scopes.** OpenAPI doesn't list classic scopes. I used `[]` for
   reads and `[ 'repo' ]` for writes. `public_repo` is enough for a
   public repository. Should it be `[ 'repo' ]`, `[ 'public_repo' ]`,
   or something that says "either"?
3. **Media types.** Every entry has `[ 'application/json' ]`. The
   issue, comment, and timeline endpoints also take
   `application/vnd.github.raw+json`, `.text+json`, `.html+json`, and
   `.full+json`; those control whether `body_text` and `body_html`
   come back. Should `media_types` list them?
4. **Body parameters whose types vary (`oneOf`).** I picked one type
   for each: `title` is `string` (the schema allows string or
   integer), `milestone` is `integer` (string, integer, or null),
   `labels` and `assignees` are `array` (the items can be strings or
   objects), and `type` on update is `string` (it can also be an
   object). add-labels and set-labels also take a bare array or a
   string as the whole body. I listed only the `labels` key.
5. **301 for transferred issues.** `issues/get`, `issues/update`,
   `issues/list-for-repo`, and the label-on-issue endpoints can answer
   `301 Moved Permanently`. I left 301 out of `success`. Mojo::UserAgent
   doesn't follow redirects by default, so for now a transferred issue
   comes back as `Ghojo::Error::Unclassified`.
6. **Label lists that don't page.** add-labels, set-labels, and
   remove-label return every label on the issue as a JSON array with no
   `Link` header. I set `pages => false` and `returns =>
   'Ghojo::Type::Repository::Label'` (the item type), the same way the
   paged lists name their item type.
7. **`suggestions` on Issue.** `issues/update` answers with the issue
   plus a `suggestions` key. I added `suggestions` to the Issue type's
   `_accepts` so the type doesn't warn about it.
8. **Event names in POD.** The Event and TimelineEvent POD name some
   `event` values (`closed`, `labeled`, `commented`, `committed`,
   `reviewed`, `cross-referenced`, and so on). The schema doesn't list
   them, so they come from GitHub's issue event types page. Where I
   couldn't confirm a name (sub-issue, dependency, and issue type
   events), the POD describes the event instead of naming it.
9. **Webhooks.** The schema has 21 more `issues/...` operationIds
   (`issues/assigned`, `issues/opened`, and so on). They are
   `x-webhooks` payloads, not REST operations, and they aren't in the
   `issues` category, so the table leaves them out. It has the 66 REST
   operations.
10. **Live tests.** The live label test assumes `test_repo` still has
    GitHub's default `bug` label. The other live checks only ask for
    things that don't exist (404s), so they don't depend on what's in
    the repository.

## 2. Skipped, and why

* **27 operations are stubs:** issue artifacts (5), issue field values
  (4), dependencies (4), sub-issues and the parent (5), related issues
  (3), suggestions (3), and the three "assigned to the authenticated
  user" lists (`issues/list`, `issues/list-for-org`,
  `issues/list-for-authenticated-user`). They need types that don't
  exist yet (artifact, issue field value, issue suggestion), are in
  public preview, or have long query lists I didn't have time to check
  closely. `issues/get-parent` would be easy to implement next.
* **No conversion of nested types** (see question 1).
* **Tests weren't run** (as instructed). The plumbing test's
  "Ghojo methods" subtest loads `Ghojo::Porcelain::Issues` first, and
  the live subtests rely on `Ghojo->new` loading it. Both need
  `Ghojo::Porcelain` and the new `Ghojo.pm`, which come with the merge.
* **Label.pm left as is**, as instructed. Suggested changes:
  * `archived_by` is documented as a `Ghojo::Type::User`, but Label has
    no `_user_fields`, so it stays a hash. Add
    `sub _user_fields ( $class ) { qw(archived_by) }`.
  * It still has a `__DATA__` section; the rules say to drop it.
  * Its nine fields match the `label` schema exactly. A label inside an
    issue's `labels` list has a smaller shape (no `archived_at`).
  * Maybe make `color` a `Ghojo::Type::Value::Color`, if that's what
    Value::Color is for.

## 3. Changes I'd want in shared files

* **`lib-v2/Ghojo/Plumbing.pm`:** add `Issues` to the section list
  that `Ghojo::Plumbing->sections` returns, and
  `=item * L<Ghojo::Plumbing::Issues>` to SEE ALSO. Ghojo's methods
  for these operations come from `Ghojo::Porcelain::Issues`, not from
  the section list.
* **`lib-v2/Ghojo/Engine.pm`** (beyond the known limit on list
  responses):
  * Done at the owner's request: `request_p` now puts arguments named
    by the endpoint's `in => 'query'` parameters into the URL's query
    string, and sends the `in => 'body'` ones as a JSON object. With no
    body arguments, it sends no body.
  * Also done at the owner's request: a missing required query or body
    argument, such as `title` for `issues/create`, is a `Validation`
    failure and nothing is sent. An argument given as `undef` counts as
    present, since GitHub uses `null` to clear a field (`milestone`
    on `issues/update`).
  * `returns => undef` with a 204: `_result` calls `$res->json` and
    returns a `Mismatch` failure. It needs a body-less success, like the
    304 case.
  * `returns => 'boolean'`: the two "check if a user can be assigned"
    operations answer 204 for yes and 404 for no. The engine needs to
    turn those into a true or false success instead of a `Mismatch` and
    a `NotFound`.
* **`lib-v2/Ghojo/Type/Base.pm`:** the nested-type mechanism from
  question 1.
* **`lib-v2/Ghojo.pm`:** the POD below.

## 4. POD to add

### Ghojo.pm, under "Plumbing methods"

```pod
=item * issues_add_assignees( owner => OWNER, repo => REPO, issue_number => NUMBER, assignees => ARRAY_REF )

=item * issues_add_assignees_p( owner => OWNER, repo => REPO, issue_number => NUMBER, assignees => ARRAY_REF )

Add the people in ARRAY_REF to the issue's assignees, and get the issue
back as a L<Ghojo::Type::Repository::Issue>. See
L<Ghojo::Plumbing::Issues>.

=item * issues_add_labels( owner => OWNER, repo => REPO, issue_number => NUMBER, labels => ARRAY_REF )

=item * issues_add_labels_p( owner => OWNER, repo => REPO, issue_number => NUMBER, labels => ARRAY_REF )

Add the labels in ARRAY_REF to the issue, and get every label now on
the issue, each a L<Ghojo::Type::Repository::Label>. See
L<Ghojo::Plumbing::Issues>.

=item * issues_check_user_can_be_assigned( owner => OWNER, repo => REPO, assignee => LOGIN )

=item * issues_check_user_can_be_assigned_p( owner => OWNER, repo => REPO, assignee => LOGIN )

Find out whether LOGIN can be assigned to the repository's issues. See
L<Ghojo::Plumbing::Issues>.

=item * issues_check_user_can_be_assigned_to_issue( owner => OWNER, repo => REPO, issue_number => NUMBER, assignee => LOGIN )

=item * issues_check_user_can_be_assigned_to_issue_p( owner => OWNER, repo => REPO, issue_number => NUMBER, assignee => LOGIN )

Find out whether LOGIN can be assigned to the issue. See
L<Ghojo::Plumbing::Issues>.

=item * issues_create( owner => OWNER, repo => REPO, title => TITLE, ... )

=item * issues_create_p( owner => OWNER, repo => REPO, title => TITLE, ... )

Open an issue, and get it back as a L<Ghojo::Type::Repository::Issue>.
It can also take C<body>, C<labels>, C<assignees>, C<milestone>, and
the other fields in L<Ghojo::Plumbing::Issues>.

=item * issues_create_comment( owner => OWNER, repo => REPO, issue_number => NUMBER, body => TEXT )

=item * issues_create_comment_p( owner => OWNER, repo => REPO, issue_number => NUMBER, body => TEXT )

Comment on the issue, and get the comment back as a
L<Ghojo::Type::Repository::Issue::Comment>. See
L<Ghojo::Plumbing::Issues>.

=item * issues_create_label( owner => OWNER, repo => REPO, name => NAME, color => COLOR, description => TEXT )

=item * issues_create_label_p( owner => OWNER, repo => REPO, name => NAME, color => COLOR, description => TEXT )

Create a label in the repository, and get it back as a
L<Ghojo::Type::Repository::Label>. C<color> and C<description> are
optional. See L<Ghojo::Plumbing::Issues>.

=item * issues_create_milestone( owner => OWNER, repo => REPO, title => TITLE, ... )

=item * issues_create_milestone_p( owner => OWNER, repo => REPO, title => TITLE, ... )

Create a milestone, and get it back as a
L<Ghojo::Type::Repository::Milestone>. It can also take C<state>,
C<description>, and C<due_on>. See L<Ghojo::Plumbing::Issues>.

=item * issues_delete_comment( owner => OWNER, repo => REPO, comment_id => ID )

=item * issues_delete_comment_p( owner => OWNER, repo => REPO, comment_id => ID )

Delete an issue comment. See L<Ghojo::Plumbing::Issues>.

=item * issues_delete_label( owner => OWNER, repo => REPO, name => NAME )

=item * issues_delete_label_p( owner => OWNER, repo => REPO, name => NAME )

Delete a label from the repository. See L<Ghojo::Plumbing::Issues>.

=item * issues_delete_milestone( owner => OWNER, repo => REPO, milestone_number => NUMBER )

=item * issues_delete_milestone_p( owner => OWNER, repo => REPO, milestone_number => NUMBER )

Delete a milestone. See L<Ghojo::Plumbing::Issues>.

=item * issues_get( owner => OWNER, repo => REPO, issue_number => NUMBER )

=item * issues_get_p( owner => OWNER, repo => REPO, issue_number => NUMBER )

Get an issue, as a L<Ghojo::Type::Repository::Issue>. See
L<Ghojo::Plumbing::Issues>.

=item * issues_get_comment( owner => OWNER, repo => REPO, comment_id => ID )

=item * issues_get_comment_p( owner => OWNER, repo => REPO, comment_id => ID )

Get an issue comment, as a L<Ghojo::Type::Repository::Issue::Comment>.
See L<Ghojo::Plumbing::Issues>.

=item * issues_get_event( owner => OWNER, repo => REPO, event_id => ID )

=item * issues_get_event_p( owner => OWNER, repo => REPO, event_id => ID )

Get an issue event, as a L<Ghojo::Type::Repository::Issue::Event>. See
L<Ghojo::Plumbing::Issues>.

=item * issues_get_label( owner => OWNER, repo => REPO, name => NAME )

=item * issues_get_label_p( owner => OWNER, repo => REPO, name => NAME )

Get a label, as a L<Ghojo::Type::Repository::Label>. See
L<Ghojo::Plumbing::Issues>.

=item * issues_get_milestone( owner => OWNER, repo => REPO, milestone_number => NUMBER )

=item * issues_get_milestone_p( owner => OWNER, repo => REPO, milestone_number => NUMBER )

Get a milestone, as a L<Ghojo::Type::Repository::Milestone>. See
L<Ghojo::Plumbing::Issues>.

=item * issues_list_assignees( owner => OWNER, repo => REPO )

=item * issues_list_assignees_p( owner => OWNER, repo => REPO )

List the people who can be assigned to the repository's issues, each a
L<Ghojo::Type::User>. See L<Ghojo::Plumbing::Issues>.

=item * issues_list_comments( owner => OWNER, repo => REPO, issue_number => NUMBER )

=item * issues_list_comments_p( owner => OWNER, repo => REPO, issue_number => NUMBER )

List the issue's comments, each a
L<Ghojo::Type::Repository::Issue::Comment>. See
L<Ghojo::Plumbing::Issues>.

=item * issues_list_comments_for_repo( owner => OWNER, repo => REPO )

=item * issues_list_comments_for_repo_p( owner => OWNER, repo => REPO )

List the comments on all of the repository's issues, each a
L<Ghojo::Type::Repository::Issue::Comment>. See
L<Ghojo::Plumbing::Issues>.

=item * issues_list_events( owner => OWNER, repo => REPO, issue_number => NUMBER )

=item * issues_list_events_p( owner => OWNER, repo => REPO, issue_number => NUMBER )

List the issue's events, each a
L<Ghojo::Type::Repository::Issue::Event>. See
L<Ghojo::Plumbing::Issues>.

=item * issues_list_events_for_repo( owner => OWNER, repo => REPO )

=item * issues_list_events_for_repo_p( owner => OWNER, repo => REPO )

List the events on all of the repository's issues, each a
L<Ghojo::Type::Repository::Issue::Event>. See
L<Ghojo::Plumbing::Issues>.

=item * issues_list_events_for_timeline( owner => OWNER, repo => REPO, issue_number => NUMBER )

=item * issues_list_events_for_timeline_p( owner => OWNER, repo => REPO, issue_number => NUMBER )

List the issue's timeline, each entry a
L<Ghojo::Type::Repository::Issue::TimelineEvent>. See
L<Ghojo::Plumbing::Issues>.

=item * issues_list_for_repo( owner => OWNER, repo => REPO )

=item * issues_list_for_repo_p( owner => OWNER, repo => REPO )

List the repository's issues and pull requests, each a
L<Ghojo::Type::Repository::Issue>. See L<Ghojo::Plumbing::Issues>.

=item * issues_list_labels_for_milestone( owner => OWNER, repo => REPO, milestone_number => NUMBER )

=item * issues_list_labels_for_milestone_p( owner => OWNER, repo => REPO, milestone_number => NUMBER )

List the labels on the milestone's issues, each a
L<Ghojo::Type::Repository::Label>. See L<Ghojo::Plumbing::Issues>.

=item * issues_list_labels_for_repo( owner => OWNER, repo => REPO )

=item * issues_list_labels_for_repo_p( owner => OWNER, repo => REPO )

List the repository's labels, each a L<Ghojo::Type::Repository::Label>.
See L<Ghojo::Plumbing::Issues>.

=item * issues_list_labels_on_issue( owner => OWNER, repo => REPO, issue_number => NUMBER )

=item * issues_list_labels_on_issue_p( owner => OWNER, repo => REPO, issue_number => NUMBER )

List the issue's labels, each a L<Ghojo::Type::Repository::Label>. See
L<Ghojo::Plumbing::Issues>.

=item * issues_list_milestones( owner => OWNER, repo => REPO )

=item * issues_list_milestones_p( owner => OWNER, repo => REPO )

List the repository's milestones, each a
L<Ghojo::Type::Repository::Milestone>. See L<Ghojo::Plumbing::Issues>.

=item * issues_lock( owner => OWNER, repo => REPO, issue_number => NUMBER, lock_reason => REASON )

=item * issues_lock_p( owner => OWNER, repo => REPO, issue_number => NUMBER, lock_reason => REASON )

Lock the issue's conversation. C<lock_reason> is optional. See
L<Ghojo::Plumbing::Issues>.

=item * issues_pin_comment( owner => OWNER, repo => REPO, comment_id => ID )

=item * issues_pin_comment_p( owner => OWNER, repo => REPO, comment_id => ID )

Pin a comment to its issue, and get the comment back as a
L<Ghojo::Type::Repository::Issue::Comment>. See
L<Ghojo::Plumbing::Issues>.

=item * issues_remove_all_labels( owner => OWNER, repo => REPO, issue_number => NUMBER )

=item * issues_remove_all_labels_p( owner => OWNER, repo => REPO, issue_number => NUMBER )

Take every label off the issue. See L<Ghojo::Plumbing::Issues>.

=item * issues_remove_assignees( owner => OWNER, repo => REPO, issue_number => NUMBER, assignees => ARRAY_REF )

=item * issues_remove_assignees_p( owner => OWNER, repo => REPO, issue_number => NUMBER, assignees => ARRAY_REF )

Take the people in ARRAY_REF off the issue's assignees, and get the
issue back as a L<Ghojo::Type::Repository::Issue>. See
L<Ghojo::Plumbing::Issues>.

=item * issues_remove_label( owner => OWNER, repo => REPO, issue_number => NUMBER, name => NAME )

=item * issues_remove_label_p( owner => OWNER, repo => REPO, issue_number => NUMBER, name => NAME )

Take one label off the issue, and get the labels left on it, each a
L<Ghojo::Type::Repository::Label>. See L<Ghojo::Plumbing::Issues>.

=item * issues_set_labels( owner => OWNER, repo => REPO, issue_number => NUMBER, labels => ARRAY_REF )

=item * issues_set_labels_p( owner => OWNER, repo => REPO, issue_number => NUMBER, labels => ARRAY_REF )

Replace the issue's labels with the ones in ARRAY_REF, and get them
back, each a L<Ghojo::Type::Repository::Label>. See
L<Ghojo::Plumbing::Issues>.

=item * issues_unlock( owner => OWNER, repo => REPO, issue_number => NUMBER )

=item * issues_unlock_p( owner => OWNER, repo => REPO, issue_number => NUMBER )

Unlock the issue's conversation. See L<Ghojo::Plumbing::Issues>.

=item * issues_unpin_comment( owner => OWNER, repo => REPO, comment_id => ID )

=item * issues_unpin_comment_p( owner => OWNER, repo => REPO, comment_id => ID )

Unpin a comment. See L<Ghojo::Plumbing::Issues>.

=item * issues_update( owner => OWNER, repo => REPO, issue_number => NUMBER, ... )

=item * issues_update_p( owner => OWNER, repo => REPO, issue_number => NUMBER, ... )

Change the issue's C<title>, C<body>, C<state>, C<labels>,
C<assignees>, C<milestone>, or the other fields in
L<Ghojo::Plumbing::Issues>, and get the issue back as a
L<Ghojo::Type::Repository::Issue>.

=item * issues_update_comment( owner => OWNER, repo => REPO, comment_id => ID, body => TEXT )

=item * issues_update_comment_p( owner => OWNER, repo => REPO, comment_id => ID, body => TEXT )

Replace a comment's text, and get the comment back as a
L<Ghojo::Type::Repository::Issue::Comment>. See
L<Ghojo::Plumbing::Issues>.

=item * issues_update_label( owner => OWNER, repo => REPO, name => NAME, ... )

=item * issues_update_label_p( owner => OWNER, repo => REPO, name => NAME, ... )

Change the label's C<new_name>, C<color>, C<description>, or whether
it is C<archived>, and get it back as a
L<Ghojo::Type::Repository::Label>. See L<Ghojo::Plumbing::Issues>.

=item * issues_update_milestone( owner => OWNER, repo => REPO, milestone_number => NUMBER, ... )

=item * issues_update_milestone_p( owner => OWNER, repo => REPO, milestone_number => NUMBER, ... )

Change the milestone's C<title>, C<state>, C<description>, or
C<due_on>, and get it back as a L<Ghojo::Type::Repository::Milestone>.
See L<Ghojo::Plumbing::Issues>.
```

Under "Stubs", add the 27 stub methods, each as `issues_<name>` and
`issues_<name>_p` (with `/` and `-` turned into `_`), and add
`L<Ghojo::Plumbing::Issues>` to the paragraph that says where to look.

### Ghojo::Plumbing

Add `Issues` to the section list behind `Ghojo::Plumbing->sections`,
and this to SEE ALSO:

```pod
=item * L<Ghojo::Plumbing::Issues>
```

## 5. Files

Created:

* `lib-v2/Ghojo/Plumbing/Issues.pm`: all 66 `issues` operations, 39
  implemented and 27 stubs
* `lib-v2/Ghojo/Porcelain/Issues.pm`: installs a Ghojo method and a
  `_p` twin for each of those operations
* `t-v2/plumbing/issues.t`
* `t-v2/types/repository/issue.t`
* `t-v2/types/repository/milestone.t`
* `t-v2/types/repository/issue/comment.t`
* `t-v2/types/repository/issue/event.t`
* `t-v2/types/repository/issue/timeline_event.t`
* `docs/superpowers/questions/issues.md` (this file)

Changed (stubs filled out):

* `lib-v2/Ghojo/Type/Repository/Issue.pm` (also accepts `suggestions`
  now)
* `lib-v2/Ghojo/Type/Repository/Milestone.pm`
* `lib-v2/Ghojo/Type/Repository/Issue/Comment.pm`
* `lib-v2/Ghojo/Type/Repository/Issue/Event.pm`
* `lib-v2/Ghojo/Type/Repository/Issue/TimelineEvent.pm`

Not changed: `lib-v2/Ghojo/Type/Repository/Label.pm` (suggestions in
section 2).
