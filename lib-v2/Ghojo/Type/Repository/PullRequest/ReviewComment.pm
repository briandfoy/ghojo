package Ghojo::Type::Repository::PullRequest::ReviewComment;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Ghojo::Type::ReactionRollup;

sub _accepts ( $class ) {
	qw(
		_links
		author_association
		body
		body_html
		body_text
		commit_id
		copilot_code_review_severity
		copilot_code_review_sources
		created_at
		diff_hunk
		html_url
		id
		in_reply_to_id
		is_copilot_code_review
		line
		node_id
		original_commit_id
		original_line
		original_position
		original_start_line
		path
		position
		pull_request_review_id
		pull_request_url
		reactions
		side
		start_line
		start_side
		subject_type
		updated_at
		url
		user
		);
	}

sub _user_fields ( $class ) { qw(user) }

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{reactions} = Ghojo::Type::ReactionRollup->new( $data{reactions} )
		if defined $data{reactions};

	$class->SUPER::new( \%data );
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::PullRequest::ReviewComment - a comment on a line of a pull request's diff

=head1 SYNOPSIS

	use Ghojo::Type::Repository::PullRequest::ReviewComment;

	my $comment = Ghojo::Type::Repository::PullRequest::ReviewComment->new( {
		id   => 10,
		path => 'file1.txt',
		line => 2,
		body => 'Great stuff!',
		} );

	say $comment->path, ':', $comment->line;  # file1.txt:2
	say $comment->body;                       # Great stuff!

=head1 DESCRIPTION

This represents a review comment, a comment on the diff of a pull
request. Unlike a comment on the pull request's conversation, which is
an issue comment, a review comment is attached to a file and usually to
a line or a range of lines in it. A review comment belongs to a review,
and a reply to a review comment is another review comment.

Review comments come from the C</repos/{owner}/{repo}/pulls/comments>
endpoints, which list a repository's review comments and get, update,
and delete one, from C</repos/{owner}/{repo}/pulls/{pull_number}/comments>,
which lists, creates, and replies to a pull request's review comments,
and from C</repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/comments>,
which lists one review's comments.

It comes from these API schemas:

=over 4

=item * C<pull-request-review-comment>

=item * C<review-comment>

=back

=over 4

=item * new( HASH_REF )

Create a new review comment from HASH_REF, a review comment as GitHub
sends it. It warns about each key that is not a review comment field and
leaves it out. C<user> comes back as a L<Ghojo::Type::User>,
C<reactions> as a L<Ghojo::Type::ReactionRollup>, and the timestamps as
L<Ghojo::Type::Value::DateTime> objects. A field that is C<undef> stays
C<undef>. HASH_REF itself is not changed.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * _links

An object of links, each an object with an C<href>: C<self>, the API
URL for the comment, C<html>, its web page, and C<pull_request>, the
API URL for its pull request.

=item * author_association

A string. How the commenter is associated with the repository: one of
C<COLLABORATOR>, C<CONTRIBUTOR>, C<FIRST_TIMER>,
C<FIRST_TIME_CONTRIBUTOR>, C<MANNEQUIN>, C<MEMBER>, C<NONE>, or
C<OWNER>.

=item * body

A string. The text of the comment.

=item * body_html

A string. The body rendered as HTML. GitHub sends it only when the
request asks for the HTML or full media type.

=item * body_text

A string. The body as plain text. GitHub sends it only when the request
asks for the text or full media type.

=item * commit_id

A string. The SHA of the commit the comment is on now. GitHub moves a
comment to newer commits while its line is unchanged.

=item * copilot_code_review_severity

A string. For a comment from Copilot code review, how serious Copilot
thinks the problem is: C<low>, C<medium>, or C<high>, or C<undef> if
GitHub doesn't know.

=item * copilot_code_review_sources

A list of objects. For a comment from Copilot code review, the sources
that contributed to it, each with its C<kind> (C<SKILL>, C<MCP>,
C<CUSTOM_INSTRUCTIONS>, or C<CUSTOM_AGENT>), C<name>, and sometimes a
C<path>, C<contributor_id>, C<scope>, or C<plugin_name>. The list may
be incomplete.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the comment was made.

=item * diff_hunk

A string. The part of the diff around the line the comment is on.

=item * html_url

A URL. The web page for the comment.

=item * id

An integer. GitHub's unique identifier for the comment.

=item * in_reply_to_id

An integer. For a reply, the ID of the comment it replies to. Not in a
comment that isn't a reply.

=item * is_copilot_code_review

A boolean. Whether Copilot code review wrote the comment.

=item * line

An integer. The line in the file the comment is on, or for a comment on
a range of lines, the last line of the range.

=item * node_id

A string. GitHub's GraphQL identifier for the comment.

=item * original_commit_id

A string. The SHA of the commit the comment was first made on.

=item * original_line

An integer. Like C<line>, but in the commit the comment was first made
on.

=item * original_position

An integer. Like C<position>, but in the diff the comment was first
made on.

=item * original_start_line

An integer. Like C<start_line>, but in the commit the comment was first
made on, or C<undef> for a comment on one line.

=item * path

A string. The path of the file the comment is on, relative to the top of
the repository.

=item * position

An integer. The comment's line counted from the first hunk header of
the file in the diff, or C<undef> if the line is no longer in the diff.
GitHub is closing down positions; use C<line> instead.

=item * pull_request_review_id

An integer. The ID of the review the comment belongs to, or C<undef> if
it belongs to none.

=item * pull_request_url

A URL. The API URL for the pull request the comment is on.

=item * reactions

A L<Ghojo::Type::ReactionRollup>. The counts of each reaction to the
comment.

=item * side

A string. Which side of a split diff the comment is on: C<LEFT> for a
removed line, or C<RIGHT> for an added or unchanged line. For a comment
on a range of lines, the side of the last line.

=item * start_line

An integer. For a comment on a range of lines, the first line of the
range, or C<undef> for a comment on one line.

=item * start_side

A string. For a comment on a range of lines, the side of the diff of
the first line, C<LEFT> or C<RIGHT>, or C<undef> for a comment on one
line.

=item * subject_type

A string. What the comment is on: C<line> for one or more lines, or
C<file> for the whole file.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the comment last changed.

=item * url

A URL. The API URL for the comment.

=item * user

A L<Ghojo::Type::User>. The commenter, or C<undef> if the account no
longer exists.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::ReactionRollup>

=item * L<Ghojo::Type::User>

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * Commenting on a pull request

L<https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/reviewing-changes-in-pull-requests/commenting-on-a-pull-request>

=item * The REST endpoints for pull request review comments

L<https://docs.github.com/en/rest/pulls/comments?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<pull-request-review-comment> and C<review-comment> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
