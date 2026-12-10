package Ghojo::Type::Repository::Content::Symlink;
use v5.40;
use parent qw(Ghojo::Type::Repository::Content);

sub _accepts ( $class ) {
	qw(
		_links
		download_url
		git_url
		html_url
		name
		path
		sha
		size
		target
		type
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Content::Symlink - a symlink in a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Content::Symlink;

	my $symlink = Ghojo::Type::Repository::Content::Symlink->new( {
		type   => 'symlink',
		name   => 'latest',
		path   => 'docs/latest',
		target => 'v2/index.md',
		} );

	say $symlink->target;  # v2/index.md

=head1 DESCRIPTION

This represents a symbolic link in a repository, a path that points to
another path.

Symlinks come from the C</repos/{owner}/{repo}/contents/{path}>
endpoint when the path is a symlink. If the symlink points to a file in
the repository, GitHub sends that file instead.

It comes from these API schemas:

=over 4

=item * C<content-symlink>

=back

=over 4

=item * new( HASH_REF )

Create a new symlink from HASH_REF, a symlink as GitHub sends it. It
warns about each key that is not a symlink field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * _links

A hash reference of the symlink's URLs: C<self>, its API URL; C<git>,
its blob's API URL; and C<html>, its web page.

=item * download_url

A URL. Where to download the symlink's raw blob.

=item * git_url

A URL. The API URL for the symlink's git blob.

=item * html_url

A URL. The symlink's web page.

=item * name

A string. The symlink's name.

=item * path

A string. The symlink's path from the top of the repository.

=item * sha

A string. The SHA of the symlink's git blob.

=item * size

An integer. The size of the symlink, in bytes.

=item * target

A string. The path the symlink points to.

=item * type

A string. Always C<symlink>.

=item * url

A URL. The symlink's API URL.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for repository contents

L<https://docs.github.com/en/rest/repos/contents?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<content-symlink> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
