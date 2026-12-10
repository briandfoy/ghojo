package Ghojo::Type::Search::IssueResultItem;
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
		score
		state
		state_reason
		status
		sub_issues_summary
		text_matches
		timeline_url
		title
		type
		updated_at
		url
		user
		);
	}

sub _user_fields ( $class ) { qw(assignee user) }

sub _repository_fields ( $class ) { qw(repository) }

sub _datetime_fields ( $class ) { qw(closed_at created_at updated_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Search::IssueResultItem - an issue or pull request that matched an issue search

=head1 SYNOPSIS

	use Ghojo::Type::Search::IssueResultItem;

	my $item = Ghojo::Type::Search::IssueResultItem->new( {
		number => 1347,
		title  => 'Found a bug',
		score  => 1,
		} );

	say $item->number;  # 1347
	say $item->title;   # Found a bug

=head1 DESCRIPTION

This represents one issue or pull request that matched an issue search,
with how well it matched. A pull request has a C<pull_request> field
and an issue does not. The C</search/issues> endpoint sends a list of
them.

It comes from these API schemas:

=over 4

=item * C<issue-search-result-item>

=back

=over 4

=item * new( HASH_REF )

Create a new issue search result from HASH_REF, one item as GitHub
sends it. It warns about each key that is not an issue search result
field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * active_lock_reason

A string. Why the conversation is locked, or C<undef> if it is not
locked or has no reason.

=item * assignee

A L<Ghojo::Type::User>. The first person assigned to the issue, or
C<undef> if no one is. C<assignees> has everyone.

=item * assignees

A list of hashes, one for each person assigned to the issue, each with
the fields of a L<Ghojo::Type::User>, or C<undef>.

=item * author_association

A string. How the issue's author is related to the repository: one of
C<COLLABORATOR>, C<CONTRIBUTOR>, C<FIRST_TIMER>,
C<FIRST_TIME_CONTRIBUTOR>, C<MANNEQUIN>, C<MEMBER>, C<NONE>, or
C<OWNER>.

=item * body

A string. The issue's text, as Markdown.

=item * body_html

A string. The issue's text rendered as HTML. GitHub sends it only when
the request asks for the C<html> or C<full> media type.

=item * body_text

A string. The issue's text as plain text. GitHub sends it only when the
request asks for the C<text> or C<full> media type.

=item * closed_at

A L<Ghojo::Type::Value::DateTime>. When the issue was closed, or
C<undef> if it is open.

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

A URL. The issue's web page.

=item * id

An integer. GitHub's unique identifier for the issue.

=item * issue_dependencies_summary

A hash that counts the issue's dependencies: C<blocked_by>,
C<blocking>, C<total_blocked_by>, and C<total_blocking>.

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

An integer. The issue's number, unique within its repository.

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

A L<Ghojo::Type::Repository>. The issue's repository.

=item * repository_url

A URL. The API URL for the issue's repository.

=item * score

A number. How well the issue matched the query.

=item * state

A string. C<open> or C<closed>.

=item * state_reason

A string. Why the issue is in its state, such as C<completed> or
C<not_planned>, or C<undef>.

=item * status

A hash, the issue's planning status, or C<undef> if it has none: its
C<id>, its C<name>, such as C<In progress>, and its C<category>, such
as C<started>. GitHub says issue statuses are in public preview and
may change.

=item * sub_issues_summary

A hash that counts the issue's sub-issues: C<total>, C<completed>, and
C<percent_completed>.

=item * text_matches

A list of hashes, one for each matching fragment, each with
C<object_url>, C<object_type>, C<property>, C<fragment>, and
C<matches>. GitHub sends it only when the request asks for the
C<text-match> media type.

=item * timeline_url

A URL. The API URL for the issue's timeline.

=item * title

A string. The issue's title.

=item * type

A hash with the fields of a L<Ghojo::Type::Organization::IssueType>,
the issue's type, or C<undef> if it has none.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the issue last changed.

=item * url

A URL. The API URL for the issue.

=item * user

A L<Ghojo::Type::User>. The person who opened the issue, or C<undef>.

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

=item * Searching issues and pull requests

L<https://docs.github.com/en/search-github/searching-on-github/searching-issues-and-pull-requests>

=item * The REST endpoints for search

L<https://docs.github.com/en/rest/search/search?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<issue-search-result-item> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
