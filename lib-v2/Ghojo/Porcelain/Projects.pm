package Ghojo::Porcelain::Projects;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Projects' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Projects - the friendly layer for GitHub Projects

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for GitHub Projects, their
fields, items and views: the work that takes several of the
operations in L<Ghojo::Plumbing::Projects>. L<Ghojo> loads it. It
gives Ghojo a method for each operation in
L<Ghojo::Plumbing::Projects>, and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<projects_list_for_org_p>. The twin takes the same arguments and
returns a L<Mojo::Promise> that resolves to the same result. Every
method returns a result; see L<Ghojo::Engine> for the errors a result
can have.

=head2 Methods

=over 4

=item * projects_add_field_for_org( org => ORG, project_number => NUMBER [, issue_field_id => ID, name => NAME, data_type => TYPE, single_select_options => ARRAY_REF, iteration_configuration => HASH_REF ] )

Add a field to an organization's project, and get it as a
L<Ghojo::Type::Project::Field>. Give either C<issue_field_id> or a
C<name> and C<data_type>, but not both.

=item * projects_add_field_for_user( username => USERNAME, project_number => NUMBER, name => NAME, data_type => TYPE [, single_select_options => ARRAY_REF, iteration_configuration => HASH_REF ] )

Add a field to a user's project, and get it as a
L<Ghojo::Type::Project::Field>.

=item * projects_add_item_for_org( org => ORG, project_number => NUMBER, type => TYPE [, id => ID, owner => OWNER, repo => REPO, number => NUMBER ] )

Add an issue or pull request to an organization's project, and get
the item as a L<Ghojo::Type::Project::Item>. Give either C<id> or all
of C<owner>, C<repo> and C<number>, but not both.

=item * projects_add_item_for_user( username => USERNAME, project_number => NUMBER, type => TYPE [, id => ID, owner => OWNER, repo => REPO, number => NUMBER ] )

Add an issue or pull request to a user's project, and get the item as
a L<Ghojo::Type::Project::Item>. Give either C<id> or all of
C<owner>, C<repo> and C<number>, but not both.

=item * projects_create_draft_item_for_authenticated_user( user_id => ID, project_number => NUMBER, title => TITLE [, body => TEXT ] )

Add a draft issue to a user's project, and get the item as a
L<Ghojo::Type::Project::Item>.

=item * projects_create_draft_item_for_org( org => ORG, project_number => NUMBER, title => TITLE [, body => TEXT ] )

Add a draft issue to an organization's project, and get the item as a
L<Ghojo::Type::Project::Item>.

=item * projects_create_view_for_org( org => ORG, project_number => NUMBER, name => NAME, layout => LAYOUT [, filter => FILTER, visible_fields => ARRAY_REF, sort_by => ARRAY_REF, group_by => ARRAY_REF, vertical_group_by => ARRAY_REF ] )

Add a view to an organization's project, and get it as a
L<Ghojo::Type::Project::View>.

=item * projects_create_view_for_user( user_id => ID, project_number => NUMBER, name => NAME, layout => LAYOUT [, filter => FILTER, visible_fields => ARRAY_REF, sort_by => ARRAY_REF, group_by => ARRAY_REF, vertical_group_by => ARRAY_REF ] )

Add a view to a user's project, and get it as a
L<Ghojo::Type::Project::View>.

=item * projects_delete_item_for_org( org => ORG, project_number => NUMBER, item_id => ID )

Remove an item from an organization's project. GitHub returns no
message body.

=item * projects_delete_item_for_user( username => USERNAME, project_number => NUMBER, item_id => ID )

Remove an item from a user's project. GitHub returns no message body.

=item * projects_update_item_for_org( org => ORG, project_number => NUMBER, item_id => ID, fields => ARRAY_REF )

Change the field values of an item in an organization's project, and
get the item as a L<Ghojo::Type::Project::Item>.

=item * projects_update_item_for_user( username => USERNAME, project_number => NUMBER, item_id => ID, fields => ARRAY_REF )

Change the field values of an item in a user's project, and get the
item as a L<Ghojo::Type::Project::Item>.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * projects_get_field_for_org( org => ORG, project_number => NUMBER, field_id => ID )

Get a field of an organization's project.

=item * projects_get_field_for_user( username => USERNAME, project_number => NUMBER, field_id => ID )

Get a field of a user's project.

=item * projects_get_for_org( org => ORG, project_number => NUMBER )

Get an organization's project.

=item * projects_get_for_user( username => USERNAME, project_number => NUMBER )

Get a user's project.

=item * projects_get_org_item( org => ORG, project_number => NUMBER, item_id => ID [, fields => FIELD_IDS ] )

Get an item in an organization's project.

=item * projects_get_user_item( username => USERNAME, project_number => NUMBER, item_id => ID [, fields => FIELD_IDS ] )

Get an item in a user's project.

=item * projects_list_fields_for_org( org => ORG, project_number => NUMBER [, per_page => N, before => CURSOR, after => CURSOR ] )

List the fields of an organization's project.

=item * projects_list_fields_for_user( username => USERNAME, project_number => NUMBER [, per_page => N, before => CURSOR, after => CURSOR ] )

List the fields of a user's project.

=item * projects_list_for_org( org => ORG [, q => QUERY, before => CURSOR, after => CURSOR, per_page => N ] )

List the projects an organization owns.

=item * projects_list_for_user( username => USERNAME [, q => QUERY, before => CURSOR, after => CURSOR, per_page => N ] )

List the projects a user owns.

=item * projects_list_items_for_org( org => ORG, project_number => NUMBER [, q => QUERY, fields => FIELD_IDS, before => CURSOR, after => CURSOR, per_page => N ] )

List the items in an organization's project.

=item * projects_list_items_for_user( username => USERNAME, project_number => NUMBER [, before => CURSOR, after => CURSOR, per_page => N, q => QUERY, fields => FIELD_IDS ] )

List the items in a user's project.

=item * projects_list_view_items_for_org( org => ORG, project_number => NUMBER, view_number => NUMBER [, fields => FIELD_IDS, before => CURSOR, after => CURSOR, per_page => N ] )

List the items an organization project's view shows.

=item * projects_list_view_items_for_user( username => USERNAME, project_number => NUMBER, view_number => NUMBER [, fields => FIELD_IDS, before => CURSOR, after => CURSOR, per_page => N ] )

List the items a user project's view shows.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Projects>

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
