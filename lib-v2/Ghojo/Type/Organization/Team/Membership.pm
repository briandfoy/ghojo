package Ghojo::Type::Organization::Team::Membership;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		role
		state
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::Team::Membership - a user's membership in a team

=head1 SYNOPSIS

	use Ghojo::Type::Organization::Team::Membership;

	my $membership = Ghojo::Type::Organization::Team::Membership->new( {
		url   => 'https://api.github.com/teams/1/memberships/octocat',
		role  => 'maintainer',
		state => 'active',
		} );

	say $membership->role;    # maintainer
	say $membership->state;   # active

=head1 DESCRIPTION

This represents one user's membership in one team: the user's role in
the team, and whether they have joined yet. It doesn't say which user
or team; you know those from the request.

GitHub sends it from
C</orgs/{org}/teams/{team_slug}/memberships/{username}>, when you get,
add, or update someone's membership in a team.

It comes from these API schemas:

=over 4

=item * C<team-membership>

=back

=over 4

=item * new( HASH_REF )

Create a new team membership from HASH_REF, a team membership as GitHub
sends it. It warns about each key that is not a team membership field
and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * role

A string. The user's role in the team: C<member> or C<maintainer>.

=item * state

A string. C<active> for a member, or C<pending> for a user who has not
accepted the invitation to the organization yet.

=item * url

A URL. The membership's API URL.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for team members

L<https://docs.github.com/en/rest/teams/members?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<team-membership> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
