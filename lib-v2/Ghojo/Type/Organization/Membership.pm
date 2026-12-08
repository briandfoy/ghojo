package Ghojo::Type::Organization::Membership;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		direct_membership
		enterprise_teams_providing_indirect_membership
		organization
		organization_url
		permissions
		role
		state
		url
		user
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::Membership - a user's membership in an organization

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<org-membership>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * direct_membership

A boolean. Whether the user has direct membership in the organization.

=item * enterprise_teams_providing_indirect_membership

A list of string. The slugs of the enterprise teams providing the user with indirect membership in the organization.

=item * organization

A L<Ghojo::Type::Organization>. A GitHub organization.

=item * organization_url

A URL.

=item * permissions

An object.

=item * role

One of C<admin>, C<member>, C<billing_manager>. The user's membership type in the organization.

=item * state

One of C<active>, C<pending>. The state of the member in the organization.

=item * url

A URL.

=item * user

A L<Ghojo::Type::User>. A GitHub user.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Organization>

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
