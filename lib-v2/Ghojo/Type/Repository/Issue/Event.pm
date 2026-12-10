package Ghojo::Type::Repository::Issue::Event;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		actor
		assignee
		assigner
		author_association
		blocked_by
		blocking
		commit_id
		commit_url
		created_at
		dismissed_review
		event
		id
		intent
		issue
		issue_type
		label
		lock_reason
		milestone
		node_id
		parent_issue
		performed_via_github_app
		prev_issue_type
		project_card
		rename
		requested_reviewer
		requested_team
		review_requester
		sub_issue
		url
		);
	}

sub _user_fields ( $class ) {
	qw(actor assignee assigner requested_reviewer review_requester)
	}

sub _datetime_fields ( $class ) { qw(created_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Issue::Event - something that happened to an issue

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Issue::Event;

	my $event = Ghojo::Type::Repository::Issue::Event->new( {
		id         => 1,
		event      => 'closed',
		created_at => '2011-04-14T16:00:49Z',
		} );

	say $event->event;  # closed

=head1 DESCRIPTION

This represents an issue event, a record of something that happened to
an issue or pull request, such as someone closing it, labeling it,
assigning it, or renaming it. C<event> says what happened, and which
other fields have values depends on it. A C<labeled> event has
C<label>, an C<assigned> event has C<assignee> and C<assigner>, a
C<renamed> event has C<rename>, and so on.

Events come from the C</repos/{owner}/{repo}/issues/events> endpoints,
which list a repository's issue events and get one event, and from
C</repos/{owner}/{repo}/issues/{issue_number}/events>, which lists one
issue's events. Only the repository endpoints send C<issue>.

It comes from these API schemas:

=over 4

=item * C<issue-event>

=item * C<issue-event-for-issue>

=back

=over 4

=item * new( HASH_REF )

Create a new event from HASH_REF, an issue event as GitHub sends it. It
warns about each key that is not an event field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * actor

A L<Ghojo::Type::User>. The person who did what the event records.

=item * assignee

A L<Ghojo::Type::User>. For an C<assigned> or C<unassigned> event, the
person assigned or unassigned.

=item * assigner

A L<Ghojo::Type::User>. For an C<assigned> or C<unassigned> event, the
person who made the change.

=item * author_association

A string. How the actor is related to the repository: one of
C<COLLABORATOR>, C<CONTRIBUTOR>, C<FIRST_TIMER>,
C<FIRST_TIME_CONTRIBUTOR>, C<MANNEQUIN>, C<MEMBER>, C<NONE>, or
C<OWNER>.

=item * blocked_by

A hash, for an event that adds or removes a blocking issue, the issue
that blocks this one: its C<number>, C<title>, C<state>,
C<state_reason>, and C<repository>.

=item * blocking

A hash, for an event that adds or removes an issue this one blocks,
that issue, with the same keys as C<blocked_by>.

=item * commit_id

A string. The SHA of the commit the event refers to, such as the
commit that closed the issue, or C<undef>.

=item * commit_url

A string. The API URL for that commit, or C<undef>.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the event happened.

=item * dismissed_review

A hash, for a C<review_dismissed> event: the review's C<state>,
C<review_id>, C<dismissal_message>, and C<dismissal_commit_id>.

=item * event

A string. What happened, such as C<closed>, C<reopened>, C<labeled>,
C<assigned>, C<milestoned>, C<renamed>, C<locked>, or
C<referenced>.

=item * id

An integer. GitHub's unique identifier for the event. The endpoint
that gets one event uses it to name the event.

=item * intent

A hash with the C<rationale> and C<confidence> of the agent that made
the change, or C<undef>. GitHub sends it only when the repository uses
issue suggestions.

=item * issue

A hash with the fields of a L<Ghojo::Type::Repository::Issue>, the
issue the event happened to. Only the repository endpoints send it.

=item * issue_type

A hash, for an event that sets or changes the issue's type, the new
type: its C<id>, C<name>, and C<color>.

=item * label

A hash, for a C<labeled> or C<unlabeled> event, the label's C<name>
and C<color>.

=item * lock_reason

A string. For a C<locked> event, why the conversation was locked, or
C<undef>.

=item * milestone

A hash, for a C<milestoned> or C<demilestoned> event, with the
milestone's C<title>.

=item * node_id

A string. GitHub's GraphQL identifier for the event.

=item * parent_issue

A hash, for an event that adds or removes the issue's parent, the
parent issue, with the same keys as C<blocked_by>.

=item * performed_via_github_app

A hash with the fields of a L<Ghojo::Type::App>, the GitHub App that
made the change, or C<undef>.

=item * prev_issue_type

A hash, for an event that changes or removes the issue's type, the
earlier type, with the same keys as C<issue_type>.

=item * project_card

A hash, for a classic project event, the card's C<id>, C<url>,
C<project_id>, C<project_url>, C<column_name>, and
C<previous_column_name>.

=item * rename

A hash, for a C<renamed> event, with the title it changed C<from> and
C<to>.

=item * requested_reviewer

A L<Ghojo::Type::User>. For a C<review_requested> or
C<review_request_removed> event, the person asked to review.

=item * requested_team

A hash with the fields of a L<Ghojo::Type::Organization::Team>. For a
review request event, the team asked to review.

=item * review_requester

A L<Ghojo::Type::User>. For a review request event, the person who
asked for the review.

=item * sub_issue

A hash, for an event that adds or removes a sub-issue, the sub-issue,
with the same keys as C<blocked_by>.

=item * url

A URL. The API URL for the event.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::User>

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * Issue event types

L<https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2026-03-10>

=item * The REST endpoints for issue events

L<https://docs.github.com/en/rest/issues/events?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<issue-event> and C<issue-event-for-issue> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

L<https://github.com/github/rest-api-description>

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
