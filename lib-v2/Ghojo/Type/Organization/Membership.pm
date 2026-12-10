package Ghojo::Type::Organization::Membership;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Ghojo::Type::Organization;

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

sub _user_fields ( $class ) { qw(user) }

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::Membership - a user's membership in an organization

=head1 SYNOPSIS

	use Ghojo::Type::Organization::Membership;

	my $membership = Ghojo::Type::Organization::Membership->new( {
		state        => 'active',
		role         => 'admin',
		organization => { login => 'octocat', id => 1 },
		user         => { login => 'defunkt', id => 2 },
		} );

	say $membership->role;                  # admin
	say $membership->organization->login;   # octocat
	say $membership->user->login;           # defunkt

=head1 DESCRIPTION

This represents one user's membership in one organization: whether the
user has joined yet, and what role they have there.

GitHub sends it from C</orgs/{org}/memberships/{username}>, when you
get or set someone's membership, and from C</user/memberships/orgs>
and C</user/memberships/orgs/{org}>, for your own memberships.

It comes from these API schemas:

=over 4

=item * C<org-membership>

=back

=over 4

=item * new( HASH_REF )

Create a new membership from HASH_REF, a membership as GitHub sends it.
It warns about each key that is not a membership field and leaves it
out.

=cut

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{organization} = Ghojo::Type::Organization->new( $data{organization} )
		if defined $data{organization};

	$class->SUPER::new( \%data );
	}

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * direct_membership

A boolean. Whether the user is a member of the organization itself,
rather than only through an enterprise team.

=item * enterprise_teams_providing_indirect_membership

An array reference of strings. The slugs of the enterprise teams that
make the user a member, up to 100 of them.

=item * organization

A L<Ghojo::Type::Organization>, in the short record. The organization.

=item * organization_url

A URL. The organization's API URL.

=item * permissions

A hash reference of what the member can do, with the boolean
C<can_create_repository>. Only for your own membership.

=item * role

A string. The user's role in the organization: C<admin>, C<member>, or
C<billing_manager>.

=item * state

A string. C<active> for a member, or C<pending> for a user who has not
accepted the invitation yet.

=item * url

A URL. The membership's API URL.

=item * user

A L<Ghojo::Type::User>. The member.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Organization>

=item * L<Ghojo::Type::User>

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for organization members

L<https://docs.github.com/en/rest/orgs/members?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<org-membership> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
