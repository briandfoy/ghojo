package Ghojo::Type::Package::Version;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		created_at
		deleted_at
		description
		html_url
		id
		license
		metadata
		name
		package_html_url
		updated_at
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Package::Version - a version of a package

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<package-version>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * created_at

A timestamp.

=item * deleted_at

A timestamp.

=item * description

A string.

=item * html_url

A string.

=item * id

An integer. Unique identifier of the package version.

=item * license

A string.

=item * metadata

An object.

=item * name

A string. The name of the package version.

=item * package_html_url

A string.

=item * updated_at

A timestamp.

=item * url

A string.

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
