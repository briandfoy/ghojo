package Ghojo::Porcelain::PrivateRegistries;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::PrivateRegistries' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::PrivateRegistries - the friendly layer for organization private registries

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for the private package
registries an organization sets up for Dependabot: the work that takes
several of the operations in L<Ghojo::Plumbing::PrivateRegistries>.
L<Ghojo> loads it. It gives Ghojo a method for each operation in
L<Ghojo::Plumbing::PrivateRegistries>, and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<private_registries_list_org_private_registries_p>. The twin takes the
same arguments and returns a L<Mojo::Promise> that resolves to the same
result. Every method returns a result; see L<Ghojo::Engine> for the
errors a result can have.

=head2 Methods

=over 4

=item * private_registries_create_org_private_registry( org => ORG, registry_type => TYPE, url => URL, visibility => VISIBILITY [, username => USERNAME, replaces_base => BOOLEAN, encrypted_value => VALUE, key_id => KEY_ID, selected_repository_ids => ARRAY_REF, auth_type => AUTH_TYPE, tenant_id => ID, client_id => ID, aws_region => REGION, account_id => ID, role_name => NAME, domain => DOMAIN, domain_owner => ID, jfrog_oidc_provider_name => NAME, audience => AUDIENCE, identity_mapping_name => NAME, namespace => NAMESPACE, service_slug => SLUG, api_host => HOST, workload_identity_provider => NAME, service_account => EMAIL ] )

Create a private registry for an organization.

=item * private_registries_delete_org_private_registry( org => ORG, secret_name => NAME )

Delete one of an organization's private registries.

=item * private_registries_update_org_private_registry( org => ORG, secret_name => NAME [, registry_type => TYPE, url => URL, username => USERNAME, replaces_base => BOOLEAN, encrypted_value => VALUE, key_id => KEY_ID, visibility => VISIBILITY, selected_repository_ids => ARRAY_REF, auth_type => AUTH_TYPE, tenant_id => ID, client_id => ID, aws_region => REGION, account_id => ID, role_name => NAME, domain => DOMAIN, domain_owner => ID, jfrog_oidc_provider_name => NAME, audience => AUDIENCE, identity_mapping_name => NAME, namespace => NAMESPACE, service_slug => SLUG, api_host => HOST, workload_identity_provider => NAME, service_account => EMAIL ] )

Update one of an organization's private registries. You encrypt the
C<encrypted_value> yourself. GitHub returns no message body.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * private_registries_get_org_private_registry( org => ORG, secret_name => NAME )

Get one of an organization's private registries.

=item * private_registries_get_org_public_key( org => ORG )

Get the public key that encrypts an organization's private registry
secrets.

=item * private_registries_list_org_private_registries( org => ORG [, per_page => N, page => N ] )

List an organization's private registries.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::PrivateRegistries>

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
