package Ghojo::Type::Repository::Issue::TimelineEvent;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		_links
		actor
		assignee
		author
		author_association
		blocked_by
		blocking
		body
		body_html
		body_text
		comments
		commit_id
		commit_url
		committer
		created_at
		dismissed_review
		event
		html_url
		id
		intent
		issue_type
		issue_url
		label
		lock_reason
		message
		milestone
		minimized
		node_id
		parent_issue
		parents
		performed_via_github_app
		pin
		prev_issue_type
		project_card
		pull_request_url
		reactions
		rename
		requested_reviewer
		requested_team
		review_requester
		sha
		source
		state
		state_reason
		sub_issue
		submitted_at
		tree
		updated_at
		url
		user
		verification
		);
	}

sub _user_fields ( $class ) {
	qw(actor assignee requested_reviewer review_requester user)
	}

sub _datetime_fields ( $class ) { qw(created_at submitted_at updated_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Issue::TimelineEvent - an entry in an issue's timeline

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Issue::TimelineEvent;

	my $entry = Ghojo::Type::Repository::Issue::TimelineEvent->new( {
		event      => 'commented',
		body       => 'Me too',
		created_at => '2011-04-14T16:00:49Z',
		} );

	say $entry->event;  # commented

=head1 DESCRIPTION

This represents one entry in an issue's or pull request's timeline, the
whole history of the conversation in order. The timeline has every
L<Ghojo::Type::Repository::Issue::Event> kind of entry, such as
C<labeled> or C<closed>, and also the comments, commits, reviews, and
cross-references that the event endpoints leave out.

C<event> says what kind of entry it is, and which other fields have
values depends on it:

=over 4

=item * C<commented>

A comment, with the fields of a
L<Ghojo::Type::Repository::Issue::Comment>, such as C<body> and
C<user>.

=item * C<committed>

A commit pushed to a pull request, with C<sha>, C<message>, C<author>,
C<committer>, C<tree>, C<parents>, and C<verification>.

=item * C<reviewed>

A pull request review, with C<user>, C<body>, C<state>,
C<submitted_at>, and C<pull_request_url>.

=item * C<line-commented> and C<commit-commented>

Review comments on lines of code, with C<comments>, the list of those
comments.

=item * C<cross-referenced>

Another issue or pull request mentioned this one, with C<source>, which
holds that issue.

=item * Other events

Every other entry is an issue event with C<actor>, C<created_at>, and
the fields for its kind, as L<Ghojo::Type::Repository::Issue::Event>
describes.

=back

Entries come from the
C</repos/{owner}/{repo}/issues/{issue_number}/timeline> endpoint.

It comes from these API schemas:

=over 4

=item * C<timeline-issue-events>

=back

=over 4

=item * new( HASH_REF )

Create a new timeline entry from HASH_REF, an entry as GitHub sends it.
It warns about each key that is not a timeline field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * _links

A hash, for a review, of links to the review's C<html> page and its
C<pull_request>, each a hash with an C<href>.

=item * actor

A L<Ghojo::Type::User>. For an issue event, the person who did what the
event records.

=item * assignee

A L<Ghojo::Type::User>. For an C<assigned> or C<unassigned> entry, the
person assigned or unassigned.

=item * author

A hash, for a commit, with the commit author's C<name>, C<email>, and
C<date>.

=item * author_association

A string. How the author is related to the repository: one of
C<COLLABORATOR>, C<CONTRIBUTOR>, C<FIRST_TIMER>,
C<FIRST_TIME_CONTRIBUTOR>, C<MANNEQUIN>, C<MEMBER>, C<NONE>, or
C<OWNER>.

=item * blocked_by

A hash, for an entry that adds or removes a blocking issue, that issue,
as L<Ghojo::Type::Repository::Issue::Event> describes.

=item * blocking

A hash, for an entry that adds or removes an issue this one blocks,
that issue.

=item * body

A string. For a comment or a review, its text, as Markdown.

=item * body_html

A string. For a comment or a review, its text rendered as HTML. GitHub
sends it only when the request asks for the C<html> or C<full> media
type.

=item * body_text

A string. For a comment or a review, its text as plain text. GitHub
sends it only when the request asks for the C<text> or C<full> media
type.

=item * comments

A list of hashes, for a C<line-commented> or C<commit-commented> entry,
the review comments, each with the fields of a
L<Ghojo::Type::Repository::PullRequest::ReviewComment> or a
L<Ghojo::Type::Repository::Commit::Comment>.

=item * commit_id

A string. For an issue event or a review, the SHA of the commit it
refers to, or C<undef>.

=item * commit_url

A string. The API URL for that commit, or C<undef>.

=item * committer

A hash, for a commit, with the committer's C<name>, C<email>, and
C<date>.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the entry happened.

=item * dismissed_review

A hash, for a C<review_dismissed> entry: the review's C<state>,
C<review_id>, C<dismissal_message>, and C<dismissal_commit_id>.

=item * event

A string. What kind of entry it is, such as C<commented>,
C<committed>, C<reviewed>, C<cross-referenced>, C<labeled>, or
C<closed>.

=item * html_url

A URL. For a comment, a commit, or a review, its web page.

=item * id

An integer. GitHub's unique identifier for the entry. A commit has
none.

=item * intent

A hash with the C<rationale> and C<confidence> of the agent that made
the change, or C<undef>.

=item * issue_type

A hash, for an entry that sets or changes the issue's type, the new
type: its C<id>, C<name>, and C<color>.

=item * issue_url

A URL. For a comment, the API URL for its issue.

=item * label

A hash, for a C<labeled> or C<unlabeled> entry, the label's C<name>
and C<color>.

=item * lock_reason

A string. For a C<locked> entry, why the conversation was locked, or
C<undef>.

=item * message

A string. For a commit, the commit message.

=item * milestone

A hash, for a C<milestoned> or C<demilestoned> entry, with the
milestone's C<title>.

=item * minimized

A hash, for a comment, with the C<reason> it was minimized, or
C<undef>.

=item * node_id

A string. GitHub's GraphQL identifier for the entry.

=item * parent_issue

A hash, for an entry that adds or removes the issue's parent, the
parent issue.

=item * parents

A list of hashes, for a commit, each parent's C<sha>, C<url>, and
C<html_url>.

=item * performed_via_github_app

A hash with the fields of a L<Ghojo::Type::App>, the GitHub App that
made the change, or C<undef>.

=item * pin

A hash, for a pinned comment, with C<pinned_at> and C<pinned_by>, or
C<undef>.

=item * prev_issue_type

A hash, for an entry that changes or removes the issue's type, the
earlier type.

=item * project_card

A hash, for a classic project entry, the card's C<id>, C<url>,
C<project_id>, C<project_url>, C<column_name>, and
C<previous_column_name>.

=item * pull_request_url

A URL. For a review, the API URL for its pull request.

=item * reactions

A hash with the fields of a L<Ghojo::Type::ReactionRollup>, for a
comment, the counts of each reaction to it.

=item * rename

A hash, for a C<renamed> entry, with the title it changed C<from> and
C<to>.

=item * requested_reviewer

A L<Ghojo::Type::User>. For a review request entry, the person asked to
review.

=item * requested_team

A hash with the fields of a L<Ghojo::Type::Organization::Team>. For a
review request entry, the team asked to review.

=item * review_requester

A L<Ghojo::Type::User>. For a review request entry, the person who
asked for the review.

=item * sha

A string. For a commit, its SHA.

=item * source

A hash, for a C<cross-referenced> entry: the C<type> of the source,
and C<issue>, the issue or pull request that mentioned this one, with
the fields of a L<Ghojo::Type::Repository::Issue>.

=item * state

A string. For a review, its state, such as C<APPROVED> or
C<CHANGES_REQUESTED>.

=item * state_reason

A string. For a C<closed> or C<reopened> entry, the reason, or
C<undef>.

=item * sub_issue

A hash, for an entry that adds or removes a sub-issue, the sub-issue.

=item * submitted_at

A L<Ghojo::Type::Value::DateTime>. For a review, when it was submitted.

=item * tree

A hash, for a commit, with the C<sha> and C<url> of its tree.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. For a comment, a review, or a
cross-reference, when it last changed.

=item * url

A string. The API URL for the entry.

=item * user

A L<Ghojo::Type::User>. For a comment or a review, the person who
wrote it.

=item * verification

A hash, for a commit, with whether GitHub C<verified> its signature
and the C<reason>.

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

=item * The REST endpoints for timeline events

L<https://docs.github.com/en/rest/issues/timeline?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<timeline-issue-events> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
