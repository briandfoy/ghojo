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

sub _user_fields ( $class ) { qw(organization) }

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::Role - a role in an organization

=head1 SYNOPSIS

	use Ghojo::Type::Organization::Role;

	my $role = Ghojo::Type::Organization::Role->new( {
		id          => 8030,
		name        => 'Security Engineer',
		base_role   => 'maintain',
		permissions => [ 'delete_alerts_code_scanning' ],
		created_at  => '2022-07-04T22:19:11Z',
		} );

	say $role->name;              # Security Engineer
	say $role->permissions->[0];  # delete_alerts_code_scanning

=head1 DESCRIPTION

This represents an organization role: a named set of permissions that
an organization's owners can give to members and teams, across all of
the organization's repositories. GitHub predefines some roles, and an
organization or its enterprise can define more.

GitHub sends it from C</orgs/{org}/organization-roles>, which lists the
roles, and from C</orgs/{org}/organization-roles/{role_id}>, which gets
one.

It comes from these API schemas:

=over 4

=item * C<organization-role>

=back

=over 4

=item * new( HASH_REF )

Create a new role from HASH_REF, a role as GitHub sends it. It warns
about each key that is not a role field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * base_role

A string. The repository role this role starts from, such as C<read>,
C<triage>, C<moderate>, C<write>, C<maintain>, or C<admin>, or C<undef>
if it has none.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the role was created.

=item * description

A string. Who the role is for or what it allows, or C<undef> if it has
no description.

=item * id

An integer. The role's ID.

=item * name

A string. The role's name.

=item * organization

A L<Ghojo::Type::User>. The organization that defined the role, in the
shape GitHub uses for a user, or C<undef> for a predefined role.

=item * permissions

An array reference of strings. The permissions the role adds to its
C<base_role>.

=item * source

A string. Where the role came from: C<Organization>, C<Enterprise>, or
C<Predefined>, or C<undef> if GitHub doesn't say.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the role was last updated.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::User>

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * About custom organization roles

L<https://docs.github.com/en/organizations/managing-peoples-access-to-your-organization-with-roles/about-custom-organization-roles>

=item * The REST endpoints for organization roles

L<https://docs.github.com/en/rest/orgs/organization-roles?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<organization-role> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
