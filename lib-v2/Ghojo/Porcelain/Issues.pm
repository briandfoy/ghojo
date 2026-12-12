package Ghojo::Porcelain::Issues;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Issues' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Issues - the friendly layer for issues

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for issues: the work that takes
several of the operations in L<Ghojo::Plumbing::Issues>. L<Ghojo> loads
it. It gives Ghojo a method for each operation in
L<Ghojo::Plumbing::Issues>, and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<issues_get_p>. The twin takes the same arguments and returns a
L<Mojo::Promise> that resolves to the same result. Every method returns
a result; see L<Ghojo::Engine> for the errors a result can have.

=head2 Methods

=over 4

=item * issues_add_assignees( owner => OWNER, repo => REPO, issue_number => NUMBER [, assignees => ARRAY_REF ] )

Add the people in ARRAY_REF to the issue's assignees, and get the issue
as a L<Ghojo::Type::Repository::Issue>.

=item * issues_add_blocked_by_dependency( owner => OWNER, repo => REPO, issue_number => NUMBER, issue_id => ID )

Mark the issue as blocked by the issue whose id is ID, and get the
blocked issue as a L<Ghojo::Type::Repository::Issue>.

=item * issues_add_issue_field_values( owner => OWNER, repo => REPO, issue_number => NUMBER [, issue_field_values => ARRAY_REF ] )

Add the field values in ARRAY_REF to the issue, and get every field
value now on the issue, as a list of
L<Ghojo::Type::Repository::Issue::FieldValue> objects. An empty
ARRAY_REF clears the issue's field values.

=item * issues_add_labels( owner => OWNER, repo => REPO, issue_number => NUMBER [, labels => ARRAY_REF ] )

Add the labels in ARRAY_REF to the issue, and get every label now on
the issue, as a list of L<Ghojo::Type::Repository::Label> objects.

=item * issues_add_relates_to( owner => OWNER, repo => REPO, issue_number => NUMBER, issue_id => ID )

Mark the issue whose id is ID as related to the issue, and get the
issue as a L<Ghojo::Type::Repository::Issue>.

=item * issues_add_sub_issue( owner => OWNER, repo => REPO, issue_number => NUMBER, sub_issue_id => ID [, replace_parent => BOOLEAN ] )

Make the issue whose id is ID a sub-issue of the issue, and get the
parent issue as a L<Ghojo::Type::Repository::Issue>. With a true
C<replace_parent>, the sub-issue leaves the parent it had.

=item * issues_approve_suggestion( owner => OWNER, repo => REPO, issue_number => NUMBER, suggestion_id => ID )

Approve a suggestion on the issue, which makes the change it suggests,
and get the suggestion as a
L<Ghojo::Type::Repository::Issue::Suggestion>.

=item * issues_create( owner => OWNER, repo => REPO, title => TITLE [, body => TEXT, ... ] )

Open an issue, and get it as a L<Ghojo::Type::Repository::Issue>. It
can also take C<body>, C<status>, C<milestone>, C<labels>,
C<assignees>, C<issue_field_values>, C<type>, and C<parent_issue_id>.

=item * issues_create_comment( owner => OWNER, repo => REPO, issue_number => NUMBER, body => TEXT )

Comment on the issue, and get the comment as a
L<Ghojo::Type::Repository::Issue::Comment>.

=item * issues_create_issue_artifact( owner => OWNER, repo => REPO, issue_number => NUMBER, name => NAME, body => TEXT [, type => TYPE ] )

Create an artifact on the issue, and get it as a
L<Ghojo::Type::Repository::Issue::Artifact>.

=item * issues_create_label( owner => OWNER, repo => REPO, name => NAME [, color => COLOR, description => TEXT ] )

Create a label in the repository, and get it as a
L<Ghojo::Type::Repository::Label>.

=item * issues_create_milestone( owner => OWNER, repo => REPO, title => TITLE [, state => STATE, description => TEXT, due_on => TIMESTAMP ] )

Create a milestone in the repository, and get it as a
L<Ghojo::Type::Repository::Milestone>.

=item * issues_dismiss_suggestion( owner => OWNER, repo => REPO, issue_number => NUMBER, suggestion_id => ID )

Dismiss a suggestion on the issue without making the change it
suggests, and get the suggestion as a
L<Ghojo::Type::Repository::Issue::Suggestion>.

=item * issues_get( owner => OWNER, repo => REPO, issue_number => NUMBER )

Get the issue, as a L<Ghojo::Type::Repository::Issue>.

=item * issues_get_comment( owner => OWNER, repo => REPO, comment_id => ID )

Get an issue comment, as a L<Ghojo::Type::Repository::Issue::Comment>.

=item * issues_get_event( owner => OWNER, repo => REPO, event_id => ID )

Get an issue event, as a L<Ghojo::Type::Repository::Issue::Event>.

=item * issues_get_label( owner => OWNER, repo => REPO, name => NAME )

Get the repository's label NAME, as a L<Ghojo::Type::Repository::Label>.

=item * issues_get_milestone( owner => OWNER, repo => REPO, milestone_number => NUMBER )

Get a milestone, as a L<Ghojo::Type::Repository::Milestone>.

=item * issues_get_parent( owner => OWNER, repo => REPO, issue_number => NUMBER )

Get the parent of the sub-issue, as a
L<Ghojo::Type::Repository::Issue>.

=item * issues_list_assignees( owner => OWNER, repo => REPO [, per_page => COUNT, page => PAGE ] )

Get the people who can be assigned to the repository's issues, as a
list of L<Ghojo::Type::User> objects.

=item * issues_list_comments( owner => OWNER, repo => REPO, issue_number => NUMBER [, since => TIMESTAMP, per_page => COUNT, page => PAGE ] )

Get the issue's comments, as a list of
L<Ghojo::Type::Repository::Issue::Comment> objects.

=item * issues_list_comments_for_repo( owner => OWNER, repo => REPO [, sort => SORT, direction => DIRECTION, since => TIMESTAMP, per_page => COUNT, page => PAGE ] )

Get the comments on all of the repository's issues, as a list of
L<Ghojo::Type::Repository::Issue::Comment> objects.

=item * issues_list_events( owner => OWNER, repo => REPO, issue_number => NUMBER [, per_page => COUNT, page => PAGE ] )

Get the issue's events, as a list of
L<Ghojo::Type::Repository::Issue::Event> objects.

=item * issues_list_events_for_repo( owner => OWNER, repo => REPO [, per_page => COUNT, page => PAGE ] )

Get the events on all of the repository's issues, as a list of
L<Ghojo::Type::Repository::Issue::Event> objects.

=item * issues_list_events_for_timeline( owner => OWNER, repo => REPO, issue_number => NUMBER [, exclude => EXCLUDE, per_page => COUNT, page => PAGE ] )

Get the issue's timeline, as a list of
L<Ghojo::Type::Repository::Issue::TimelineEvent> objects.

=item * issues_list_for_repo( owner => OWNER, repo => REPO [, state => STATE, ... ] )

Get the repository's issues and pull requests, as a list of
L<Ghojo::Type::Repository::Issue> objects. It can also take
C<milestone>, C<state>, C<assignee>, C<type>, C<creator>,
C<mentioned>, C<issue_field_values>, C<labels>, C<sort>,
C<direction>, C<since>, C<per_page>, and C<page>.

=item * issues_list_labels_for_milestone( owner => OWNER, repo => REPO, milestone_number => NUMBER [, per_page => COUNT, page => PAGE ] )

Get the labels on the milestone's issues, as a list of
L<Ghojo::Type::Repository::Label> objects.

=item * issues_list_labels_for_repo( owner => OWNER, repo => REPO [, per_page => COUNT, page => PAGE ] )

Get the repository's labels, as a list of
L<Ghojo::Type::Repository::Label> objects.

=item * issues_list_labels_on_issue( owner => OWNER, repo => REPO, issue_number => NUMBER [, per_page => COUNT, page => PAGE ] )

Get the issue's labels, as a list of L<Ghojo::Type::Repository::Label>
objects.

=item * issues_list_milestones( owner => OWNER, repo => REPO [, state => STATE, sort => SORT, direction => DIRECTION, per_page => COUNT, page => PAGE ] )

Get the repository's milestones, as a list of
L<Ghojo::Type::Repository::Milestone> objects.

=item * issues_pin_comment( owner => OWNER, repo => REPO, comment_id => ID )

Pin a comment to its issue, and get the comment as a
L<Ghojo::Type::Repository::Issue::Comment>.

=item * issues_remove_assignees( owner => OWNER, repo => REPO, issue_number => NUMBER [, assignees => ARRAY_REF ] )

Take the people in ARRAY_REF off the issue's assignees, and get the
issue as a L<Ghojo::Type::Repository::Issue>.

=item * issues_remove_dependency_blocked_by( owner => OWNER, repo => REPO, issue_number => NUMBER, issue_id => ID )

Stop the issue from being blocked by the issue with id ID, and get the
issue that was blocked as a L<Ghojo::Type::Repository::Issue>.

=item * issues_remove_label( owner => OWNER, repo => REPO, issue_number => NUMBER, name => NAME )

Take the label NAME off the issue, and get the labels left on it, as a
list of L<Ghojo::Type::Repository::Label> objects.

=item * issues_remove_relates_to( owner => OWNER, repo => REPO, issue_number => NUMBER, issue_id => ID )

Remove the issue with id ID from the issue's related issues, and get
the issue as a L<Ghojo::Type::Repository::Issue>.

=item * issues_remove_sub_issue( owner => OWNER, repo => REPO, issue_number => NUMBER, sub_issue_id => ID )

Remove the sub-issue with id ID from the issue, and get the parent
issue as a L<Ghojo::Type::Repository::Issue>.

=item * issues_reprioritize_sub_issue( owner => OWNER, repo => REPO, issue_number => NUMBER, sub_issue_id => ID [, after_id => ID, before_id => ID ] )

Change the order of an issue's sub-issues, and get the parent issue as
a L<Ghojo::Type::Repository::Issue>.

=item * issues_set_issue_field_values( owner => OWNER, repo => REPO, issue_number => NUMBER [, issue_field_values => ARRAY_REF ] )

Replace the issue's field values with the ones in ARRAY_REF, and get
every field value now on the issue, as a list of
L<Ghojo::Type::Repository::Issue::FieldValue> objects.

=item * issues_set_labels( owner => OWNER, repo => REPO, issue_number => NUMBER [, labels => ARRAY_REF ] )

Replace the issue's labels with the ones in ARRAY_REF, and get them as
a list of L<Ghojo::Type::Repository::Label> objects.

=item * issues_update( owner => OWNER, repo => REPO, issue_number => NUMBER, title => TITLE, state => STATE, ... )

Update any of the issue's C<title>, C<body>, C<state>, C<status>,
C<state_reason>, C<duplicate_issue_id>, C<milestone>, C<labels>,
C<assignees>, C<issue_field_values>, and C<type>, and get the updated
L<Ghojo::Type::Repository::Issue>.

=item * issues_update_comment( owner => OWNER, repo => REPO, comment_id => ID, body => TEXT )

Replace an issue comment's text, and get the comment as a
L<Ghojo::Type::Repository::Issue::Comment>.

=item * issues_update_issue_artifact( owner => OWNER, repo => REPO, issue_number => NUMBER, artifact_number => NUMBER [, name => NAME, body => TEXT ] )

Update an artifact on an issue, giving at least one of C<name> and
C<body>, and get the updated
L<Ghojo::Type::Repository::Issue::Artifact>.

=item * issues_update_label( owner => OWNER, repo => REPO, name => NAME, new_name => NAME, color => COLOR, ... )

Update any of the label's C<new_name>, C<color>, C<description>, and
C<archived>, and get the updated L<Ghojo::Type::Repository::Label>.

=item * issues_update_milestone( owner => OWNER, repo => REPO, milestone_number => NUMBER, title => TITLE, state => STATE, ... )

Update any of the milestone's C<title>, C<state>, C<description>, and
C<due_on>, and get the updated L<Ghojo::Type::Repository::Milestone>.

=item * issues_delete_comment( owner => OWNER, repo => REPO, comment_id => ID )

Delete an issue comment. This response returns no message body.

=item * issues_delete_issue_artifact( owner => OWNER, repo => REPO, issue_number => NUMBER, artifact_number => NUMBER )

Delete an artifact from an issue. This response returns no message
body.

=item * issues_delete_issue_field_value( owner => OWNER, repo => REPO, issue_number => NUMBER, issue_field_id => ID )

Delete an issue field value from an issue. This response returns no
message body.

=item * issues_delete_label( owner => OWNER, repo => REPO, name => NAME )

Delete the repository's label NAME. This response returns no message
body.

=item * issues_delete_milestone( owner => OWNER, repo => REPO, milestone_number => NUMBER )

Delete a milestone. This response returns no message body.

=item * issues_lock( owner => OWNER, repo => REPO, issue_number => NUMBER [, lock_reason => REASON ] )

Lock the issue's conversation. This response returns no message body.

=item * issues_remove_all_labels( owner => OWNER, repo => REPO, issue_number => NUMBER )

Take every label off the issue. This response returns no message body.

=item * issues_unlock( owner => OWNER, repo => REPO, issue_number => NUMBER )

Unlock the issue's conversation. This response returns no message
body.

=item * issues_unpin_comment( owner => OWNER, repo => REPO, comment_id => ID )

Unpin a comment from its issue. This response returns no message body.

=back

Each of these answers yes or no. A success holds true for yes and false
for no.

=over 4

=item * issues_check_user_can_be_assigned( owner => OWNER, repo => REPO, assignee => LOGIN )

Whether LOGIN can be assigned to the repository's issues.

=item * issues_check_user_can_be_assigned_to_issue( owner => OWNER, repo => REPO, issue_number => NUMBER, assignee => LOGIN )

Whether LOGIN can be assigned to the issue.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * issues_get_issue_artifact( owner => OWNER, repo => REPO, issue_number => NUMBER, artifact_number => NUMBER [, per_page => COUNT, page => PAGE ] )

Get an artifact on an issue.

=item * issues_list( [ filter => FILTER, state => STATE, labels => LABELS, sort => SORT, direction => DIRECTION, since => TIMESTAMP, collab => BOOLEAN, orgs => BOOLEAN, owned => BOOLEAN, pulls => BOOLEAN, per_page => COUNT, page => PAGE ] )

List the issues assigned to the token user.

=item * issues_list_dependencies_blocked_by( owner => OWNER, repo => REPO, issue_number => NUMBER [, per_page => COUNT, page => PAGE ] )

List the issues an issue is blocked by.

=item * issues_list_dependencies_blocking( owner => OWNER, repo => REPO, issue_number => NUMBER [, per_page => COUNT, page => PAGE ] )

List the issues an issue is blocking.

=item * issues_list_for_authenticated_user( [ filter => FILTER, state => STATE, labels => LABELS, sort => SORT, direction => DIRECTION, since => TIMESTAMP, per_page => COUNT, page => PAGE ] )

List the issues in the token user's repositories that are assigned to
the token user.

=item * issues_list_for_org( org => ORG [, filter => FILTER, state => STATE, labels => LABELS, type => TYPE, sort => SORT, direction => DIRECTION, since => TIMESTAMP, per_page => COUNT, page => PAGE ] )

List an organization's issues that are assigned to the token user.

=item * issues_list_issue_artifacts( owner => OWNER, repo => REPO, issue_number => NUMBER [, type => TYPE, per_page => COUNT, page => PAGE ] )

List an issue's artifacts.

=item * issues_list_issue_field_values_for_issue( owner => OWNER, repo => REPO, issue_number => NUMBER [, per_page => COUNT, page => PAGE ] )

List an issue's issue field values.

=item * issues_list_relates_to( owner => OWNER, repo => REPO, issue_number => NUMBER [, per_page => COUNT, page => PAGE ] )

List the issues related to an issue.

=item * issues_list_sub_issues( owner => OWNER, repo => REPO, issue_number => NUMBER [, per_page => COUNT, page => PAGE ] )

List an issue's sub-issues.

=item * issues_list_suggestions( owner => OWNER, repo => REPO, issue_number => NUMBER [, state => STATE, action => ACTION, per_page => COUNT, page => PAGE ] )

List the suggestions on an issue.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Issues>

=back

=head1 SOURCE AVAILABILITY

This module is in Github:

	https://github.com/briandfoy/ghojo

=head1 AUTHOR

brian d foy, C<< <bdfoy@cpan.org> >>

=head1 COPYRIGHT AND LICENSE

Copyright © 2026, brian d foy <bdfoy@cpan.org>. All rights reserved.

This program is free software; you can redistribute it and/or modify
it under the Artistic License 2. A LICENSE file should have accompanied
this distribution.

=cut

__PACKAGE__
