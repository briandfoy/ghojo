package Ghojo::Type::Repository::PullRequest::ReviewComment;
use v5.40;
use parent qw(Ghojo::Type::Base);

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

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::PullRequest::ReviewComment - a pull request review comment

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<pull-request-review-comment>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * _links

An object.

=item * author_association

One of C<COLLABORATOR>, C<CONTRIBUTOR>, C<FIRST_TIMER>, C<FIRST_TIME_CONTRIBUTOR>, C<MANNEQUIN>, C<MEMBER>, C<NONE>, C<OWNER>. How the author is associated with the repository.

=item * body

A string. The text of the comment.

=item * body_html

A string.

=item * body_text

A string.

=item * commit_id

A string. The SHA of the commit to which the comment applies.

=item * copilot_code_review_severity

One of C<low>, C<medium>, C<high>. The Copilot code review severity of this comment, or null if unavailable.

=item * copilot_code_review_sources

A list of object. Sources reported as contributing to this comment; may be incomplete.

=item * created_at

A timestamp.

=item * diff_hunk

A string. The diff of the line that the comment refers to.

=item * html_url

A URL. HTML URL for the pull request review comment.

=item * id

An integer. The ID of the pull request review comment.

=item * in_reply_to_id

An integer. The comment ID to reply to.

=item * is_copilot_code_review

A boolean. Whether this comment was produced by Copilot code review.

=item * line

An integer. The line of the blob to which the comment applies.

=item * node_id

A string. The node ID of the pull request review comment.

=item * original_commit_id

A string. The SHA of the original commit to which the comment applies.

=item * original_line

An integer. The line of the blob to which the comment applies.

=item * original_position

An integer. The index of the original line in the diff to which the comment applies.

=item * original_start_line

An integer. The first line of the range for a multi-line comment.

=item * path

A string. The relative path of the file to which the comment applies.

=item * position

An integer. The line index in the diff to which the comment applies.

=item * pull_request_review_id

An integer. The ID of the pull request review to which the comment belongs.

=item * pull_request_url

A URL. URL for the pull request that the review comment belongs to.

=item * reactions

A L<Ghojo::Type::ReactionRollup>.

=item * side

One of C<LEFT>, C<RIGHT>. The side of the diff to which the comment applies.

=item * start_line

An integer. The first line of the range for a multi-line comment.

=item * start_side

One of C<LEFT>, C<RIGHT>. The side of the first line of the range for a multi-line comment.

=item * subject_type

One of C<line>, C<file>. The level at which the comment is targeted, can be a diff line or a file.

=item * updated_at

A timestamp.

=item * url

A string. URL for the pull request review comment.

=item * user

A L<Ghojo::Type::User>. A GitHub user.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::ReactionRollup>

=item * L<Ghojo::Type::User>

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
