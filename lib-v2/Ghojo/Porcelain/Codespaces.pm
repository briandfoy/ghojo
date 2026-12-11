package Ghojo::Porcelain::Codespaces;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Codespaces' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Codespaces - the friendly layer for Codespaces

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for Codespaces: the work that
takes several of the operations in L<Ghojo::Plumbing::Codespaces>.
L<Ghojo> loads it. It gives Ghojo a method for each operation in
L<Ghojo::Plumbing::Codespaces>, and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<codespaces_get_repo_secret_p>. The twin takes the same arguments and
returns a L<Mojo::Promise> that resolves to the same result. Every
method returns a result; see L<Ghojo::Engine> for the errors a result
can have.

=head2 Methods

=over 4

=item * codespaces_create_for_authenticated_user( [ repository_id => ID, ref => REF, location => LOCATION, geo => GEO, client_ip => IP, machine => MACHINE, devcontainer_path => PATH, multi_repo_permissions_opt_out => BOOLEAN, working_directory => DIR, idle_timeout_minutes => MINUTES, display_name => NAME, retention_period_minutes => MINUTES, pull_request => HASH_REF ] )

Create a codespace for the token user, as a
L<Ghojo::Type::Codespace>. Give exactly one of C<repository_id> or
C<pull_request>, a hash reference with C<pull_request_number> and
C<repository_id>; without one, or with both, nothing is sent. With a
202, GitHub hasn't finished making the codespace and keeps trying
later.

=item * codespaces_create_with_pr_for_authenticated_user( owner => OWNER, repo => REPO, pull_number => NUMBER [, location => LOCATION, geo => GEO, client_ip => IP, machine => MACHINE, devcontainer_path => PATH, multi_repo_permissions_opt_out => BOOLEAN, working_directory => DIR, idle_timeout_minutes => MINUTES, display_name => NAME, retention_period_minutes => MINUTES ] )

Create a codespace for the token user from the pull request NUMBER,
as a L<Ghojo::Type::Codespace>. With a 202, GitHub hasn't finished
making the codespace and keeps trying later.

=item * codespaces_create_with_repo_for_authenticated_user( owner => OWNER, repo => REPO [, ref => REF, location => LOCATION, geo => GEO, client_ip => IP, machine => MACHINE, devcontainer_path => PATH, multi_repo_permissions_opt_out => BOOLEAN, working_directory => DIR, idle_timeout_minutes => MINUTES, display_name => NAME, retention_period_minutes => MINUTES ] )

Create a codespace for the token user in the repository, as a
L<Ghojo::Type::Codespace>. With a 202, GitHub hasn't finished making
the codespace and keeps trying later.

=item * codespaces_delete_codespaces_access_users( org => ORG, selected_usernames => ARRAY_REF )

Take users away from the organization's Codespaces access, so the
organization no longer pays for their codespaces. This response
returns no message body.

=item * codespaces_delete_for_authenticated_user( codespace_name => CODESPACE )

Delete the token user's codespace CODESPACE. GitHub answers before
the codespace is gone, and deletes it later. The success holds
nothing.

=item * codespaces_delete_from_organization( org => ORG, username => USERNAME, codespace_name => CODESPACE )

Delete the organization member's codespace CODESPACE. GitHub answers
before the codespace is gone, and deletes it later. The success holds
nothing.

=item * codespaces_export_for_authenticated_user( codespace_name => CODESPACE )

Start an export of the token user's codespace CODESPACE, and get a
L<Ghojo::Type::Codespace::ExportDetails> that says where to check on
it. GitHub finishes the export later.

=item * codespaces_get_org_public_key( org => ORG )

Get the key that encrypts the organization's Codespaces secrets, as a
L<Ghojo::Type::Secret::PublicKey>.

=item * codespaces_get_org_secret( org => ORG, secret_name => NAME )

Get the organization's Codespaces secret NAME, without its value, as a
L<Ghojo::Type::Secret>.

=item * codespaces_get_public_key_for_authenticated_user

Get the key that encrypts the token user's Codespaces secrets, as a
L<Ghojo::Type::Secret::PublicKey>.

=item * codespaces_get_repo_public_key( owner => OWNER, repo => REPO )

Get the key that encrypts the repository's Codespaces secrets, as a
L<Ghojo::Type::Secret::PublicKey>.

=item * codespaces_get_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME )

Get the repository's Codespaces secret NAME, without its value, as a
L<Ghojo::Type::Secret>.

=item * codespaces_get_secret_for_authenticated_user( secret_name => NAME )

Get the token user's Codespaces secret NAME, without its value, as a
L<Ghojo::Type::Secret>.

=item * codespaces_list_org_secrets( org => ORG [, per_page => COUNT, page => PAGE ] )

List the organization's Codespaces secrets, as a list of
L<Ghojo::Type::Secret> objects.

=item * codespaces_list_repo_secrets( owner => OWNER, repo => REPO [, per_page => COUNT, page => PAGE ] )

List the repository's Codespaces secrets, as a list of
L<Ghojo::Type::Secret> objects.

=item * codespaces_list_secrets_for_authenticated_user( [ per_page => COUNT, page => PAGE ] )

List the token user's Codespaces secrets, as a list of
L<Ghojo::Type::Secret> objects.

=item * codespaces_publish_for_authenticated_user( codespace_name => CODESPACE [, name => NAME, private => BOOLEAN ] )

Create a repository from the token user's unpublished codespace
CODESPACE, and get the L<Ghojo::Type::Codespace> with its new
repository.

=item * codespaces_set_codespaces_access( org => ORG, visibility => VISIBILITY [, selected_usernames => ARRAY_REF ] )

Set who in an organization can use Codespaces. GitHub requires
SELECTED_USERNAMES when VISIBILITY is C<selected_members>. This
response returns no message body.

=item * codespaces_set_codespaces_access_users( org => ORG, selected_usernames => ARRAY_REF )

Add users to the organization's Codespaces access, so the
organization pays for their codespaces. This response returns no
message body.

=item * codespaces_start_for_authenticated_user( codespace_name => CODESPACE )

Start the token user's codespace CODESPACE, and get it as a
L<Ghojo::Type::Codespace>.

=item * codespaces_stop_for_authenticated_user( codespace_name => CODESPACE )

Stop the token user's codespace CODESPACE, and get it as a
L<Ghojo::Type::Codespace>.

=item * codespaces_stop_in_organization( org => ORG, username => USERNAME, codespace_name => CODESPACE )

Stop the organization member's codespace CODESPACE, and get it as a
L<Ghojo::Type::Codespace>.

=item * codespaces_update_for_authenticated_user( codespace_name => CODESPACE [, machine => MACHINE, display_name => NAME, recent_folders => ARRAY_REF ] )

Update the token user's codespace CODESPACE, and get it as a
L<Ghojo::Type::Codespace>. A new machine type applies the next time
the codespace starts.

=back

Each of these succeeds with a 201 or a 204. This response returns no
message body.

=over 4

=item * codespaces_add_repository_for_secret_for_authenticated_user( secret_name => NAME, repository_id => ID )

Let the repository with ID use the token user's Codespaces secret
NAME.

=item * codespaces_add_selected_repo_to_org_secret( org => ORG, secret_name => NAME, repository_id => ID )

Let the repository with ID use the organization's Codespaces secret
NAME.

=item * codespaces_create_or_update_org_secret( org => ORG, secret_name => NAME, visibility => VISIBILITY [, encrypted_value => VALUE, key_id => KEY_ID, selected_repository_ids => ARRAY_REF ] )

Create or update the organization's Codespaces secret NAME. VALUE must
already be encrypted with the organization's public key, and KEY_ID
is that key's ID.

=item * codespaces_create_or_update_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME [, encrypted_value => VALUE, key_id => KEY_ID ] )

Create or update the repository's Codespaces secret NAME. VALUE must
already be encrypted with the repository's public key, and KEY_ID is
that key's ID.

=item * codespaces_create_or_update_secret_for_authenticated_user( secret_name => NAME, key_id => KEY_ID [, encrypted_value => VALUE, selected_repository_ids => ARRAY_REF ] )

Create or update the token user's Codespaces secret NAME. VALUE must
already be encrypted with the token user's public key, and KEY_ID is
that key's ID.

=item * codespaces_delete_org_secret( org => ORG, secret_name => NAME )

Delete the organization's Codespaces secret NAME.

=item * codespaces_delete_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME )

Delete the repository's Codespaces secret NAME.

=item * codespaces_delete_secret_for_authenticated_user( secret_name => NAME )

Delete the token user's Codespaces secret NAME.

=item * codespaces_remove_repository_for_secret_for_authenticated_user( secret_name => NAME, repository_id => ID )

Stop the repository with ID from using the token user's Codespaces
secret NAME.

=item * codespaces_remove_selected_repo_from_org_secret( org => ORG, secret_name => NAME, repository_id => ID )

Stop the repository with ID from using the organization's Codespaces
secret NAME.

=item * codespaces_set_repositories_for_secret_for_authenticated_user( secret_name => NAME, selected_repository_ids => ARRAY_REF )

Replace the repositories that can use the token user's Codespaces
secret NAME with the ones with those IDs.

=item * codespaces_set_selected_repos_for_org_secret( org => ORG, secret_name => NAME, selected_repository_ids => ARRAY_REF )

Replace the repositories that can use the organization's Codespaces
secret NAME with the ones with those IDs.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * codespaces_check_permissions_for_devcontainer( owner => OWNER, repo => REPO, ref => REF, devcontainer_path => PATH )

Check whether the token user has accepted the permissions a
devcontainer asks for.

=item * codespaces_codespace_machines_for_authenticated_user( codespace_name => CODESPACE )

List the machine types a codespace can use.

=item * codespaces_get_codespaces_for_user_in_org( org => ORG, username => USERNAME [, per_page => COUNT, page => PAGE ] )

List an organization member's codespaces.

=item * codespaces_get_export_details_for_authenticated_user( codespace_name => CODESPACE, export_id => EXPORT_ID )

Get details about a codespace export.

=item * codespaces_get_for_authenticated_user( codespace_name => CODESPACE )

Get one of the token user's codespaces.

=item * codespaces_list_devcontainers_in_repository_for_authenticated_user( owner => OWNER, repo => REPO [, per_page => COUNT, page => PAGE ] )

List the devcontainer configurations in a repository.

=item * codespaces_list_for_authenticated_user( [ per_page => COUNT, page => PAGE, repository_id => ID ] )

List the token user's codespaces.

=item * codespaces_list_in_organization( org => ORG [, per_page => COUNT, page => PAGE ] )

List an organization's codespaces.

=item * codespaces_list_in_repository_for_authenticated_user( owner => OWNER, repo => REPO [, per_page => COUNT, page => PAGE ] )

List the token user's codespaces in a repository.

=item * codespaces_list_repositories_for_secret_for_authenticated_user( secret_name => NAME )

List the repositories that can use one of the token user's Codespaces
secrets.

=item * codespaces_list_selected_repos_for_org_secret( org => ORG, secret_name => NAME [, per_page => COUNT, page => PAGE ] )

List the repositories that can use an organization's Codespaces
secret.

=item * codespaces_pre_flight_with_repo_for_authenticated_user( owner => OWNER, repo => REPO [, ref => REF, client_ip => IP ] )

Get the default attributes for a new codespace in a repository.

=item * codespaces_repo_machines_for_authenticated_user( owner => OWNER, repo => REPO [, location => LOCATION, client_ip => IP, ref => REF ] )

List the machine types available for a repository.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Codespaces>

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
