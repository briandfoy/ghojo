package Ghojo::Type::Gist::Comment;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		author_association
		body
		created_at
		id
		node_id
		updated_at
		url
		user
		);
	}

sub _user_fields ( $class ) { qw(user) }

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Gist::Comment - a comment on a gist

=head1 SYNOPSIS

	use Ghojo::Type::Gist::Comment;

	my $comment = Ghojo::Type::Gist::Comment->new( {
		id         => 1,
		body       => 'Just commenting for the sake of commenting',
		created_at => '2011-04-18T23:23:56Z',
		} );

	say $comment->body;  # Just commenting for the sake of commenting

=head1 DESCRIPTION

This represents a comment on a gist. Anyone who can see a gist can
comment on it, unless its owner turned comments off.

Comments come from the C</gists/{gist_id}/comments> endpoints, which
list, get, create, update, and delete a gist's comments.

It comes from these API schemas:

=over 4

=item * C<gist-comment>

=back

=over 4

=item * new( HASH_REF )

Create a new comment from HASH_REF, a gist comment as GitHub sends it.
It warns about each key that is not a comment field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * author_association

A string. How the comment's author is associated with the gist, one of
C<COLLABORATOR>, C<CONTRIBUTOR>, C<FIRST_TIMER>,
C<FIRST_TIME_CONTRIBUTOR>, C<MANNEQUIN>, C<MEMBER>, C<NONE>, or
C<OWNER>.

=item * body

A string. The text of the comment, in Markdown.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the comment was made.

=item * id

An integer. GitHub's unique identifier for the comment.

=item * node_id

A string. GitHub's GraphQL identifier for the comment.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the comment last changed.

=item * url

A URL. The API URL for the comment.

=item * user

A L<Ghojo::Type::User>. The account that made the comment, or C<undef>
if GitHub doesn't say.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::User>

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for gist comments

L<https://docs.github.com/en/rest/gists/comments?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<gist-comment> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
