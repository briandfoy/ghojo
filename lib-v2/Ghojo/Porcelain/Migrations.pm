package Ghojo::Porcelain::Migrations;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Migrations' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Migrations - the friendly layer for migrations

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for migration archives and
source imports: the work that takes several of the operations in
L<Ghojo::Plumbing::Migrations>. L<Ghojo> loads it. It gives Ghojo a
method for each operation in L<Ghojo::Plumbing::Migrations>, and has
no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<migrations_list_for_org_p>. The twin takes the same arguments and
returns a L<Mojo::Promise> that resolves to the same result. Every
method returns a result; see L<Ghojo::Engine> for the errors a result
can have.

=head2 Methods

=over 4

=item * migrations_cancel_import( owner => OWNER, repo => REPO )

Cancel a source import. GitHub has deprecated this.

=item * migrations_delete_archive_for_authenticated_user( migration_id => ID )

Delete one of the token user's migration archives.

=item * migrations_delete_archive_for_org( org => ORG, migration_id => ID )

Delete an organization migration's archive.

=item * migrations_map_commit_author( owner => OWNER, repo => REPO, author_id => ID [, email => EMAIL, name => NAME ] )

Map a source import's commit author to a Git identity. GitHub has
deprecated this.

=item * migrations_set_lfs_preference( owner => OWNER, repo => REPO, use_lfs => PREFERENCE )

Choose whether a source import keeps large files in Git LFS. GitHub
has deprecated this.

=item * migrations_start_for_authenticated_user( repositories => ARRAY_REF [, lock_repositories => BOOLEAN, exclude_metadata => BOOLEAN, exclude_git_data => BOOLEAN, exclude_attachments => BOOLEAN, exclude_releases => BOOLEAN, exclude_owner_projects => BOOLEAN, org_metadata_only => BOOLEAN, exclude => ARRAY_REF ] )

Start a migration of the token user's repositories. GitHub makes the
archive later.

=item * migrations_start_for_org( org => ORG, repositories => ARRAY_REF [, lock_repositories => BOOLEAN, exclude_metadata => BOOLEAN, exclude_git_data => BOOLEAN, exclude_attachments => BOOLEAN, exclude_releases => BOOLEAN, exclude_owner_projects => BOOLEAN, org_metadata_only => BOOLEAN, exclude => ARRAY_REF ] )

Start a migration of an organization's repositories. GitHub makes the
archive later.

=item * migrations_start_import( owner => OWNER, repo => REPO, vcs_url => URL [, vcs => VCS, vcs_username => USERNAME, vcs_password => PASSWORD, tfvc_project => PROJECT ] )

Start a source import. GitHub has deprecated this.

=item * migrations_unlock_repo_for_authenticated_user( migration_id => ID, repo_name => NAME )

Unlock one of the token user's repositories locked for a migration.

=item * migrations_unlock_repo_for_org( org => ORG, migration_id => ID, repo_name => NAME )

Unlock an organization repository locked for a migration.

=item * migrations_update_import( owner => OWNER, repo => REPO [, vcs_username => USERNAME, vcs_password => PASSWORD, vcs => VCS, tfvc_project => PROJECT ] )

Update or restart a source import. GitHub has deprecated this.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * migrations_download_archive_for_org( org => ORG, migration_id => ID )

Get the URL of an organization migration's archive.

=item * migrations_get_archive_for_authenticated_user( migration_id => ID )

Get the URL of one of the token user's migration archives.

=item * migrations_get_commit_authors( owner => OWNER, repo => REPO [, since => ID ] )

List the commit authors a source import found. GitHub has deprecated
this.

=item * migrations_get_import_status( owner => OWNER, repo => REPO )

Get the status of a source import. GitHub has deprecated this.

=item * migrations_get_large_files( owner => OWNER, repo => REPO )

List the large files a source import found. GitHub has deprecated
this.

=item * migrations_get_status_for_authenticated_user( migration_id => ID [, exclude => ARRAY_REF ] )

Get the status of one of the token user's migrations.

=item * migrations_get_status_for_org( org => ORG, migration_id => ID [, exclude => ARRAY_REF ] )

Get the status of an organization migration.

=item * migrations_list_for_authenticated_user( [ per_page => N, page => N ] )

List the token user's migrations.

=item * migrations_list_for_org( org => ORG [, per_page => N, page => N, exclude => ARRAY_REF ] )

List an organization's migrations.

=item * migrations_list_repos_for_authenticated_user( migration_id => ID [, per_page => N, page => N ] )

List the repositories in one of the token user's migrations.

=item * migrations_list_repos_for_org( org => ORG, migration_id => ID [, per_page => N, page => N ] )

List the repositories in an organization migration.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Migrations>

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
