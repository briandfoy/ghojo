package Ghojo::Type::Organization::PrivateRegistry;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		account_id
		api_host
		audience
		auth_type
		aws_region
		client_id
		created_at
		domain
		domain_owner
		identity_mapping_name
		jfrog_oidc_provider_name
		name
		namespace
		registry_type
		replaces_base
		role_name
		selected_repository_ids
		service_account
		service_slug
		tenant_id
		updated_at
		url
		username
		visibility
		workload_identity_provider
		);
	}

sub _required ( $class ) {
	qw(
		created_at
		name
		registry_type
		updated_at
		visibility
		);
	}

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

sub _validate ( $self ) {
	foreach my $field ( $self->_required ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required key <$field>";
		return false;
		}
	return true;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::PrivateRegistry - a private registry configuration for an organization

=head1 SYNOPSIS

	use Ghojo::Type::Organization::PrivateRegistry;

	my $registry = Ghojo::Type::Organization::PrivateRegistry->new( {
		name                    => 'MAVEN_REPOSITORY_SECRET',
		registry_type           => 'maven_repository',
		username                => 'monalisa',
		visibility              => 'selected',
		selected_repository_ids => [ 1296269, 1296280 ],
		created_at              => '2019-08-10T14:59:22Z',
		updated_at              => '2020-01-10T14:59:22Z',
		} );

	say $registry->name;           # MAVEN_REPOSITORY_SECRET
	say $registry->registry_type;  # maven_repository

=head1 DESCRIPTION

This represents a private package registry that an organization's
Dependabot uses, with the settings it authenticates with. Creating one
with C</orgs/{org}/private-registries> returns one of these. It never
holds the registry's secret.

It comes from these API schemas:

=over 4

=item * C<org-private-registry-configuration-with-selected-repositories>

=back

=over 4

=item * new( HASH_REF )

Create a new private registry from HASH_REF, a private registry as
GitHub sends it. It warns about each key that is not a private registry
field and leaves it out. If HASH_REF does not have one of
C<created_at>, C<name>, C<registry_type>, C<updated_at>, or
C<visibility>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * account_id

A string. The AWS account ID, for the C<oidc_aws> authentication type.

=item * api_host

A string. The Cloudsmith API host, for the C<oidc_cloudsmith>
authentication type.

=item * audience

A string. The OIDC audience.

=item * auth_type

One of C<token>, C<username_password>, C<oidc_azure>, C<oidc_aws>,
C<oidc_jfrog>, C<oidc_cloudsmith>, C<oidc_gcp>, or C<anonymous>. How
Dependabot authenticates with the registry.

=item * aws_region

A string. The AWS region, for the C<oidc_aws> authentication type.

=item * client_id

A string. The client ID of the Azure AD application, for the
C<oidc_azure> authentication type.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the private registry was
created.

=item * domain

A string. The CodeArtifact domain, for the C<oidc_aws> authentication
type.

=item * domain_owner

A string. The AWS account ID that owns the CodeArtifact domain, for the
C<oidc_aws> authentication type.

=item * identity_mapping_name

A string. The JFrog identity mapping name, for the C<oidc_jfrog>
authentication type.

=item * jfrog_oidc_provider_name

A string. The JFrog OIDC provider name, for the C<oidc_jfrog>
authentication type.

=item * name

A string. The name of the private registry configuration, such as
C<MAVEN_REPOSITORY_SECRET>.

=item * namespace

A string. The Cloudsmith organization namespace, for the
C<oidc_cloudsmith> authentication type.

=item * registry_type

One of C<maven_repository>, C<nuget_feed>, C<goproxy_server>,
C<npm_registry>, C<rubygems_server>, C<cargo_registry>,
C<composer_repository>, C<docker_registry>, C<git_source>,
C<helm_registry>, C<hex_organization>, C<hex_repository>,
C<pub_repository>, C<python_index>, or C<terraform_registry>. The kind
of registry.

=item * replaces_base

A boolean. Whether Dependabot uses only this registry instead of the
public one, such as npmjs.org, rather than falling back to the public
one for packages this registry does not have.

=item * role_name

A string. The AWS IAM role name, for the C<oidc_aws> authentication
type.

=item * selected_repository_ids

An array reference of integers. The IDs of the repositories that can
use the private registry when C<visibility> is C<selected>.

=item * service_account

A string. The GCP service account email to impersonate, for the
C<oidc_gcp> authentication type.

=item * service_slug

A string. The Cloudsmith service account slug, for the
C<oidc_cloudsmith> authentication type.

=item * tenant_id

A string. The tenant ID of the Azure AD application, for the
C<oidc_azure> authentication type.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the private registry was last
changed.

=item * url

A string. The URL of the private registry.

=item * username

A string. The username Dependabot authenticates with.

=item * visibility

One of C<all>, C<private>, or C<selected>. Which of the organization's
repositories can use the private registry. C<selected> means only the
repositories in C<selected_repository_ids>.

=item * workload_identity_provider

A string. The full resource name of the GCP Workload Identity
Provider, for the C<oidc_gcp> authentication type.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for organization private registries

L<https://docs.github.com/en/rest/private-registries/organization-configurations?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<org-private-registry-configuration-with-selected-repositories> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
