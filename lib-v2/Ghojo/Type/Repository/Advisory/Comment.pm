package Ghojo::Type::Repository::Advisory::Comment;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		advisory_url
		author_association
		body
		created_at
		html_url
		id
		node_id
		updated_at
		url
		user
		);
	}

sub _required ( $class ) { $class->_accepts }

sub _user_fields ( $class ) { qw(user) }

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

sub _validate ( $self ) {
	foreach my $field ( $self->_required ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required key <$field>";
		return false;
		}
	return true;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Advisory::Comment - a comment on a repository security advisory

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Advisory::Comment;

	my $comment = Ghojo::Type::Repository::Advisory::Comment->new( {
		id                 => 1,
		node_id            => 'MDEzOlJlcG9zaXRvcnlBZHZpc29yeUNvbW1lbnQx',
		body               => 'Thanks for the report. We are working on a fix.',
		user               => { login => 'octocat', id => 1 },
		author_association => 'OWNER',
		created_at         => '2022-01-01T00:00:00Z',
		updated_at         => '2022-01-01T00:00:00Z',
		url                => 'https://api.github.com/repos/octocat/Hello-World/security-advisories/GHSA-abcd-1234-efgh/comments/1',
		html_url           => 'https://github.com/octocat/Hello-World/security/advisories/GHSA-abcd-1234-efgh#advisory-comment-1',
		advisory_url       => 'https://api.github.com/repos/octocat/Hello-World/security-advisories/GHSA-abcd-1234-efgh',
		} );

	say $comment->body;         # Thanks for the report. We are working on a fix.
	say $comment->user->login;  # octocat

=head1 DESCRIPTION

This represents a comment on a repository security advisory. Advisory
collaborators, security managers, and repository administrators can
comment on an advisory. Creating one with
C</repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments>
returns one of these.

It comes from these API schemas:

=over 4

=item * C<repository-advisory-comment>

=back

=over 4

=item * new( HASH_REF )

Create a new comment from HASH_REF, an advisory comment as GitHub
sends it. It warns about each key that is not an advisory comment
field and leaves it out. If HASH_REF does not have one of
C<advisory_url>, C<author_association>, C<body>, C<created_at>,
C<html_url>, C<id>, C<node_id>, C<updated_at>, C<url>, or C<user>, it
warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * advisory_url

A URL. The API URL of the advisory the comment is on, such as
C<https://api.github.com/repos/octocat/Hello-World/security-advisories/GHSA-abcd-1234-efgh>.

=item * author_association

A string. How the comment's author is associated with the repository,
one of C<COLLABORATOR>, C<CONTRIBUTOR>, C<FIRST_TIMER>,
C<FIRST_TIME_CONTRIBUTOR>, C<MANNEQUIN>, C<MEMBER>, C<NONE>, or
C<OWNER>.

=item * body

A string. The text of the comment.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the comment was made.

=item * html_url

A URL. The web page for the comment.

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

=item * The REST endpoints for repository security advisories

L<https://docs.github.com/en/rest/security-advisories/repository-advisories?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<repository-advisory-comment> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
