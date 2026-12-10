package Ghojo::Type::Repository::Issue::Comment;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		author_association
		body
		body_html
		body_text
		created_at
		html_url
		id
		issue_url
		minimized
		node_id
		performed_via_github_app
		pin
		reactions
		updated_at
		url
		user
		);
	}

sub _user_fields ( $class ) { qw(user) }

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Issue::Comment - a comment on an issue or pull request

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Issue::Comment;

	my $comment = Ghojo::Type::Repository::Issue::Comment->new( {
		id   => 1,
		body => 'Me too',
		} );

	say $comment->id;    # 1
	say $comment->body;  # Me too

=head1 DESCRIPTION

This represents a comment in an issue's conversation. Since GitHub
treats every pull request as an issue, this is also a comment in a pull
request's conversation, though not a review comment on a line of code.

Comments come from the C</repos/{owner}/{repo}/issues/comments>
endpoints, which list a repository's comments and get, update, delete,
pin, and unpin one comment, and from the
C</repos/{owner}/{repo}/issues/{issue_number}/comments> endpoints, which
list and create the comments on one issue. An issue's C<pinned_comment>
holds one too.

It comes from these API schemas:

=over 4

=item * C<issue-comment>

=item * C<nullable-issue-comment>

=back

=over 4

=item * new( HASH_REF )

Create a new comment from HASH_REF, a comment as GitHub sends it. It
warns about each key that is not a comment field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * author_association

A string. How the comment's author is related to the repository: one
of C<COLLABORATOR>, C<CONTRIBUTOR>, C<FIRST_TIMER>,
C<FIRST_TIME_CONTRIBUTOR>, C<MANNEQUIN>, C<MEMBER>, C<NONE>, or
C<OWNER>.

=item * body

A string. The comment's text, as Markdown.

=item * body_html

A string. The comment's text rendered as HTML. GitHub sends it only
when the request asks for the C<html> or C<full> media type.

=item * body_text

A string. The comment's text as plain text. GitHub sends it only when
the request asks for the C<text> or C<full> media type.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the comment was made.

=item * html_url

A URL. The web page for the comment.

=item * id

An integer. GitHub's unique identifier for the comment. The comment
endpoints use it to name the comment.

=item * issue_url

A URL. The API URL for the comment's issue.

=item * minimized

A hash with the C<reason> the comment was minimized, such as
C<low-quality>, or C<undef> if it was not.

=item * node_id

A string. GitHub's GraphQL identifier for the comment.

=item * performed_via_github_app

A hash with the fields of a L<Ghojo::Type::App>, the GitHub App that
made the comment, or C<undef>.

=item * pin

A hash with C<pinned_at>, when the comment was pinned, and
C<pinned_by>, the user who pinned it, or C<undef> if it is not pinned.

=item * reactions

A hash with the fields of a L<Ghojo::Type::ReactionRollup>, the counts
of each reaction to the comment.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the comment last changed.

=item * url

A URL. The API URL for the comment.

=item * user

A L<Ghojo::Type::User>. The person who made the comment.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::User>

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for issue comments

L<https://docs.github.com/en/rest/issues/comments?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<issue-comment> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
