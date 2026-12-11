package Ghojo::Porcelain::CopilotSpaces;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::CopilotSpaces' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::CopilotSpaces - the friendly layer for Copilot Spaces

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for Copilot Spaces, their
collaborators, and their resources: the work that takes several of the
operations in L<Ghojo::Plumbing::CopilotSpaces>. L<Ghojo> loads it. It
gives Ghojo a method for each operation in
L<Ghojo::Plumbing::CopilotSpaces>, and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<copilot_spaces_list_for_org_p>. The twin takes the same arguments
and returns a L<Mojo::Promise> that resolves to the same result. Every
method returns a result; see L<Ghojo::Engine> for the errors a result
can have.

=head2 Methods

=over 4

=item * copilot_spaces_add_collaborator_for_org( org => ORG, space_number => NUMBER, actor_type => TYPE, actor_identifier => IDENTIFIER, role => ROLE )

Add a user or team to an organization's Copilot Space.

=item * copilot_spaces_add_collaborator_for_user( username => USERNAME, space_number => NUMBER, actor_type => TYPE, actor_identifier => IDENTIFIER, role => ROLE )

Add a user to a user's Copilot Space.

=item * copilot_spaces_create_for_org( org => ORG, name => NAME [, description => TEXT, general_instructions => TEXT, base_role => ROLE, resources_attributes => ARRAY_REF ] )

Create a Copilot Space for an organization.

=item * copilot_spaces_create_for_user( username => USERNAME, name => NAME [, description => TEXT, general_instructions => TEXT, base_role => ROLE, resources_attributes => ARRAY_REF ] )

Create a Copilot Space for the token user.

=item * copilot_spaces_create_resource_for_org( org => ORG, space_number => NUMBER, resource_type => TYPE, metadata => HASH_REF )

Attach a resource to an organization's Copilot Space.

=item * copilot_spaces_create_resource_for_user( username => USERNAME, space_number => NUMBER, resource_type => TYPE, metadata => HASH_REF )

Attach a resource to a user's Copilot Space.

=item * copilot_spaces_delete_for_org( org => ORG, space_number => NUMBER )

Delete an organization's Copilot Space.

=item * copilot_spaces_delete_for_user( username => USERNAME, space_number => NUMBER )

Delete one of the token user's Copilot Spaces.

=item * copilot_spaces_delete_resource_for_org( org => ORG, space_number => NUMBER, space_resource_id => ID )

Remove a resource from an organization's Copilot Space.

=item * copilot_spaces_delete_resource_for_user( username => USERNAME, space_number => NUMBER, space_resource_id => ID )

Remove a resource from a user's Copilot Space.

=item * copilot_spaces_remove_collaborator_for_org( org => ORG, space_number => NUMBER, actor_type => TYPE, actor_identifier => IDENTIFIER )

Remove a user or team from an organization's Copilot Space.

=item * copilot_spaces_remove_collaborator_for_user( username => USERNAME, space_number => NUMBER, actor_type => TYPE, actor_identifier => IDENTIFIER )

Remove a user from a user's Copilot Space.

=item * copilot_spaces_update_collaborator_for_org( org => ORG, space_number => NUMBER, actor_type => TYPE, actor_identifier => IDENTIFIER, role => ROLE )

Change a collaborator's role on an organization's Copilot Space.

=item * copilot_spaces_update_collaborator_for_user( username => USERNAME, space_number => NUMBER, actor_type => TYPE, actor_identifier => IDENTIFIER, role => ROLE )

Change a collaborator's role on a user's Copilot Space.

=item * copilot_spaces_update_for_org( org => ORG, space_number => NUMBER [, name => NAME, description => TEXT, general_instructions => TEXT, base_role => ROLE, resources_attributes => ARRAY_REF ] )

Change an organization's Copilot Space.

=item * copilot_spaces_update_for_user( username => USERNAME, space_number => NUMBER [, name => NAME, description => TEXT, general_instructions => TEXT, base_role => ROLE, resources_attributes => ARRAY_REF ] )

Change one of the token user's Copilot Spaces.

=item * copilot_spaces_update_resource_for_org( org => ORG, space_number => NUMBER, space_resource_id => ID [, metadata => HASH_REF ] )

Change a resource attached to an organization's Copilot Space.

=item * copilot_spaces_update_resource_for_user( username => USERNAME, space_number => NUMBER, space_resource_id => ID [, metadata => HASH_REF ] )

Change a resource attached to a user's Copilot Space.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * copilot_spaces_get_for_org( org => ORG, space_number => NUMBER )

Get an organization's Copilot Space.

=item * copilot_spaces_get_for_user( username => USERNAME, space_number => NUMBER )

Get a user's Copilot Space.

=item * copilot_spaces_get_resource_for_org( org => ORG, space_number => NUMBER, space_resource_id => ID )

Get a resource attached to an organization's Copilot Space.

=item * copilot_spaces_get_resource_for_user( username => USERNAME, space_number => NUMBER, space_resource_id => ID )

Get a resource attached to a user's Copilot Space.

=item * copilot_spaces_list_collaborators_for_org( org => ORG, space_number => NUMBER )

List the users and teams on an organization's Copilot Space.

=item * copilot_spaces_list_collaborators_for_user( username => USERNAME, space_number => NUMBER )

List the users on a user's Copilot Space.

=item * copilot_spaces_list_for_org( org => ORG [, per_page => N, before => CURSOR, after => CURSOR ] )

List an organization's Copilot Spaces.

=item * copilot_spaces_list_for_user( username => USERNAME [, per_page => N, before => CURSOR, after => CURSOR ] )

List a user's Copilot Spaces.

=item * copilot_spaces_list_resources_for_org( org => ORG, space_number => NUMBER )

List the resources attached to an organization's Copilot Space.

=item * copilot_spaces_list_resources_for_user( username => USERNAME, space_number => NUMBER )

List the resources attached to a user's Copilot Space.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::CopilotSpaces>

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
