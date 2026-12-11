package Ghojo::Plumbing::PrivateRegistries;
use v5.40;

my %Endpoints = (
	'private-registries/create-org-private-registry' => {
		method      => 'POST',
		path        => '/orgs/{org}/private-registries',
		parameters  => [
			{ name => 'org',                        in => 'path', type => 'string',  required => true  },
			{ name => 'registry_type',              in => 'body', type => 'string',  required => true  },
			{ name => 'url',                        in => 'body', type => 'string',  required => true  },
			{ name => 'username',                   in => 'body', type => 'string',  required => false },
			{ name => 'replaces_base',              in => 'body', type => 'boolean', required => false },
			{ name => 'encrypted_value',            in => 'body', type => 'string',  required => false },
			{ name => 'key_id',                     in => 'body', type => 'string',  required => false },
			{ name => 'visibility',                 in => 'body', type => 'string',  required => true  },
			{ name => 'selected_repository_ids',    in => 'body', type => 'array',   required => false },
			{ name => 'auth_type',                  in => 'body', type => 'string',  required => false },
			{ name => 'tenant_id',                  in => 'body', type => 'string',  required => false },
			{ name => 'client_id',                  in => 'body', type => 'string',  required => false },
			{ name => 'aws_region',                 in => 'body', type => 'string',  required => false },
			{ name => 'account_id',                 in => 'body', type => 'string',  required => false },
			{ name => 'role_name',                  in => 'body', type => 'string',  required => false },
			{ name => 'domain',                     in => 'body', type => 'string',  required => false },
			{ name => 'domain_owner',               in => 'body', type => 'string',  required => false },
			{ name => 'jfrog_oidc_provider_name',   in => 'body', type => 'string',  required => false },
			{ name => 'audience',                   in => 'body', type => 'string',  required => false },
			{ name => 'identity_mapping_name',      in => 'body', type => 'string',  required => false },
			{ name => 'namespace',                  in => 'body', type => 'string',  required => false },
			{ name => 'service_slug',               in => 'body', type => 'string',  required => false },
			{ name => 'api_host',                   in => 'body', type => 'string',  required => false },
			{ name => 'workload_identity_provider', in => 'body', type => 'string',  required => false },
			{ name => 'service_account',            in => 'body', type => 'string',  required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::PrivateRegistry',
		scopes      => [ 'admin:org' ],
		summary     => 'Create a private registry for an organization',
		docs        => 'https://docs.github.com/rest/private-registries/organization-configurations?apiVersion=2026-03-10#create-a-private-registry-for-an-organization',
		},
	'private-registries/delete-org-private-registry' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/private-registries/{secret_name}',
		parameters  => [
			{ name => 'org',         in => 'path', type => 'string', required => true },
			{ name => 'secret_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Delete a private registry for an organization',
		docs        => 'https://docs.github.com/rest/private-registries/organization-configurations?apiVersion=2026-03-10#delete-a-private-registry-for-an-organization',
		},
	'private-registries/get-org-private-registry' => {
		method      => 'GET',
		path        => '/orgs/{org}/private-registries/{secret_name}',
		stub        => true,
		parameters  => [
			{ name => 'org',         in => 'path', type => 'string', required => true },
			{ name => 'secret_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::PrivateRegistry',
		scopes      => [ 'admin:org' ],
		summary     => 'Get a private registry for an organization',
		docs        => 'https://docs.github.com/rest/private-registries/organization-configurations?apiVersion=2026-03-10#get-a-private-registry-for-an-organization',
		},
	'private-registries/get-org-public-key' => {
		method      => 'GET',
		path        => '/orgs/{org}/private-registries/public-key',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Secret::PublicKey',
		scopes      => [ 'admin:org' ],
		summary     => 'Get private registries public key for an organization',
		docs        => 'https://docs.github.com/rest/private-registries/organization-configurations?apiVersion=2026-03-10#get-private-registries-public-key-for-an-organization',
		},
	'private-registries/list-org-private-registries' => {
		method      => 'GET',
		path        => '/orgs/{org}/private-registries',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'configurations',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::PrivateRegistry',
		scopes      => [ 'admin:org' ],
		summary     => 'List private registries for an organization',
		docs        => 'https://docs.github.com/rest/private-registries/organization-configurations?apiVersion=2026-03-10#list-private-registries-for-an-organization',
		},
	'private-registries/update-org-private-registry' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/private-registries/{secret_name}',
		parameters  => [
			{ name => 'org',                        in => 'path', type => 'string',  required => true  },
			{ name => 'secret_name',                in => 'path', type => 'string',  required => true  },
			{ name => 'registry_type',              in => 'body', type => 'string',  required => false },
			{ name => 'url',                        in => 'body', type => 'string',  required => false },
			{ name => 'username',                   in => 'body', type => 'string',  required => false },
			{ name => 'replaces_base',              in => 'body', type => 'boolean', required => false },
			{ name => 'encrypted_value',            in => 'body', type => 'string',  required => false },
			{ name => 'key_id',                     in => 'body', type => 'string',  required => false },
			{ name => 'visibility',                 in => 'body', type => 'string',  required => false },
			{ name => 'selected_repository_ids',    in => 'body', type => 'array',   required => false },
			{ name => 'auth_type',                  in => 'body', type => 'string',  required => false },
			{ name => 'tenant_id',                  in => 'body', type => 'string',  required => false },
			{ name => 'client_id',                  in => 'body', type => 'string',  required => false },
			{ name => 'aws_region',                 in => 'body', type => 'string',  required => false },
			{ name => 'account_id',                 in => 'body', type => 'string',  required => false },
			{ name => 'role_name',                  in => 'body', type => 'string',  required => false },
			{ name => 'domain',                     in => 'body', type => 'string',  required => false },
			{ name => 'domain_owner',               in => 'body', type => 'string',  required => false },
			{ name => 'jfrog_oidc_provider_name',   in => 'body', type => 'string',  required => false },
			{ name => 'audience',                   in => 'body', type => 'string',  required => false },
			{ name => 'identity_mapping_name',      in => 'body', type => 'string',  required => false },
			{ name => 'namespace',                  in => 'body', type => 'string',  required => false },
			{ name => 'service_slug',               in => 'body', type => 'string',  required => false },
			{ name => 'api_host',                   in => 'body', type => 'string',  required => false },
			{ name => 'workload_identity_provider', in => 'body', type => 'string',  required => false },
			{ name => 'service_account',            in => 'body', type => 'string',  required => false },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Update a private registry for an organization',
		docs        => 'https://docs.github.com/rest/private-registries/organization-configurations?apiVersion=2026-03-10#update-a-private-registry-for-an-organization',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::PrivateRegistries - the organization private registry operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::PrivateRegistries;

	my $endpoint = Ghojo::Plumbing::PrivateRegistries->endpoints->{'private-registries/list-org-private-registries'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /orgs/{org}/private-registries

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<private-registries/>: the private package registries an organization
sets up so Dependabot can reach them. An organization can list,
create, get, update, and delete its registry configurations, and get
the public key that encrypts a registry's secret before it is sent to
GitHub.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</orgs/{org}/private-registries>.

=item * parameters

An array reference of the operation's parameters. Each is a hash
reference with the parameter's C<name>, where it goes (C<in>), its
C<type>, and whether it is C<required>.

=item * success

An array reference of the HTTP statuses that mean the operation
worked.

=item * pages

True if the response is a list that comes in pages.

=item * list_key

For a list that GitHub wraps in an object, the key that holds the
list. Otherwise C<undef>.

=item * media_types

A hash reference whose keys are the HTTP statuses of a successful
response and whose values are array references of the media types a
response with that status can have. A status whose response has no
body has an empty array reference.

=item * returns

The L<Ghojo::Type> class of a successful response, C<boolean> for an
operation that answers yes or no with its status, or C<undef> for an
operation that sends no body.

=item * scopes

An array reference of the classic token scopes that every call of the
operation needs. The call needs all of them, not just one.

=item * stub

True if Ghojo doesn't implement the operation yet. A stub has every
key a full entry has, and calling it returns a failure without sending
anything.

=item * summary

GitHub's one-line summary of the operation.

=item * docs

The URL of GitHub's documentation for the operation.

=back

=head2 Methods

=over 4

=item * endpoints

Returns the endpoint table, a hash reference of each C<operationId> to
its entry.

=cut

sub endpoints ( $class ) { \%Endpoints }

=back

=head2 Operations

=over 4

=item * private-registries/create-org-private-registry

C<POST /orgs/{org}/private-registries>. Create a private registry for
an organization. It requires the C<org>, the C<registry_type>, the
C<url>, and the C<visibility> (C<all>, C<private> or C<selected>), with
C<selected_repository_ids> for C<selected>. The C<auth_type> defaults
to C<token>. For C<token> and C<username_password>, it takes the
C<encrypted_value>, encrypted with the key from
C<private-registries/get-org-public-key>, and that key's C<key_id>.
Each OIDC C<auth_type> takes its own provider fields instead, and
C<anonymous> takes no C<username>, C<encrypted_value> or C<key_id>. A
success holds the new registry as a
L<Ghojo::Type::Organization::PrivateRegistry>, without its encrypted
value.

L<https://docs.github.com/rest/private-registries/organization-configurations?apiVersion=2026-03-10#create-a-private-registry-for-an-organization>

=item * private-registries/delete-org-private-registry

C<DELETE /orgs/{org}/private-registries/{secret_name}>. Delete a
private registry for an organization. It requires the C<org> and the
registry's C<secret_name>. This response returns no message body.

L<https://docs.github.com/rest/private-registries/organization-configurations?apiVersion=2026-03-10#delete-a-private-registry-for-an-organization>

=item * private-registries/get-org-private-registry

C<GET /orgs/{org}/private-registries/{secret_name}>. Get a private
registry for an organization, without its encrypted value. It returns a
L<Ghojo::Type::Organization::PrivateRegistry>. Not implemented yet.

L<https://docs.github.com/rest/private-registries/organization-configurations?apiVersion=2026-03-10#get-a-private-registry-for-an-organization>

=item * private-registries/get-org-public-key

C<GET /orgs/{org}/private-registries/public-key>. Get the public key
that encrypts an organization's private registry secrets. It returns a
L<Ghojo::Type::Secret::PublicKey>. Not implemented yet.

L<https://docs.github.com/rest/private-registries/organization-configurations?apiVersion=2026-03-10#get-private-registries-public-key-for-an-organization>

=item * private-registries/list-org-private-registries

C<GET /orgs/{org}/private-registries>. List private registries for an
organization, without their encrypted values. It returns a paged list
of L<Ghojo::Type::Organization::PrivateRegistry>. Not implemented yet.

L<https://docs.github.com/rest/private-registries/organization-configurations?apiVersion=2026-03-10#list-private-registries-for-an-organization>

=item * private-registries/update-org-private-registry

C<PATCH /orgs/{org}/private-registries/{secret_name}>. Update a
private registry for an organization. It requires the C<org> and the
registry's C<secret_name>, and takes the same fields as
C<private-registries/create-org-private-registry>, all optional; a
call with none of them sends an empty body. You must encrypt the
C<encrypted_value> yourself, with the key from
C<private-registries/get-org-public-key>, and pass that key's
C<key_id>. OIDC registries take their provider fields instead of
C<encrypted_value> and C<key_id>, and C<anonymous> registries take no
C<username>, C<encrypted_value> or C<key_id>. The C<auth_type> can't
change; if given, it must match the registry's. This response returns
no message body.

L<https://docs.github.com/rest/private-registries/organization-configurations?apiVersion=2026-03-10#update-a-private-registry-for-an-organization>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<private-registries> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
