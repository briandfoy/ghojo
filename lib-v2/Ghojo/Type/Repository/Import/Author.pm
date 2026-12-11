package Ghojo::Type::Repository::Import::Author;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		email
		id
		import_url
		name
		remote_id
		remote_name
		url
		);
	}

sub _required ( $class ) {
	qw(
		email
		id
		import_url
		name
		remote_id
		remote_name
		url
		);
	}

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

Ghojo::Type::Repository::Import::Author - a commit author in a source import

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Import::Author;

	my $author = Ghojo::Type::Repository::Import::Author->new( {
		id          => 2268557,
		remote_id   => 'nobody@fc7da526-431c-80fe-3c8c-c148ff18d7ef',
		remote_name => 'nobody',
		email       => 'hubot@github.com',
		name        => 'Hubot',
		url         => 'https://api.github.com/repos/octocat/socm/import/authors/2268557',
		import_url  => 'https://api.github.com/repos/octocat/socm/import',
		} );

	say $author->remote_name;  # nobody
	say $author->email;        # hubot@github.com

=head1 DESCRIPTION

This represents an author of commits in a repository that GitHub is
importing from another version control system. Each author in the
original repository maps to a Git author name and email, which you can
change before GitHub pushes the imported commits.

C</repos/{owner}/{repo}/import/authors> lists these, and mapping an
author with C</repos/{owner}/{repo}/import/authors/{author_id}> returns
one. GitHub has shut down the source imports API, so these endpoints
no longer answer.

It comes from these API schemas:

=over 4

=item * C<porter-author>

=back

=over 4

=item * new( HASH_REF )

Create a new commit author from HASH_REF, a commit author as GitHub
sends it. It warns about each key that is not a commit author field
and leaves it out. If HASH_REF does not have one of C<email>, C<id>,
C<import_url>, C<name>, C<remote_id>, C<remote_name>, or C<url>, it
warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * email

A string. The Git author email the imported commits get, such as
C<hubot@github.com>.

=item * id

An integer. The author's ID. Give it as C<author_id> to map the
author.

=item * import_url

A URL. The API URL of the import, such as
C<https://api.github.com/repos/octocat/socm/import>.

=item * name

A string. The Git author name the imported commits get, such as
C<Hubot>.

=item * remote_id

A string. The author's identity in the original repository, such as
C<nobody@fc7da526-431c-80fe-3c8c-c148ff18d7ef>.

=item * remote_name

A string. The author's name in the original repository, such as
C<nobody>.

=item * url

A URL. The API URL of the author, such as
C<https://api.github.com/repos/octocat/socm/import/authors/2268557>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for source imports

L<https://docs.github.com/en/rest/migrations/source-imports?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<porter-author> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
