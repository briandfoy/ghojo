package Ghojo::Type::Repository::Issue;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		active_lock_reason
		assignee
		assignees
		author_association
		body
		body_html
		body_text
		closed_at
		closed_by
		comments
		comments_url
		created_at
		draft
		events_url
		html_url
		id
		issue_dependencies_summary
		issue_field_values
		labels
		labels_url
		locked
		milestone
		node_id
		number
		parent_issue_url
		performed_via_github_app
		pinned_comment
		pull_request
		reactions
		repository
		repository_url
		state
		state_reason
		status
		sub_issues_summary
		suggestions
		timeline_url
		title
		type
		updated_at
		url
		user
		);
	}

sub _user_fields ( $class ) { qw(assignee closed_by user) }

sub _repository_fields ( $class ) { qw(repository) }

sub _datetime_fields ( $class ) { qw(closed_at created_at updated_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Issue - an issue or pull request in a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Issue;

	my $issue = Ghojo::Type::Repository::Issue->new( {
		number => 1347,
		title  => 'Found a bug',
		state  => 'open',
		} );

	say $issue->number;  # 1347
	say $issue->title;   # Found a bug

=head1 DESCRIPTION

This represents an issue, the record of a task, bug, or idea that
people discuss in a repository. GitHub treats every pull request as an
issue too, so the issue endpoints also send pull requests. A pull
request has a C<pull_request> field and an issue does not. A pull
request's C<id> from these endpoints is its issue id, not its pull
request id.

Issues come from the C</repos/{owner}/{repo}/issues> endpoints, which
list, get, create, and update issues, from the endpoints that add or
remove assignees, and from the C</issues>, C</user/issues>, and
C</orgs/{org}/issues> endpoints, which list the issues assigned to the
authenticated user. Issue events and timeline events also hold one.

It comes from these API schemas:

=over 4

=item * C<issue>

=item * C<nullable-issue>

=back

=over 4

=item * new( HASH_REF )

Create a new issue from HASH_REF, an issue as GitHub sends it. It warns
about each key that is not an issue field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * active_lock_reason

A string. Why the conversation is locked, such as C<off-topic>,
C<too heated>, C<resolved>, or C<spam>, or C<undef> if it is not
locked or has no reason.

=item * assignee

A L<Ghojo::Type::User>. The first person assigned to the issue, or
C<undef> if no one is. C<assignees> has everyone.

=item * assignees

A list of hashes, one for each person assigned to the issue, each with
the fields of a L<Ghojo::Type::User>.

=item * author_association

A string. How the issue's author is related to the repository: one of
C<COLLABORATOR>, C<CONTRIBUTOR>, C<FIRST_TIMER>,
C<FIRST_TIME_CONTRIBUTOR>, C<MANNEQUIN>, C<MEMBER>, C<NONE>, or
C<OWNER>.

=item * body

A string. The issue's text, as Markdown, or C<undef> if it has none.

=item * body_html

A string. The issue's text rendered as HTML. GitHub sends it only when
the request asks for the C<html> or C<full> media type.

=item * body_text

A string. The issue's text as plain text. GitHub sends it only when the
request asks for the C<text> or C<full> media type.

=item * closed_at

A L<Ghojo::Type::Value::DateTime>. When the issue was closed, or
C<undef> if it is open.

=item * closed_by

A L<Ghojo::Type::User>. The person who closed the issue, or C<undef>.

=item * comments

An integer. How many comments the issue has.

=item * comments_url

A URL. The API URL for the issue's comments.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the issue was opened.

=item * draft

A boolean. For a pull request, whether it is a draft.

=item * events_url

A URL. The API URL for the issue's events.

=item * html_url

A URL. The web page for the issue.

=item * id

An integer. GitHub's unique identifier for the issue.

=item * issue_dependencies_summary

A hash that counts the issue's dependencies: C<blocked_by> and
C<blocking>, the open issues that block this one and that this one
blocks, and C<total_blocked_by> and C<total_blocking>, the counts that
include closed issues.

=item * issue_field_values

A list of hashes, one for each issue field that has a value on this
issue.

=item * labels

A list of hashes, one for each label on the issue, each with the
fields of a L<Ghojo::Type::Repository::Label>.

=item * labels_url

A string. The template of the API URL for the issue's labels, with a
C<{/name}> placeholder.

=item * locked

A boolean. Whether the conversation is locked.

=item * milestone

A hash with the fields of a L<Ghojo::Type::Repository::Milestone>, the
milestone the issue belongs to, or C<undef> if it has none.

=item * node_id

A string. GitHub's GraphQL identifier for the issue.

=item * number

An integer. The issue's number, unique within its repository. The
issue endpoints use it to name the issue.

=item * parent_issue_url

A URL. The API URL for the issue's parent, or C<undef> if it is not a
sub-issue.

=item * performed_via_github_app

A hash with the fields of a L<Ghojo::Type::App>, the GitHub App that
opened the issue, or C<undef>.

=item * pinned_comment

A hash with the fields of a L<Ghojo::Type::Repository::Issue::Comment>,
the comment pinned to the issue, or C<undef> if none is.

=item * pull_request

A hash, only for a pull request: its C<url>, C<html_url>, C<diff_url>,
and C<patch_url>, and C<merged_at>, when it was merged.

=item * reactions

A hash with the fields of a L<Ghojo::Type::ReactionRollup>, the counts
of each reaction to the issue.

=item * repository

A L<Ghojo::Type::Repository>. The issue's repository. Only the
endpoints that list issues across repositories send it.

=item * repository_url

A URL. The API URL for the issue's repository.

=item * state

A string. C<open> or C<closed>.

=item * state_reason

A string. Why the issue is in its state: C<completed>, C<reopened>,
C<not_planned>, or C<duplicate>, or C<undef>.

=item * status

A hash, the issue's planning status, or C<undef> if it has none: its
C<id>, its C<name>, such as C<In progress>, and its C<category>, such
as C<started>. GitHub says issue statuses are in public preview and
may change.

=item * sub_issues_summary

A hash that counts the issue's sub-issues: C<total>, C<completed>, and
C<percent_completed>.

=item * suggestions

A hash of the pending suggestions for each field that an update touched,
such as C<labels> or C<assignees>. Only the endpoint that updates an
issue sends it, and only for fields that have suggestions.

=item * timeline_url

A URL. The API URL for the issue's timeline.

=item * title

A string. The issue's title.

=item * type

A hash with the fields of a L<Ghojo::Type::Organization::IssueType>,
the issue's type, such as C<Bug>, or C<undef> if it has none.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the issue last changed.

=item * url

A URL. The API URL for the issue.

=item * user

A L<Ghojo::Type::User>. The person who opened the issue.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository>

=item * L<Ghojo::Type::User>

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * About issues

L<https://docs.github.com/en/issues/tracking-your-work-with-issues/about-issues>

=item * The REST endpoints for issues

L<https://docs.github.com/en/rest/issues/issues?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<issue> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
