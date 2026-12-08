package Ghojo::Type::Organization::Role;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		base_role
		created_at
		description
		id
		name
		organization
		permissions
		source
		updated_at
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::Role - a custom role in an organization

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<organization-role>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * base_role

One of C<read>, C<triage>, C<moderate>, C<write>, C<maintain>, C<admin>. The system role from which this role inherits permissions.

=item * created_at

A timestamp. The date and time the role was created.

=item * description

A string. A short description about who this role is for or what permissions it grants.

=item * id

An integer. The unique identifier of the role.

=item * name

A string. The name of the role.

=item * organization

A L<Ghojo::Type::User>. A GitHub user.

=item * permissions

A list of string. A list of permissions included in this role.

=item * source

One of C<Organization>, C<Enterprise>, C<Predefined>. Source answers the question, "where did this role come from?".

=item * updated_at

A timestamp. The date and time the role was last updated.

=back

=head2 Contains

These fields hold other types:

=over 4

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
