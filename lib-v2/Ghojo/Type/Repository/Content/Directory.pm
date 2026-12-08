package Ghojo::Type::Repository::Content::Directory;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		_links
		content
		download_url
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

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Content::Directory - a directory in a repository

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<content-directory>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * _links

An object.

=item * content

A string.

=item * download_url

A URL.

=item * git_url

A URL.

=item * html_url

A URL.

=item * name

A string.

=item * path

A string.

=item * sha

A string.

=item * size

An integer.

=item * type

One of C<dir>, C<file>, C<submodule>, C<symlink>.

=item * url

A URL.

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
