package Ghojo::Porcelain::Teams;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Teams' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Teams - the friendly layer for teams

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for an organization's teams,
their members, and their repositories: the work that takes several of
the operations in L<Ghojo::Plumbing::Teams>. L<Ghojo> loads it. It
gives Ghojo a method for each operation in L<Ghojo::Plumbing::Teams>,
and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<teams_list_p>. The twin takes the same arguments and returns a
L<Mojo::Promise> that resolves to the same result. Every method
returns a result; see L<Ghojo::Engine> for the errors a result can
have.

=head2 Methods

=over 4

=item * teams_add_member_legacy( team_id => ID, username => USERNAME )

Add an organization member to a team (closing down).

=item * teams_add_or_update_membership_for_user_in_org( org => ORG, team_slug => SLUG, username => USERNAME [, role => ROLE ] )

Add a user to a team, or change their role on it, and get the
membership as a L<Ghojo::Type::Organization::Team::Membership>.

=item * teams_add_or_update_membership_for_user_legacy( team_id => ID, username => USERNAME [, role => ROLE ] )

Add a user to a team by the team's ID, or change their role, and get
the membership as a L<Ghojo::Type::Organization::Team::Membership>
(closing down).

=item * teams_add_or_update_repo_permissions_in_org( org => ORG, team_slug => SLUG, owner => OWNER, repo => REPO [, permission => PERMISSION ] )

Give a team access to a repository, or change its access.

=item * teams_add_or_update_repo_permissions_legacy( team_id => ID, owner => OWNER, repo => REPO [, permission => PERMISSION ] )

Give a team, by its ID, access to a repository (closing down).

=item * teams_create( org => ORG, name => NAME [, description => TEXT, maintainers => ARRAY_REF, repo_names => ARRAY_REF, privacy => PRIVACY, notification_setting => SETTING, parent_team_id => ID, parent_team_slug => SLUG ] )

Create a team, and get it as a L<Ghojo::Type::Organization::Team>.

=item * teams_delete_in_org( org => ORG, team_slug => SLUG )

Delete a team.

=item * teams_delete_legacy( team_id => ID )

Delete a team by its ID (closing down).

=item * teams_remove_member_legacy( team_id => ID, username => USERNAME )

Remove a user from a team (closing down).

=item * teams_remove_membership_for_user_in_org( org => ORG, team_slug => SLUG, username => USERNAME )

Remove a user from a team.

=item * teams_remove_membership_for_user_legacy( team_id => ID, username => USERNAME )

Remove a user from a team by the team's ID (closing down).

=item * teams_remove_repo_in_org( org => ORG, team_slug => SLUG, owner => OWNER, repo => REPO )

Remove a repository from a team.

=item * teams_remove_repo_legacy( team_id => ID, owner => OWNER, repo => REPO )

Remove a repository from a team by the team's ID (closing down).

=item * teams_update_in_org( org => ORG, team_slug => SLUG [, name => NAME, description => TEXT, privacy => PRIVACY, notification_setting => SETTING, permission => PERMISSION, parent_team_id => ID, parent_team_slug => SLUG ] )

Update a team.

=item * teams_update_legacy( team_id => ID, name => NAME [, description => TEXT, privacy => PRIVACY, notification_setting => SETTING, permission => PERMISSION, parent_team_id => ID, parent_team_slug => SLUG ] )

Update a team by its ID (closing down).

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * teams_check_permissions_for_repo_in_org( org => ORG, team_slug => SLUG, owner => OWNER, repo => REPO )

Whether a team has any permission on a repository.

=item * teams_check_permissions_for_repo_legacy( team_id => ID, owner => OWNER, repo => REPO )

Whether a team, by its ID, has any permission on a repository (closing
down).

=item * teams_get_by_name( org => ORG, team_slug => SLUG )

Get a team by its slug.

=item * teams_get_legacy( team_id => ID )

Get a team by its ID (closing down).

=item * teams_get_member_legacy( team_id => ID, username => USERNAME )

Whether a user is a member of a team (closing down).

=item * teams_get_membership_for_user_in_org( org => ORG, team_slug => SLUG, username => USERNAME )

Get a user's membership in a team.

=item * teams_get_membership_for_user_legacy( team_id => ID, username => USERNAME )

Get a user's membership in a team by the team's ID (closing down).

=item * teams_list( org => ORG [, team_type => TYPE, per_page => N, page => N ] )

List the organization's teams.

=item * teams_list_child_in_org( org => ORG, team_slug => SLUG [, per_page => N, page => N ] )

List a team's child teams.

=item * teams_list_child_legacy( team_id => ID [, per_page => N, page => N ] )

List a team's child teams by its ID (closing down).

=item * teams_list_for_authenticated_user( [ per_page => N, page => N ] )

List the token user's teams in every organization.

=item * teams_list_members_in_org( org => ORG, team_slug => SLUG [, role => ROLE, per_page => N, page => N ] )

List a team's members.

=item * teams_list_members_legacy( team_id => ID [, role => ROLE, per_page => N, page => N ] )

List a team's members by its ID (closing down).

=item * teams_list_pending_invitations_in_org( org => ORG, team_slug => SLUG [, per_page => N, page => N ] )

List a team's pending invitations.

=item * teams_list_pending_invitations_legacy( team_id => ID [, per_page => N, page => N ] )

List a team's pending invitations by its ID (closing down).

=item * teams_list_repos_in_org( org => ORG, team_slug => SLUG [, per_page => N, page => N ] )

List a team's repositories.

=item * teams_list_repos_legacy( team_id => ID [, per_page => N, page => N ] )

List a team's repositories by its ID (closing down).

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Teams>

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
