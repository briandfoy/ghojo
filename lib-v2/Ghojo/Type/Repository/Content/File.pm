package Ghojo::Type::Repository::Content::File;
use v5.40;
use parent qw(Ghojo::Type::Repository::Content);

sub _accepts ( $class ) {
	qw(
		_links
		content
		download_url
		encoding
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

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Content::File - a file in a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Content::File;

	my $file = Ghojo::Type::Repository::Content::File->new( {
		type     => 'file',
		name     => 'README.md',
		path     => 'README.md',
		encoding => 'base64',
		content  => 'SGVsbG8K',
		} );

	say $file->path;      # README.md
	say $file->encoding;  # base64

=head1 DESCRIPTION

This represents a file in a repository, with its contents.

Files come from the C</repos/{owner}/{repo}/contents/{path}> endpoint
when the path is a file, and from the C</repos/{owner}/{repo}/readme>
endpoints, which get a repository's README. A file in a directory
listing comes without its contents.

Make it with L<Ghojo::Type::Repository::Content> when you don't know
ahead of time what a path is.

It comes from these API schemas:

=over 4

=item * C<content-file>

=back

=over 4

=item * new( HASH_REF )

Create a new file from HASH_REF, a file as GitHub sends it. It warns
about each key that is not a file field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * _links

A hash reference of the file's URLs: C<self>, its API URL; C<git>, its
blob's API URL; and C<html>, its web page.

=item * content

A string. The file's contents, encoded as C<encoding> says. GitHub
breaks base64 contents into lines. Not in a directory listing.

=item * download_url

A URL. Where to download the file's raw contents.

=item * encoding

A string. How C<content> is encoded, usually C<base64>. It is C<none>
when the file is too big for GitHub to send its contents this way. Not
in a directory listing.

=item * git_url

A URL. The API URL for the file's git blob.

=item * html_url

A URL. The file's web page.

=item * name

A string. The file's name, such as C<README.md>.

=item * path

A string. The file's path from the top of the repository.

=item * sha

A string. The SHA of the file's git blob. Updating or deleting the file
needs it.

=item * size

An integer. The size of the file, in bytes.

=item * submodule_git_url

A string. GitHub's schema lists it for a file, but it belongs to a
submodule.

=item * target

A string. GitHub's schema lists it for a file, but it belongs to a
symlink.

=item * type

A string. Always C<file>.

=item * url

A URL. The file's API URL.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for repository contents

L<https://docs.github.com/en/rest/repos/contents?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<content-file> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
