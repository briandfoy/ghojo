package Ghojo::Type::Repository::Blob;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		content
		encoding
		highlighted_content
		node_id
		sha
		size
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Blob - a git blob

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<blob>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * content

A string.

=item * encoding

A string.

=item * highlighted_content

A string.

=item * node_id

A string.

=item * sha

A string.

=item * size

An integer.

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
