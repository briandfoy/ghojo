package Ghojo::Porcelain::Packages;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Packages' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Packages - the friendly layer for packages

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for packages in GitHub Packages
and their versions: the work that takes several of the operations in
L<Ghojo::Plumbing::Packages>. L<Ghojo> loads it. It gives Ghojo a
method for each operation in L<Ghojo::Plumbing::Packages>, and has no
other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<packages_list_packages_for_user_p>. The twin takes the same arguments
and returns a L<Mojo::Promise> that resolves to the same result. Every
method returns a result; see L<Ghojo::Engine> for the errors a result
can have.

=head2 Methods

=over 4

=item * packages_delete_package_for_authenticated_user( package_type => TYPE, package_name => NAME )

Delete one of the token user's packages. A success holds nothing.

=item * packages_delete_package_for_org( org => ORG, package_type => TYPE, package_name => NAME )

Delete a package in an organization. A success holds nothing.

=item * packages_delete_package_for_user( username => USERNAME, package_type => TYPE, package_name => NAME )

Delete a user's package. A success holds nothing.

=item * packages_delete_package_version_for_authenticated_user( package_type => TYPE, package_name => NAME, package_version_id => ID )

Delete a version of one of the token user's packages. A success holds
nothing.

=item * packages_delete_package_version_for_org( org => ORG, package_type => TYPE, package_name => NAME, package_version_id => ID )

Delete a package version in an organization. A success holds nothing.

=item * packages_delete_package_version_for_user( username => USERNAME, package_type => TYPE, package_name => NAME, package_version_id => ID )

Delete a version of a user's package. A success holds nothing.

=item * packages_restore_package_for_authenticated_user( package_type => TYPE, package_name => NAME [, token => TOKEN ] )

Restore one of the token user's deleted packages. A success holds
nothing.

=item * packages_restore_package_for_org( org => ORG, package_type => TYPE, package_name => NAME [, token => TOKEN ] )

Restore a deleted package in an organization. A success holds nothing.

=item * packages_restore_package_for_user( username => USERNAME, package_type => TYPE, package_name => NAME [, token => TOKEN ] )

Restore a user's deleted package. A success holds nothing.

=item * packages_restore_package_version_for_authenticated_user( package_type => TYPE, package_name => NAME, package_version_id => ID )

Restore a deleted version of one of the token user's packages. A
success holds nothing.

=item * packages_restore_package_version_for_org( org => ORG, package_type => TYPE, package_name => NAME, package_version_id => ID )

Restore a deleted package version in an organization. A success holds
nothing.

=item * packages_restore_package_version_for_user( username => USERNAME, package_type => TYPE, package_name => NAME, package_version_id => ID )

Restore a deleted version of a user's package. A success holds nothing.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * packages_get_all_package_versions_for_package_owned_by_authenticated_user( package_type => TYPE, package_name => NAME [, page => N, per_page => N, state => STATE ] )

List the versions of one of the token user's packages.

=item * packages_get_all_package_versions_for_package_owned_by_org( org => ORG, package_type => TYPE, package_name => NAME [, page => N, per_page => N, state => STATE ] )

List the versions of a package in an organization.

=item * packages_get_all_package_versions_for_package_owned_by_user( username => USERNAME, package_type => TYPE, package_name => NAME )

List the versions of a user's public package.

=item * packages_get_package_for_authenticated_user( package_type => TYPE, package_name => NAME )

Get one of the token user's packages.

=item * packages_get_package_for_organization( org => ORG, package_type => TYPE, package_name => NAME )

Get a package in an organization.

=item * packages_get_package_for_user( username => USERNAME, package_type => TYPE, package_name => NAME )

Get a user's public package.

=item * packages_get_package_version_for_authenticated_user( package_type => TYPE, package_name => NAME, package_version_id => ID )

Get a version of one of the token user's packages.

=item * packages_get_package_version_for_organization( org => ORG, package_type => TYPE, package_name => NAME, package_version_id => ID )

Get a package version in an organization.

=item * packages_get_package_version_for_user( username => USERNAME, package_type => TYPE, package_name => NAME, package_version_id => ID )

Get a version of a user's public package.

=item * packages_list_docker_migration_conflicting_packages_for_authenticated_user

List the token user's packages that had a conflict during the Docker migration.

=item * packages_list_docker_migration_conflicting_packages_for_organization( org => ORG )

List an organization's packages that had a conflict during the Docker migration.

=item * packages_list_docker_migration_conflicting_packages_for_user( username => USERNAME )

List a user's packages that had a conflict during the Docker migration.

=item * packages_list_packages_for_authenticated_user( package_type => TYPE [, visibility => VISIBILITY, page => N, per_page => N ] )

List the token user's packages.

=item * packages_list_packages_for_organization( org => ORG, package_type => TYPE [, visibility => VISIBILITY, page => N, per_page => N ] )

List an organization's packages.

=item * packages_list_packages_for_user( username => USERNAME, package_type => TYPE [, visibility => VISIBILITY, page => N, per_page => N ] )

List a user's packages.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Packages>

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
