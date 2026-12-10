package Ghojo::Type::Organization::ExternalPropertyInstallation;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		display_name
		installation
		);
	}

sub _required ( $class ) {
	qw(
		display_name
		installation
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

Ghojo::Type::Organization::ExternalPropertyInstallation - an app installation registered for an organization's external custom properties

=head1 SYNOPSIS

	use Ghojo::Type::Organization::ExternalPropertyInstallation;

	my $registered = Ghojo::Type::Organization::ExternalPropertyInstallation->new( {
		display_name => 'Acme',
		installation => { id => 1 },
		} );

	say $registered->display_name;          # Acme
	say $registered->installation->{id};    # 1

=head1 DESCRIPTION

This represents a GitHub App installation that an organization
registered to read and write its external custom properties, with the
display name the organization gave it. Registering one with
C<POST /orgs/{org}/properties/installations> returns one of these.

It comes from these API schemas:

=over 4

=item * C<organization-external-property-installation>

=back

=over 4

=item * new( HASH_REF )

Create a new registered installation from HASH_REF, a registered
installation as GitHub sends it. It warns about each key that is not a
registered installation field and leaves it out. If HASH_REF does not
have one of C<display_name> or C<installation>, it warns and returns
nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * display_name

A string. The display name of the installation's external custom
properties in the organization, such as C<Acme>.

=item * installation

A hash reference. The GitHub App installation that was registered,
with the key C<id>, the installation's ID.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for custom properties in an organization

L<https://docs.github.com/en/rest/orgs/custom-properties?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<organization-external-property-installation> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
