package Ghojo::Type::Organization::Invitation;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		created_at
		email
		failed_at
		failed_reason
		id
		invitation_source
		invitation_teams_url
		inviter
		login
		node_id
		role
		team_count
		);
	}

sub _user_fields ( $class ) { qw(inviter) }

sub _datetime_fields ( $class ) { qw(created_at failed_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::Invitation - an invitation to join an organization

=head1 SYNOPSIS

	use Ghojo::Type::Organization::Invitation;

	my $invitation = Ghojo::Type::Organization::Invitation->new( {
		id         => 1,
		login      => 'monalisa',
		role       => 'direct_member',
		created_at => '2016-11-30T14:46:10Z',
		inviter    => { login => 'octocat', id => 1 },
		} );

	say $invitation->login;                     # monalisa
	say $invitation->inviter->login;            # octocat
	say $invitation->created_at->as_utc_string; # 2016-11-30T14:46:10Z

=head1 DESCRIPTION

This represents an invitation for someone to join an organization. An
organization owner invites a GitHub user by ID, or anyone by email
address, and can add the invitee to teams at the same time.

GitHub sends it from C</orgs/{org}/invitations>, for the pending
invitations or for one you create, and from
C</orgs/{org}/failed_invitations>, for the ones that failed. A team
lists its pending invitations in the same shape, from
C</orgs/{org}/teams/{team_slug}/invitations>.

It comes from these API schemas:

=over 4

=item * C<organization-invitation>

=back

=over 4

=item * new( HASH_REF )

Create a new invitation from HASH_REF, an invitation as GitHub sends
it. It warns about each key that is not an invitation field and leaves
it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the invitation was sent.

=item * email

A string. The address the invitation went to, or C<undef> if it went
to a GitHub user by ID.

=item * failed_at

A L<Ghojo::Type::Value::DateTime>. When the invitation failed, or
C<undef> if it hasn't.

=item * failed_reason

A string. Why the invitation failed, or C<undef> if it hasn't.

=item * id

An integer. The invitation's ID.

=item * invitation_source

A string. How the invitation was made: C<member> for one that a person
sent, or C<scim> for one that an identity provider sent.

=item * invitation_teams_url

A URL. The API URL for the teams the invitation adds the invitee to.

=item * inviter

A L<Ghojo::Type::User>. Who sent the invitation.

=item * login

A string. The invitee's login, or C<undef> if the invitee is not a
GitHub user.

=item * node_id

A string. The invitation's ID in GitHub's GraphQL API.

=item * role

A string. The role the invitee gets: C<direct_member>, C<admin>,
C<billing_manager>, or C<hiring_manager>.

=item * team_count

An integer. How many teams the invitation adds the invitee to.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::User>

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * Inviting users to join your organization

L<https://docs.github.com/en/organizations/managing-membership-in-your-organization/inviting-users-to-join-your-organization>

=item * The REST endpoints for organization members

L<https://docs.github.com/en/rest/orgs/members?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<organization-invitation> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
