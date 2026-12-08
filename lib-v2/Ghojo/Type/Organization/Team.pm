package Ghojo::Type::Organization::Team;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		access_source
		created_at
		description
		enterprise_id
		html_url
		id
		ldap_dn
		members_count
		members_url
		name
		node_id
		notification_setting
		organization
		organization_id
		parent
		permission
		permissions
		privacy
		repos_count
		repositories_url
		slug
		type
		updated_at
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::Team - a team in an organization

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<team>

=item * C<team-simple>

=item * C<nullable-team-simple>

=item * C<team-full>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * access_source

One of C<direct>, C<organization>, C<enterprise>. How the team's access to the repository was granted. Only in C<team>.

=item * created_at

A timestamp. Only in C<team-full>.

=item * description

A string.

=item * enterprise_id

An integer. Unique identifier of the enterprise to which this team belongs.

=item * html_url

A URL.

=item * id

An integer.

=item * ldap_dn

A string. Distinguished Name (DN) that team maps to within LDAP environment. Not in C<team>.

=item * members_count

An integer. Only in C<team-full>.

=item * members_url

A string.

=item * name

A string.

=item * node_id

A string.

=item * notification_setting

A string.

=item * organization

A L<Ghojo::Type::Organization>. Team Organization. Only in C<team-full>.

=item * organization_id

An integer. Unique identifier of the organization to which this team belongs.

=item * parent

A L<Ghojo::Type::Organization::Team>. Groups of organization members that gives permissions on specified repositories. Only in C<team>, C<team-full>.

=item * permission

A string.

=item * permissions

An object. Only in C<team>.

=item * privacy

A string.

=item * repos_count

An integer. Only in C<team-full>.

=item * repositories_url

A URL.

=item * slug

A string.

=item * type

One of C<enterprise>, C<organization>. The ownership type of the team.

=item * updated_at

A timestamp. Only in C<team-full>.

=item * url

A URL.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Organization>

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
