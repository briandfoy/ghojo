package Ghojo::Type::Repository::Content;
use v5.40;
use parent qw(Ghojo::Type::Base);

use builtin qw(load_module);
no warnings qw(experimental::builtin);

my %Kinds = (
	dir       => 'Directory',
	file      => 'File',
	submodule => 'Submodule',
	symlink   => 'Symlink',
	);

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Content - a file, directory, symlink, or submodule in a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Content;

	my $content = Ghojo::Type::Repository::Content->new( {
		type => 'file',
		name => 'README.md',
		path => 'README.md',
		} );

	say ref $content;    # Ghojo::Type::Repository::Content::File
	say $content->path;  # README.md

=head1 DESCRIPTION

This represents something at a path in a repository: a file, a
directory, a symlink, or a submodule. GitHub sends each with the same
basic fields, and its C<type> says which it is.

The C</repos/{owner}/{repo}/contents/{path}> endpoint sends one of
these for the path it is asked about, and it can't say ahead of time
which kind. Make it with this class and you get the subclass for its
C<type>:

=over 4

=item * L<Ghojo::Type::Repository::Content::Directory>, for C<dir>

=item * L<Ghojo::Type::Repository::Content::File>, for C<file>

=item * L<Ghojo::Type::Repository::Content::Submodule>, for C<submodule>

=item * L<Ghojo::Type::Repository::Content::Symlink>, for C<symlink>

=back

Anything else, or no C<type> at all, stays in this class.

It comes from these API schemas:

=over 4

=item * C<content-tree>

=item * C<content-directory>

=item * C<content-file>

=item * C<content-symlink>

=item * C<content-submodule>

=back

=over 4

=item * new( HASH_REF )

Create a new item from HASH_REF, an item as GitHub sends it. Called on
this class, it returns an object of the subclass for the item's
C<type>, if there is one. Called on a subclass, it returns an object of
that subclass. It warns about each key that the class does not accept
and leaves it out.

=cut

sub new ( $class, $hash = {} ) {
	my $kind = $Kinds{ $hash->{type} // '' };
	if( $class eq __PACKAGE__ and defined $kind ) {
		return load_module( "${class}::$kind" )->new( $hash );
		}

	$class->SUPER::new( $hash );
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
		submodule_git_url
		target
		type
		url
		);
	}

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>. Each subclass accepts only the fields that
its kind has; this class accepts all of them.

=over 4

=item * _links

A hash reference of the item's URLs: C<self>, its API URL; C<git>, its
git object's API URL; and C<html>, its web page. C<git> and C<html> can
be C<undef>.

=item * content

A string. A file's contents, encoded as C<encoding> says. Only for a
file.

=item * download_url

A URL. Where to download a file's raw contents, or C<undef> for an item
that isn't a file.

=item * encoding

A string. How C<content> is encoded, usually C<base64>. Only for a
file.

=item * entries

An array reference of the items in a directory. Only for a directory,
and only when it was asked for as an object.

=item * git_url

A URL. The API URL for the item's git object: a blob for a file, a tree
for a directory. It can be C<undef>.

=item * html_url

A URL. The item's web page. It can be C<undef>.

=item * name

A string. The item's name, the last part of its path.

=item * path

A string. The item's path from the top of the repository.

=item * sha

A string. The SHA of the item's git object.

=item * size

An integer. The size of the item, in bytes.

=item * submodule_git_url

A URL. The git URL of a submodule's repository. Only for a submodule.

=item * target

A string. The path a symlink points to. Only for a symlink.

=item * type

A string. What the item is: C<file>, C<dir>, C<symlink>, or
C<submodule>.

=item * url

A URL. The item's API URL.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for repository contents

L<https://docs.github.com/en/rest/repos/contents?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<content-tree>, C<content-directory>, C<content-file>, C<content-symlink>, and C<content-submodule> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
