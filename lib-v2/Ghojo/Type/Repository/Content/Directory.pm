package Ghojo::Type::Repository::Content::Directory;
use v5.40;
use parent qw(Ghojo::Type::Repository::Content);

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Content::Directory - a directory in a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Content::Directory;

	my $directory = Ghojo::Type::Repository::Content::Directory->new( {
		type    => 'dir',
		name    => 'lib',
		path    => 'lib',
		entries => [
			{ type => 'file', name => 'Ghojo.pm', path => 'lib/Ghojo.pm' },
			],
		} );

	say $directory->path;                   # lib
	say $directory->entries->[0]->name;     # Ghojo.pm
	say ref $directory->entries->[0];       # Ghojo::Type::Repository::Content::File

=head1 DESCRIPTION

This represents a directory in a repository.

The C</repos/{owner}/{repo}/contents/{path}> endpoint sends a directory
in one of two ways. By default it sends a list of the items in the
directory, and a directory inside it is an item of this type. Asked for
the C<application/vnd.github.object> media type, it sends the directory
itself as an object, with the items in C<entries>.

It comes from these API schemas:

=over 4

=item * C<content-directory>

=item * C<content-tree>

=back

=over 4

=item * new( HASH_REF )

Create a new directory from HASH_REF, a directory as GitHub sends it.
Each item in C<entries> becomes a L<Ghojo::Type::Repository::Content>
of the kind its C<type> says. It warns about each key that is not a
directory field and leaves it out.

=cut

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{entries} = [ map { Ghojo::Type::Repository::Content->new( $_ ) } $data{entries}->@* ]
		if defined $data{entries};

	$class->SUPER::new( \%data );
	}

sub _accepts ( $class ) {
	qw(
		_links
		content
		download_url
		encoding
		entries
		git_url
		html_url
		name
		path
		sha
		size
		type
		url
		);
	}

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * _links

A hash reference of the directory's URLs: C<self>, its API URL; C<git>,
its tree's API URL; and C<html>, its web page.

=item * content

A string. GitHub's schema lists it, but a directory has no contents of
its own.

=item * download_url

A URL, but always C<undef> for a directory.

=item * encoding

A string. GitHub's schema lists it for the object form, but a directory
has no contents to encode.

=item * entries

An array reference of L<Ghojo::Type::Repository::Content> objects, the
items in the directory. Only in the object form.

=item * git_url

A URL. The API URL for the directory's git tree.

=item * html_url

A URL. The directory's web page.

=item * name

A string. The directory's name.

=item * path

A string. The directory's path from the top of the repository.

=item * sha

A string. The SHA of the directory's git tree.

=item * size

An integer. Always C<0> for a directory.

=item * type

A string. Always C<dir>.

=item * url

A URL. The directory's API URL.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository::Content>

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for repository contents

L<https://docs.github.com/en/rest/repos/contents?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<content-directory> and C<content-tree> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
