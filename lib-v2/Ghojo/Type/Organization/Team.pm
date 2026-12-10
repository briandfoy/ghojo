package Ghojo::Type::Organization::Team;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Ghojo::Type::Organization;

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

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::Team - a team in an organization

=head1 SYNOPSIS

	use Ghojo::Type::Organization::Team;

	my $team = Ghojo::Type::Organization::Team->new( {
		id     => 1,
		name   => 'Justice League',
		slug   => 'justice-league',
		parent => { id => 2, name => 'Heroes', slug => 'heroes' },
		} );

	say $team->slug;           # justice-league
	say $team->parent->name;   # Heroes

=head1 DESCRIPTION

This represents a team: a group of an organization's members that
gets access to repositories together. A team can sit inside a parent
team.

GitHub sends a team in three sizes. A team inside another record, such
as a team's C<parent> or the teams with an organization role, is the
smallest: the IDs, the names, and URLs. Lists of teams, such as
C</orgs/{org}/teams> or a repository's teams, add C<parent>, and a
repository's teams add C<permissions> and C<access_source>. Getting,
creating, or updating one team, as with
C</orgs/{org}/teams/{team_slug}>, sends the full record, which adds
counts, timestamps, and the C<organization>.

It comes from these API schemas:

=over 4

=item * C<team>

=item * C<team-simple>

=item * C<nullable-team-simple>

=item * C<team-full>

=back

=over 4

=item * new( HASH_REF )

Create a new team from HASH_REF, a team as GitHub sends it. It warns
about each key that is not a team field and leaves it out.

=cut

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{organization} = Ghojo::Type::Organization->new( $data{organization} )
		if defined $data{organization};

	$data{parent} = $class->new( $data{parent} )
		if defined $data{parent};

	$class->SUPER::new( \%data );
	}

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * access_source

A string. How the team got access to a repository: C<direct>,
C<organization>, or C<enterprise>. Only when a repository lists its
teams.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the team was created. Only in
the full record.

=item * description

A string. The team's description, or C<undef> if it has none.

=item * enterprise_id

An integer. The ID of the enterprise that owns the team. Only for an
enterprise team.

=item * html_url

A URL. The team's page on GitHub.

=item * id

An integer. The team's numeric ID.

=item * ldap_dn

A string. The LDAP distinguished name the team maps to, on GitHub
Enterprise Server with LDAP sync. Not in lists of teams.

=item * members_count

An integer. How many members the team has. Only in the full record.

=item * members_url

A URL template for the team's members, such as
C<https://api.github.com/organizations/1/team/1/members{/member}>.

=item * name

A string. The team's name, such as C<Justice League>.

=item * node_id

A string. The team's ID in GitHub's GraphQL API.

=item * notification_setting

A string. Whether members get notified when someone mentions the team:
C<notifications_enabled> or C<notifications_disabled>.

=item * organization

A L<Ghojo::Type::Organization>. The organization the team belongs to.
Only in the full record.

=item * organization_id

An integer. The ID of the organization the team belongs to.

=item * parent

A L<Ghojo::Type::Organization::Team>, in the smallest record. The
team's parent team, or C<undef> if it has none. Not in the smallest
record.

=item * permission

A string. The team's permission on a repository, such as C<pull>,
C<push>, or C<admin>. For a team outside a repository's context, it is
a default that GitHub has deprecated.

=item * permissions

A hash reference of what the team can do in a repository, with the
booleans C<pull>, C<triage>, C<push>, C<maintain>, and C<admin>. Only
when a repository lists its teams.

=item * privacy

A string. Who can see the team: C<closed>, which every member of the
organization can see, or C<secret>, which only its members and the
organization's owners can see.

=item * repos_count

An integer. How many repositories the team can use. Only in the full
record.

=item * repositories_url

A URL. The API URL for the team's repositories.

=item * slug

A string. The team's name in URLs, such as C<justice-league>.

=item * type

A string. Who owns the team: C<organization> or C<enterprise>.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the team was last updated. Only
in the full record.

=item * url

A URL. The team's API URL.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Organization>

=item * L<Ghojo::Type::Organization::Team>

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * About teams

L<https://docs.github.com/en/organizations/organizing-members-into-teams/about-teams>

=item * The REST endpoints for teams

L<https://docs.github.com/en/rest/teams/teams?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<team>, C<team-simple>, C<nullable-team-simple>, and C<team-full> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
