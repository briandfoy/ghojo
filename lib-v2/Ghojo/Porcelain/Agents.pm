package Ghojo::Porcelain::Agents;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Agents' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Agents - the friendly layer for coding agent secrets and variables

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for the secrets and variables
that GitHub's coding agents can use: the work that takes several of
the operations in L<Ghojo::Plumbing::Agents>. L<Ghojo> loads it. It
gives Ghojo a method for each operation in L<Ghojo::Plumbing::Agents>,
and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<agents_list_repo_secrets_p>. The twin takes the same arguments and
returns a L<Mojo::Promise> that resolves to the same result. Every
method returns a result; see L<Ghojo::Engine> for the errors a result
can have.

=head2 Methods

=over 4

=item * agents_add_selected_repo_to_org_secret( org => ORG, secret_name => NAME, repository_id => REPOSITORY_ID )

Give a repository access to an organization's agent secret. The result
has no objects.

=item * agents_add_selected_repo_to_org_variable( org => ORG, name => NAME, repository_id => REPOSITORY_ID )

Give a repository access to an organization's agent variable. The
result has no objects.

=item * agents_create_or_update_org_secret( org => ORG, secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID, visibility => VISIBILITY [, selected_repository_ids => ARRAY_REF ] )

Create or update an organization's agent secret. The result has no
objects.

=item * agents_create_or_update_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID )

Create or update a repository's agent secret. The result has no
objects.

=item * agents_create_org_variable( org => ORG, name => NAME, value => VALUE, visibility => VISIBILITY [, selected_repository_ids => ARRAY_REF ] )

Create an organization's agent variable. The result has no objects.

=item * agents_create_repo_variable( owner => OWNER, repo => REPO, name => NAME, value => VALUE )

Create a repository's agent variable. The result has no objects.

=item * agents_delete_org_secret( org => ORG, secret_name => NAME )

Delete an organization's agent secret. The result has no objects.

=item * agents_delete_org_variable( org => ORG, name => NAME )

Delete an organization's agent variable. The result has no objects.

=item * agents_delete_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME )

Delete a repository's agent secret. The result has no objects.

=item * agents_delete_repo_variable( owner => OWNER, repo => REPO, name => NAME )

Delete a repository's agent variable. The result has no objects.

=item * agents_remove_selected_repo_from_org_secret( org => ORG, secret_name => NAME, repository_id => REPOSITORY_ID )

Take a repository's access to an organization's agent secret away. The
result has no objects.

=item * agents_remove_selected_repo_from_org_variable( org => ORG, name => NAME, repository_id => REPOSITORY_ID )

Take a repository's access to an organization's agent variable away.
The result has no objects.

=item * agents_set_selected_repos_for_org_secret( org => ORG, secret_name => NAME, selected_repository_ids => ARRAY_REF )

Replace the list of repositories that can use an organization's agent
secret. The result has no objects.

=item * agents_set_selected_repos_for_org_variable( org => ORG, name => NAME, selected_repository_ids => ARRAY_REF )

Replace the list of repositories that can use an organization's agent
variable. The result has no objects.

=item * agents_update_org_variable( org => ORG, current_name => NAME [, new_name => NEW_NAME, value => VALUE, visibility => VISIBILITY, selected_repository_ids => ARRAY_REF ] )

Update an organization's agent variable NAME. NEW_NAME renames it. The
result has no objects.

=item * agents_update_repo_variable( owner => OWNER, repo => REPO, current_name => NAME [, new_name => NEW_NAME, value => VALUE ] )

Update a repository's agent variable NAME. NEW_NAME renames it. The
result has no objects.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * agents_get_org_public_key( org => ORG )

Get the key that encrypts an organization's agent secrets.

=item * agents_get_org_secret( org => ORG, secret_name => NAME )

Get an organization's agent secret, without its value.

=item * agents_get_org_variable( org => ORG, name => NAME )

Get an organization's agent variable.

=item * agents_get_repo_public_key( owner => OWNER, repo => REPO )

Get the key that encrypts a repository's agent secrets.

=item * agents_get_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME )

Get a repository's agent secret, without its value.

=item * agents_get_repo_variable( owner => OWNER, repo => REPO, name => NAME )

Get a repository's agent variable.

=item * agents_list_org_secrets( org => ORG [, per_page => N, page => N ] )

List an organization's agent secrets.

=item * agents_list_org_variables( org => ORG [, per_page => N, page => N ] )

List an organization's agent variables.

=item * agents_list_repo_organization_secrets( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

List the organization agent secrets a repository can use.

=item * agents_list_repo_organization_variables( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

List the organization agent variables a repository can use.

=item * agents_list_repo_secrets( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

List a repository's agent secrets.

=item * agents_list_repo_variables( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

List a repository's agent variables.

=item * agents_list_selected_repos_for_org_secret( org => ORG, secret_name => NAME [, page => N, per_page => N ] )

List the repositories that can use an organization's agent secret.

=item * agents_list_selected_repos_for_org_variable( org => ORG, name => NAME [, page => N, per_page => N ] )

List the repositories that can use an organization's agent variable.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Agents>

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
