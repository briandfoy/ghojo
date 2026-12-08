package Ghojo::Type::License;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		_links
		body
		conditions
		content
		description
		download_url
		encoding
		featured
		git_url
		html_url
		implementation
		key
		license
		limitations
		name
		node_id
		path
		permissions
		sha
		size
		spdx_id
		type
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::License - an open source license

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<license>

=item * C<license-simple>

=item * C<nullable-license-simple>

=item * C<license-content>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * _links

An object. Only in C<license-content>.

=item * body

A string. Only in C<license>.

=item * conditions

A list of string. Only in C<license>.

=item * content

A string. Only in C<license-content>.

=item * description

A string. Only in C<license>.

=item * download_url

A URL. Only in C<license-content>.

=item * encoding

A string. Only in C<license-content>.

=item * featured

A boolean. Only in C<license>.

=item * git_url

A URL. Only in C<license-content>.

=item * html_url

A URL.

=item * implementation

A string. Only in C<license>.

=item * key

A string. Not in C<license-content>.

=item * license

A L<Ghojo::Type::License>. License Simple. Only in C<license-content>.

=item * limitations

A list of string. Only in C<license>.

=item * name

A string.

=item * node_id

A string. Not in C<license-content>.

=item * path

A string. Only in C<license-content>.

=item * permissions

A list of string. Only in C<license>.

=item * sha

A string. Only in C<license-content>.

=item * size

An integer. Only in C<license-content>.

=item * spdx_id

A string. Not in C<license-content>.

=item * type

A string. Only in C<license-content>.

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
