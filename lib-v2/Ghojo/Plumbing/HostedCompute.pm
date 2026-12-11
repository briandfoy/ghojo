package Ghojo::Plumbing::HostedCompute;
use v5.40;

my %Endpoints = (
	'hosted-compute/create-network-configuration-for-org' => {
		method      => 'POST',
		path        => '/orgs/{org}/settings/network-configurations',
		parameters  => [
			{ name => 'org',                           in => 'path', type => 'string',  required => true  },
			{ name => 'name',                          in => 'body', type => 'string',  required => true  },
			{ name => 'compute_service',               in => 'body', type => 'string',  required => false },
			{ name => 'network_settings_ids',          in => 'body', type => 'array',   required => true  },
			{ name => 'failover_network_settings_ids', in => 'body', type => 'array',   required => false },
			{ name => 'failover_network_enabled',      in => 'body', type => 'boolean', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::NetworkConfiguration',
		scopes      => [ 'write:network_configurations' ],
		summary     => 'Create a hosted compute network configuration for an organization',
		docs        => 'https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#create-a-hosted-compute-network-configuration-for-an-organization',
		},
	'hosted-compute/delete-network-configuration-from-org' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/settings/network-configurations/{network_configuration_id}',
		parameters  => [
			{ name => 'org',                      in => 'path', type => 'string', required => true },
			{ name => 'network_configuration_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'write:network_configurations' ],
		summary     => 'Delete a hosted compute network configuration from an organization',
		docs        => 'https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#delete-a-hosted-compute-network-configuration-from-an-organization',
		},
	'hosted-compute/get-network-configuration-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/settings/network-configurations/{network_configuration_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',                      in => 'path', type => 'string', required => true },
			{ name => 'network_configuration_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::NetworkConfiguration',
		scopes      => [ 'read:network_configurations' ],
		summary     => 'Get a hosted compute network configuration for an organization',
		docs        => 'https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#get-a-hosted-compute-network-configuration-for-an-organization',
		},
	'hosted-compute/get-network-settings-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/settings/network-settings/{network_settings_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',                 in => 'path', type => 'string', required => true },
			{ name => 'network_settings_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::NetworkSettings',
		scopes      => [ 'read:network_configurations' ],
		summary     => 'Get a hosted compute network settings resource for an organization',
		docs        => 'https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#get-a-hosted-compute-network-settings-resource-for-an-organization',
		},
	'hosted-compute/list-network-configurations-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/settings/network-configurations',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'network_configurations',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::NetworkConfiguration',
		scopes      => [ 'read:network_configurations' ],
		summary     => 'List hosted compute network configurations for an organization',
		docs        => 'https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#list-hosted-compute-network-configurations-for-an-organization',
		},
	'hosted-compute/update-network-configuration-for-org' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/settings/network-configurations/{network_configuration_id}',
		parameters  => [
			{ name => 'org',                           in => 'path', type => 'string',  required => true  },
			{ name => 'network_configuration_id',      in => 'path', type => 'string',  required => true  },
			{ name => 'name',                          in => 'body', type => 'string',  required => false },
			{ name => 'compute_service',               in => 'body', type => 'string',  required => false },
			{ name => 'network_settings_ids',          in => 'body', type => 'array',   required => false },
			{ name => 'failover_network_settings_ids', in => 'body', type => 'array',   required => false },
			{ name => 'failover_network_enabled',      in => 'body', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::NetworkConfiguration',
		scopes      => [ 'write:network_configurations' ],
		summary     => 'Update a hosted compute network configuration for an organization',
		docs        => 'https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#update-a-hosted-compute-network-configuration-for-an-organization',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::HostedCompute - the hosted compute network operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::HostedCompute;

	my $endpoint = Ghojo::Plumbing::HostedCompute->endpoints->{'hosted-compute/list-network-configurations-for-org'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /orgs/{org}/settings/network-configurations

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<hosted-compute/>. They manage an organization's hosted compute
network configurations, which connect GitHub-hosted runners to a
private network, and read the network settings those configurations
use.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</orgs/{org}/settings/network-configurations>.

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

=item * hosted-compute/create-network-configuration-for-org

C<POST /orgs/{org}/settings/network-configurations>. Create a hosted
compute network configuration for an organization. It takes the
required C<name> and C<network_settings_ids> and the optional
C<compute_service>, C<failover_network_settings_ids> and
C<failover_network_enabled>. C<network_settings_ids> is an array
reference of exactly one network settings ID; Ghojo doesn't check how
many IDs you pass. A success is a 201 and
holds the new configuration as a
L<Ghojo::Type::Organization::NetworkConfiguration>.

L<https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#create-a-hosted-compute-network-configuration-for-an-organization>

=item * hosted-compute/delete-network-configuration-from-org

C<DELETE /orgs/{org}/settings/network-configurations/{network_configuration_id}>.
Delete a hosted compute network configuration from an organization.
It takes the required C<org> and C<network_configuration_id>. A success
is a 204. This response returns no message body.

L<https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#delete-a-hosted-compute-network-configuration-from-an-organization>

=item * hosted-compute/get-network-configuration-for-org

C<GET /orgs/{org}/settings/network-configurations/{network_configuration_id}>.
Get a hosted compute network configuration for an organization. It
returns a L<Ghojo::Type::Organization::NetworkConfiguration>. Not
implemented yet.

L<https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#get-a-hosted-compute-network-configuration-for-an-organization>

=item * hosted-compute/get-network-settings-for-org

C<GET /orgs/{org}/settings/network-settings/{network_settings_id}>. Get
a hosted compute network settings resource for an organization. It
returns a L<Ghojo::Type::Organization::NetworkSettings>. Not
implemented yet.

L<https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#get-a-hosted-compute-network-settings-resource-for-an-organization>

=item * hosted-compute/list-network-configurations-for-org

C<GET /orgs/{org}/settings/network-configurations>. List hosted compute
network configurations for an organization. It takes the optional
C<per_page> and C<page>, and returns a list of
L<Ghojo::Type::Organization::NetworkConfiguration>, in pages. Not
implemented yet.

L<https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#list-hosted-compute-network-configurations-for-an-organization>

=item * hosted-compute/update-network-configuration-for-org

C<PATCH /orgs/{org}/settings/network-configurations/{network_configuration_id}>.
Update a hosted compute network configuration for an organization. It
takes the required C<org> and C<network_configuration_id>, and the
optional C<name>, C<compute_service>, C<network_settings_ids>,
C<failover_network_settings_ids> and C<failover_network_enabled>; a
call with none of the optional values sends an empty body.
C<network_settings_ids> and C<failover_network_settings_ids> are each
an array reference of exactly one ID; Ghojo doesn't check how many IDs
you pass. A success is a 200 and holds the configuration as a
L<Ghojo::Type::Organization::NetworkConfiguration>.

L<https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#update-a-hosted-compute-network-configuration-for-an-organization>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<hosted-compute> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
