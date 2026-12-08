package Ghojo::Type::Package;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		created_at
		html_url
		id
		name
		owner
		package_type
		repository
		updated_at
		url
		version_count
		visibility
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Package - a package

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<package>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * created_at

A timestamp.

=item * html_url

A string.

=item * id

An integer. Unique identifier of the package.

=item * name

A string. The name of the package.

=item * owner

A L<Ghojo::Type::User>. A GitHub user.

=item * package_type

One of C<npm>, C<maven>, C<rubygems>, C<docker>, C<nuget>, C<container>.

=item * repository

A L<Ghojo::Type::Repository>. Minimal Repository.

=item * updated_at

A timestamp.

=item * url

A string.

=item * version_count

An integer. The number of versions of the package.

=item * visibility

One of C<private>, C<public>.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository>

=item * L<Ghojo::Type::User>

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
