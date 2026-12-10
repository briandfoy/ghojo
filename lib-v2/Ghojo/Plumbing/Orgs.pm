package Ghojo::Plumbing::Orgs;
use v5.40;

my %Endpoints = (
	'api-insights/get-route-stats-by-actor' => {
		method      => 'GET',
		path        => '/orgs/{org}/insights/api/route-stats/{actor_type}/{actor_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',                 in => 'path',  type => 'string',  required => true  },
			{ name => 'actor_type',          in => 'path',  type => 'string',  required => true  },
			{ name => 'actor_id',            in => 'path',  type => 'integer', required => true  },
			{ name => 'min_timestamp',       in => 'query', type => 'string',  required => true  },
			{ name => 'max_timestamp',       in => 'query', type => 'string',  required => false },
			{ name => 'page',                in => 'query', type => 'integer', required => false },
			{ name => 'per_page',            in => 'query', type => 'integer', required => false },
			{ name => 'direction',           in => 'query', type => 'string',  required => false },
			{ name => 'sort',                in => 'query', type => 'array',   required => false },
			{ name => 'api_route_substring', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ApiInsights::RouteStats',
		scopes      => [],
		summary     => 'Get route stats by actor',
		docs        => 'https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-route-stats-by-actor',
		},
	'api-insights/get-subject-stats' => {
		method      => 'GET',
		path        => '/orgs/{org}/insights/api/subject-stats',
		stub        => true,
		parameters  => [
			{ name => 'org',                    in => 'path',  type => 'string',  required => true  },
			{ name => 'min_timestamp',          in => 'query', type => 'string',  required => true  },
			{ name => 'max_timestamp',          in => 'query', type => 'string',  required => false },
			{ name => 'page',                   in => 'query', type => 'integer', required => false },
			{ name => 'per_page',               in => 'query', type => 'integer', required => false },
			{ name => 'direction',              in => 'query', type => 'string',  required => false },
			{ name => 'sort',                   in => 'query', type => 'array',   required => false },
			{ name => 'subject_name_substring', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ApiInsights::SubjectStats',
		scopes      => [],
		summary     => 'Get subject stats',
		docs        => 'https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-subject-stats',
		},
	'api-insights/get-summary-stats' => {
		method      => 'GET',
		path        => '/orgs/{org}/insights/api/summary-stats',
		stub        => true,
		parameters  => [
			{ name => 'org',           in => 'path',  type => 'string', required => true  },
			{ name => 'min_timestamp', in => 'query', type => 'string', required => true  },
			{ name => 'max_timestamp', in => 'query', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ApiInsights::SummaryStats',
		scopes      => [],
		summary     => 'Get summary stats',
		docs        => 'https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-summary-stats',
		},
	'api-insights/get-summary-stats-by-actor' => {
		method      => 'GET',
		path        => '/orgs/{org}/insights/api/summary-stats/{actor_type}/{actor_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',           in => 'path',  type => 'string',  required => true  },
			{ name => 'min_timestamp', in => 'query', type => 'string',  required => true  },
			{ name => 'max_timestamp', in => 'query', type => 'string',  required => false },
			{ name => 'actor_type',    in => 'path',  type => 'string',  required => true  },
			{ name => 'actor_id',      in => 'path',  type => 'integer', required => true  },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ApiInsights::SummaryStats',
		scopes      => [],
		summary     => 'Get summary stats by actor',
		docs        => 'https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-summary-stats-by-actor',
		},
	'api-insights/get-summary-stats-by-user' => {
		method      => 'GET',
		path        => '/orgs/{org}/insights/api/summary-stats/users/{user_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',           in => 'path',  type => 'string', required => true  },
			{ name => 'user_id',       in => 'path',  type => 'string', required => true  },
			{ name => 'min_timestamp', in => 'query', type => 'string', required => true  },
			{ name => 'max_timestamp', in => 'query', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ApiInsights::SummaryStats',
		scopes      => [],
		summary     => 'Get summary stats by user',
		docs        => 'https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-summary-stats-by-user',
		},
	'api-insights/get-time-stats' => {
		method      => 'GET',
		path        => '/orgs/{org}/insights/api/time-stats',
		stub        => true,
		parameters  => [
			{ name => 'org',                 in => 'path',  type => 'string', required => true  },
			{ name => 'min_timestamp',       in => 'query', type => 'string', required => true  },
			{ name => 'max_timestamp',       in => 'query', type => 'string', required => false },
			{ name => 'timestamp_increment', in => 'query', type => 'string', required => true  },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ApiInsights::TimeStats',
		scopes      => [],
		summary     => 'Get time stats',
		docs        => 'https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-time-stats',
		},
	'api-insights/get-time-stats-by-actor' => {
		method      => 'GET',
		path        => '/orgs/{org}/insights/api/time-stats/{actor_type}/{actor_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',                 in => 'path',  type => 'string',  required => true  },
			{ name => 'actor_type',          in => 'path',  type => 'string',  required => true  },
			{ name => 'actor_id',            in => 'path',  type => 'integer', required => true  },
			{ name => 'min_timestamp',       in => 'query', type => 'string',  required => true  },
			{ name => 'max_timestamp',       in => 'query', type => 'string',  required => false },
			{ name => 'timestamp_increment', in => 'query', type => 'string',  required => true  },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ApiInsights::TimeStats',
		scopes      => [],
		summary     => 'Get time stats by actor',
		docs        => 'https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-time-stats-by-actor',
		},
	'api-insights/get-time-stats-by-user' => {
		method      => 'GET',
		path        => '/orgs/{org}/insights/api/time-stats/users/{user_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',                 in => 'path',  type => 'string', required => true  },
			{ name => 'user_id',             in => 'path',  type => 'string', required => true  },
			{ name => 'min_timestamp',       in => 'query', type => 'string', required => true  },
			{ name => 'max_timestamp',       in => 'query', type => 'string', required => false },
			{ name => 'timestamp_increment', in => 'query', type => 'string', required => true  },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ApiInsights::TimeStats',
		scopes      => [],
		summary     => 'Get time stats by user',
		docs        => 'https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-time-stats-by-user',
		},
	'api-insights/get-user-stats' => {
		method      => 'GET',
		path        => '/orgs/{org}/insights/api/user-stats/{user_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',                  in => 'path',  type => 'string',  required => true  },
			{ name => 'user_id',              in => 'path',  type => 'string',  required => true  },
			{ name => 'min_timestamp',        in => 'query', type => 'string',  required => true  },
			{ name => 'max_timestamp',        in => 'query', type => 'string',  required => false },
			{ name => 'page',                 in => 'query', type => 'integer', required => false },
			{ name => 'per_page',             in => 'query', type => 'integer', required => false },
			{ name => 'direction',            in => 'query', type => 'string',  required => false },
			{ name => 'sort',                 in => 'query', type => 'array',   required => false },
			{ name => 'actor_name_substring', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ApiInsights::UserStats',
		scopes      => [],
		summary     => 'Get user stats',
		docs        => 'https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-user-stats',
		},
	'hosted-compute/create-network-configuration-for-org' => {
		method      => 'POST',
		path        => '/orgs/{org}/settings/network-configurations',
		stub        => true,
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
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::NetworkConfiguration',
		scopes      => [ 'write:network_configurations' ],
		summary     => 'Create a hosted compute network configuration for an organization',
		docs        => 'https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#create-a-hosted-compute-network-configuration-for-an-organization',
		},
	'hosted-compute/delete-network-configuration-from-org' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/settings/network-configurations/{network_configuration_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',                      in => 'path', type => 'string', required => true },
			{ name => 'network_configuration_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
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
		media_types => [ 'application/json' ],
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
		media_types => [ 'application/json' ],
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
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::NetworkConfiguration',
		scopes      => [ 'read:network_configurations' ],
		summary     => 'List hosted compute network configurations for an organization',
		docs        => 'https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#list-hosted-compute-network-configurations-for-an-organization',
		},
	'hosted-compute/update-network-configuration-for-org' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/settings/network-configurations/{network_configuration_id}',
		stub        => true,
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
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::NetworkConfiguration',
		scopes      => [ 'write:network_configurations' ],
		summary     => 'Update a hosted compute network configuration for an organization',
		docs        => 'https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#update-a-hosted-compute-network-configuration-for-an-organization',
		},
	'orgs/add-security-manager-team' => {
		method      => 'PUT',
		path        => '/orgs/{org}/security-managers/teams/{team_slug}',
		parameters  => [
			{ name => 'org',       in => 'path', type => 'string', required => true },
			{ name => 'team_slug', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Add a security manager team',
		docs        => 'https://docs.github.com/rest/orgs/security-managers?apiVersion=2026-03-10#add-a-security-manager-team',
		},
	'orgs/assign-team-to-org-role' => {
		method      => 'PUT',
		path        => '/orgs/{org}/organization-roles/teams/{team_slug}/{role_id}',
		parameters  => [
			{ name => 'org',       in => 'path', type => 'string',  required => true },
			{ name => 'team_slug', in => 'path', type => 'string',  required => true },
			{ name => 'role_id',   in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Assign an organization role to a team',
		docs        => 'https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#assign-an-organization-role-to-a-team',
		},
	'orgs/assign-user-to-org-role' => {
		method      => 'PUT',
		path        => '/orgs/{org}/organization-roles/users/{username}/{role_id}',
		parameters  => [
			{ name => 'org',      in => 'path', type => 'string',  required => true },
			{ name => 'username', in => 'path', type => 'string',  required => true },
			{ name => 'role_id',  in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Assign an organization role to a user',
		docs        => 'https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#assign-an-organization-role-to-a-user',
		},
	'orgs/block-user' => {
		method      => 'PUT',
		path        => '/orgs/{org}/blocks/{username}',
		parameters  => [
			{ name => 'org',      in => 'path', type => 'string', required => true },
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Block a user from an organization',
		docs        => 'https://docs.github.com/rest/orgs/blocking?apiVersion=2026-03-10#block-a-user-from-an-organization',
		},
	'orgs/cancel-invitation' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/invitations/{invitation_id}',
		parameters  => [
			{ name => 'org',           in => 'path', type => 'string',  required => true },
			{ name => 'invitation_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Cancel an organization invitation',
		docs        => 'https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#cancel-an-organization-invitation',
		},
	'orgs/check-blocked-user' => {
		method      => 'GET',
		path        => '/orgs/{org}/blocks/{username}',
		parameters  => [
			{ name => 'org',      in => 'path', type => 'string', required => true },
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => 'boolean',
		scopes      => [],
		summary     => 'Check if a user is blocked by an organization',
		docs        => 'https://docs.github.com/rest/orgs/blocking?apiVersion=2026-03-10#check-if-a-user-is-blocked-by-an-organization',
		},
	'orgs/check-membership-for-user' => {
		method      => 'GET',
		path        => '/orgs/{org}/members/{username}',
		parameters  => [
			{ name => 'org',      in => 'path', type => 'string', required => true },
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => 'boolean',
		scopes      => [],
		summary     => 'Check organization membership for a user',
		docs        => 'https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#check-organization-membership-for-a-user',
		},
	'orgs/check-public-membership-for-user' => {
		method      => 'GET',
		path        => '/orgs/{org}/public_members/{username}',
		parameters  => [
			{ name => 'org',      in => 'path', type => 'string', required => true },
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => 'boolean',
		scopes      => [],
		summary     => 'Check public organization membership for a user',
		docs        => 'https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#check-public-organization-membership-for-a-user',
		},
	'orgs/convert-member-to-outside-collaborator' => {
		method      => 'PUT',
		path        => '/orgs/{org}/outside_collaborators/{username}',
		parameters  => [
			{ name => 'org',      in => 'path', type => 'string',  required => true },
			{ name => 'username', in => 'path', type => 'string',  required => true },
			{ name => 'async',    in => 'body', type => 'boolean', required => false },
			],
		success     => [ 202, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Convert an organization member to outside collaborator',
		docs        => 'https://docs.github.com/rest/orgs/outside-collaborators?apiVersion=2026-03-10#convert-an-organization-member-to-outside-collaborator',
		},
	'orgs/create-artifact-deployment-record' => {
		method      => 'POST',
		path        => '/orgs/{org}/artifacts/metadata/deployment-record',
		stub        => true,
		parameters  => [
			{ name => 'org',                  in => 'path', type => 'string',  required => true  },
			{ name => 'name',                 in => 'body', type => 'string',  required => true  },
			{ name => 'digest',               in => 'body', type => 'string',  required => true  },
			{ name => 'version',              in => 'body', type => 'string',  required => false },
			{ name => 'status',               in => 'body', type => 'string',  required => true  },
			{ name => 'logical_environment',  in => 'body', type => 'string',  required => true  },
			{ name => 'physical_environment', in => 'body', type => 'string',  required => false },
			{ name => 'cluster',              in => 'body', type => 'string',  required => false },
			{ name => 'deployment_name',      in => 'body', type => 'string',  required => true  },
			{ name => 'tags',                 in => 'body', type => 'object',  required => false },
			{ name => 'runtime_risks',        in => 'body', type => 'array',   required => false },
			{ name => 'github_repository',    in => 'body', type => 'string',  required => false },
			{ name => 'return_records',       in => 'body', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => 'deployment_records',
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ArtifactDeploymentRecord',
		scopes      => [],
		summary     => 'Create an artifact deployment record',
		docs        => 'https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#create-an-artifact-deployment-record',
		},
	'orgs/create-artifact-storage-record' => {
		method      => 'POST',
		path        => '/orgs/{org}/artifacts/metadata/storage-record',
		stub        => true,
		parameters  => [
			{ name => 'org',               in => 'path', type => 'string',  required => true  },
			{ name => 'name',              in => 'body', type => 'string',  required => true  },
			{ name => 'digest',            in => 'body', type => 'string',  required => true  },
			{ name => 'version',           in => 'body', type => 'string',  required => false },
			{ name => 'artifact_url',      in => 'body', type => 'string',  required => false },
			{ name => 'path',              in => 'body', type => 'string',  required => false },
			{ name => 'registry_url',      in => 'body', type => 'string',  required => true  },
			{ name => 'repository',        in => 'body', type => 'string',  required => false },
			{ name => 'status',            in => 'body', type => 'string',  required => false },
			{ name => 'github_repository', in => 'body', type => 'string',  required => false },
			{ name => 'return_records',    in => 'body', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => 'storage_records',
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ArtifactStorageRecord',
		scopes      => [],
		summary     => 'Create artifact metadata storage record',
		docs        => 'https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#create-artifact-metadata-storage-record',
		},
	'orgs/create-cluster-deployment-records-job' => {
		method      => 'POST',
		path        => '/orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs',
		stub        => true,
		parameters  => [
			{ name => 'org',                  in => 'path', type => 'string', required => true  },
			{ name => 'cluster',              in => 'path', type => 'string', required => true  },
			{ name => 'logical_environment',  in => 'body', type => 'string', required => true  },
			{ name => 'physical_environment', in => 'body', type => 'string', required => false },
			{ name => 'deployments',          in => 'body', type => 'array',  required => true  },
			],
		success     => [ 202 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ClusterDeploymentRecordsJob',
		scopes      => [],
		summary     => 'Create a cluster deployment records job',
		docs        => 'https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#create-a-cluster-deployment-records-job',
		},
	'orgs/create-invitation' => {
		method      => 'POST',
		path        => '/orgs/{org}/invitations',
		parameters  => [
			{ name => 'org',        in => 'path', type => 'string',  required => true  },
			{ name => 'invitee_id', in => 'body', type => 'integer', required => false },
			{ name => 'email',      in => 'body', type => 'string',  required => false },
			{ name => 'role',       in => 'body', type => 'string',  required => false },
			{ name => 'team_ids',   in => 'body', type => 'array',   required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::Invitation',
		scopes      => [],
		summary     => 'Create an organization invitation',
		docs        => 'https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#create-an-organization-invitation',
		},
	'orgs/create-issue-field' => {
		method      => 'POST',
		path        => '/orgs/{org}/issue-fields',
		stub        => true,
		parameters  => [
			{ name => 'org',         in => 'path', type => 'string', required => true  },
			{ name => 'name',        in => 'body', type => 'string', required => true  },
			{ name => 'description', in => 'body', type => 'string', required => false },
			{ name => 'data_type',   in => 'body', type => 'string', required => true  },
			{ name => 'visibility',  in => 'body', type => 'string', required => false },
			{ name => 'options',     in => 'body', type => 'array',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::IssueField',
		scopes      => [ 'admin:org' ],
		summary     => 'Create issue field for an organization',
		docs        => 'https://docs.github.com/rest/orgs/issue-fields?apiVersion=2026-03-10#create-issue-field-for-an-organization',
		},
	'orgs/create-issue-type' => {
		method      => 'POST',
		path        => '/orgs/{org}/issue-types',
		parameters  => [
			{ name => 'org',         in => 'path', type => 'string',  required => true  },
			{ name => 'name',        in => 'body', type => 'string',  required => true  },
			{ name => 'is_enabled',  in => 'body', type => 'boolean', required => true  },
			{ name => 'description', in => 'body', type => 'string',  required => false },
			{ name => 'color',       in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::IssueType',
		scopes      => [ 'admin:org' ],
		summary     => 'Create issue type for an organization',
		docs        => 'https://docs.github.com/rest/orgs/issue-types?apiVersion=2026-03-10#create-issue-type-for-an-organization',
		},
	'orgs/create-webhook' => {
		method      => 'POST',
		path        => '/orgs/{org}/hooks',
		stub        => true,
		parameters  => [
			{ name => 'org',    in => 'path', type => 'string',  required => true  },
			{ name => 'name',   in => 'body', type => 'string',  required => true  },
			{ name => 'config', in => 'body', type => 'object',  required => true  },
			{ name => 'events', in => 'body', type => 'array',   required => false },
			{ name => 'active', in => 'body', type => 'boolean', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Hook',
		scopes      => [ 'admin:org_hook' ],
		summary     => 'Create an organization webhook',
		docs        => 'https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#create-an-organization-webhook',
		},
	'orgs/custom-properties-for-repos-create-or-update-organization-definition' => {
		method      => 'PUT',
		path        => '/orgs/{org}/properties/schema/{custom_property_name}',
		parameters  => [
			{ name => 'org',                     in => 'path', type => 'string',  required => true  },
			{ name => 'custom_property_name',    in => 'path', type => 'string',  required => true  },
			{ name => 'value_type',              in => 'body', type => 'string',  required => true  },
			{ name => 'required',                in => 'body', type => 'boolean', required => false },
			{ name => 'default_value',           in => 'body', type => 'string',  required => false },
			{ name => 'description',             in => 'body', type => 'string',  required => false },
			{ name => 'allowed_values',          in => 'body', type => 'array',   required => false },
			{ name => 'values_editable_by',      in => 'body', type => 'string',  required => false },
			{ name => 'regex',                   in => 'body', type => 'string',  required => false },
			{ name => 'require_explicit_values', in => 'body', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::CustomProperty',
		scopes      => [],
		summary     => 'Create or update a custom property for an organization',
		docs        => 'https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#create-or-update-a-custom-property-for-an-organization',
		},
	'orgs/custom-properties-for-repos-create-or-update-organization-definitions' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/properties/schema',
		parameters  => [
			{ name => 'org',        in => 'path', type => 'string', required => true },
			{ name => 'properties', in => 'body', type => 'array',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::CustomProperty',
		scopes      => [],
		summary     => 'Create or update custom properties for an organization',
		docs        => 'https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#create-or-update-custom-properties-for-an-organization',
		},
	'orgs/custom-properties-for-repos-create-or-update-organization-values' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/properties/values',
		parameters  => [
			{ name => 'org',              in => 'path', type => 'string', required => true },
			{ name => 'repository_names', in => 'body', type => 'array',  required => true },
			{ name => 'properties',       in => 'body', type => 'array',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Create or update custom property values for organization repositories',
		docs        => 'https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#create-or-update-custom-property-values-for-organization-repositories',
		},
	'orgs/custom-properties-for-repos-delete-organization-definition' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/properties/schema/{custom_property_name}',
		parameters  => [
			{ name => 'org',                  in => 'path', type => 'string', required => true },
			{ name => 'custom_property_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Remove a custom property for an organization',
		docs        => 'https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#remove-a-custom-property-for-an-organization',
		},
	'orgs/custom-properties-for-repos-get-organization-definition' => {
		method      => 'GET',
		path        => '/orgs/{org}/properties/schema/{custom_property_name}',
		parameters  => [
			{ name => 'org',                  in => 'path', type => 'string', required => true },
			{ name => 'custom_property_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::CustomProperty',
		scopes      => [],
		summary     => 'Get a custom property for an organization',
		docs        => 'https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#get-a-custom-property-for-an-organization',
		},
	'orgs/custom-properties-for-repos-get-organization-definitions' => {
		method      => 'GET',
		path        => '/orgs/{org}/properties/schema',
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::CustomProperty',
		scopes      => [],
		summary     => 'Get all custom properties for an organization',
		docs        => 'https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#get-all-custom-properties-for-an-organization',
		},
	'orgs/custom-properties-for-repos-get-organization-values' => {
		method      => 'GET',
		path        => '/orgs/{org}/properties/values',
		stub        => true,
		parameters  => [
			{ name => 'org',              in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',         in => 'query', type => 'integer', required => false },
			{ name => 'page',             in => 'query', type => 'integer', required => false },
			{ name => 'repository_query', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::CustomProperty::RepositoryValues',
		scopes      => [],
		summary     => 'List custom property values for organization repositories',
		docs        => 'https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#list-custom-property-values-for-organization-repositories',
		},
	'orgs/delete' => {
		method      => 'DELETE',
		path        => '/orgs/{org}',
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 202 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => undef,
		scopes      => [],
		summary     => 'Delete an organization',
		docs        => 'https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#delete-an-organization',
		},
	'orgs/delete-attestations-bulk' => {
		method      => 'POST',
		path        => '/orgs/{org}/attestations/delete-request',
		stub        => true,
		parameters  => [
			{ name => 'org',             in => 'path', type => 'string', required => true  },
			{ name => 'subject_digests', in => 'body', type => 'array',  required => false },
			{ name => 'attestation_ids', in => 'body', type => 'array',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Delete attestations in bulk',
		docs        => 'https://docs.github.com/rest/orgs/attestations?apiVersion=2026-03-10#delete-attestations-in-bulk',
		},
	'orgs/delete-attestations-by-id' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/attestations/{attestation_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',            in => 'path', type => 'string',  required => true },
			{ name => 'attestation_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Delete attestations by ID',
		docs        => 'https://docs.github.com/rest/orgs/attestations?apiVersion=2026-03-10#delete-attestations-by-id',
		},
	'orgs/delete-attestations-by-subject-digest' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/attestations/digest/{subject_digest}',
		stub        => true,
		parameters  => [
			{ name => 'org',            in => 'path', type => 'string', required => true },
			{ name => 'subject_digest', in => 'path', type => 'string', required => true },
			],
		success     => [ 200, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Delete attestations by subject digest',
		docs        => 'https://docs.github.com/rest/orgs/attestations?apiVersion=2026-03-10#delete-attestations-by-subject-digest',
		},
	'orgs/delete-issue-field' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/issue-fields/{issue_field_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',            in => 'path', type => 'string',  required => true },
			{ name => 'issue_field_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Delete issue field for an organization',
		docs        => 'https://docs.github.com/rest/orgs/issue-fields?apiVersion=2026-03-10#delete-issue-field-for-an-organization',
		},
	'orgs/delete-issue-type' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/issue-types/{issue_type_id}',
		parameters  => [
			{ name => 'org',           in => 'path', type => 'string',  required => true },
			{ name => 'issue_type_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Delete issue type for an organization',
		docs        => 'https://docs.github.com/rest/orgs/issue-types?apiVersion=2026-03-10#delete-issue-type-for-an-organization',
		},
	'orgs/delete-webhook' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/hooks/{hook_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',     in => 'path', type => 'string',  required => true },
			{ name => 'hook_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org_hook' ],
		summary     => 'Delete an organization webhook',
		docs        => 'https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#delete-an-organization-webhook',
		},
	'orgs/disable-selected-repository-immutable-releases-organization' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/settings/immutable-releases/repositories/{repository_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',           in => 'path', type => 'string',  required => true },
			{ name => 'repository_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org', 'repo' ],
		summary     => 'Disable a selected repository for immutable releases in an organization',
		docs        => 'https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#disable-a-selected-repository-for-immutable-releases-in-an-organization',
		},
	'orgs/enable-or-disable-security-product-on-all-org-repos' => {
		method      => 'POST',
		path        => '/orgs/{org}/{security_product}/{enablement}',
		stub        => true,
		parameters  => [
			{ name => 'org',              in => 'path', type => 'string', required => true  },
			{ name => 'security_product', in => 'path', type => 'string', required => true  },
			{ name => 'enablement',       in => 'path', type => 'string', required => true  },
			{ name => 'query_suite',      in => 'body', type => 'string', required => false },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org', 'write:org', 'repo' ],
		summary     => 'Enable or disable a security feature for an organization',
		docs        => 'https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#enable-or-disable-a-security-feature-for-an-organization',
		},
	'orgs/enable-selected-repository-immutable-releases-organization' => {
		method      => 'PUT',
		path        => '/orgs/{org}/settings/immutable-releases/repositories/{repository_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',           in => 'path', type => 'string',  required => true },
			{ name => 'repository_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org', 'repo' ],
		summary     => 'Enable a selected repository for immutable releases in an organization',
		docs        => 'https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#enable-a-selected-repository-for-immutable-releases-in-an-organization',
		},
	'orgs/external-properties-for-repos-create-or-update-organization-values' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/properties/installations/values',
		stub        => true,
		parameters  => [
			{ name => 'org',              in => 'path', type => 'string', required => true },
			{ name => 'repository_names', in => 'body', type => 'array',  required => true },
			{ name => 'properties',       in => 'body', type => 'array',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Create or update external custom property values for organization repositories',
		docs        => 'https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#create-or-update-external-custom-property-values-for-organization-repositories',
		},
	'orgs/external-properties-for-repos-create-or-update-values-for-organization-property' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/properties/installations/values/{property_name}',
		stub        => true,
		parameters  => [
			{ name => 'org',               in => 'path', type => 'string', required => true },
			{ name => 'property_name',     in => 'path', type => 'string', required => true },
			{ name => 'repository_values', in => 'body', type => 'array',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Create or update external custom property values for a property across organization repositories',
		docs        => 'https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#create-or-update-external-custom-property-values-for-a-property-across-organization-repositories',
		},
	'orgs/external-properties-for-repos-delete-organization-values' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/properties/installations/values/{property_name}',
		stub        => true,
		parameters  => [
			{ name => 'org',           in => 'path', type => 'string', required => true },
			{ name => 'property_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Remove all external custom property values for a property across all organization repositories',
		docs        => 'https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#remove-all-external-custom-property-values-for-a-property-across-all-organization-repositories',
		},
	'orgs/external-properties-for-repos-get-organization-app-installations' => {
		method      => 'GET',
		path        => '/orgs/{org}/properties/installations',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ExternalPropertyInstallation',
		scopes      => [],
		summary     => 'Get registered app installations for external custom properties',
		docs        => 'https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#get-registered-app-installations-for-external-custom-properties',
		},
	'orgs/external-properties-for-repos-get-organization-definitions' => {
		method      => 'GET',
		path        => '/orgs/{org}/properties/installations/schema',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ExternalProperty',
		scopes      => [],
		summary     => 'Get all external custom properties for a GitHub App installation in an organization',
		docs        => 'https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#get-all-external-custom-properties-for-a-github-app-installation-in-an-organization',
		},
	'orgs/external-properties-for-repos-register-organization-app-installation' => {
		method      => 'POST',
		path        => '/orgs/{org}/properties/installations',
		stub        => true,
		parameters  => [
			{ name => 'org',             in => 'path', type => 'string',  required => true  },
			{ name => 'installation_id', in => 'body', type => 'integer', required => false },
			{ name => 'display_name',    in => 'body', type => 'string',  required => true  },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ExternalPropertyInstallation',
		scopes      => [],
		summary     => 'Register an app installation for external custom properties',
		docs        => 'https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#register-an-app-installation-for-external-custom-properties',
		},
	'orgs/get' => {
		method      => 'GET',
		path        => '/orgs/{org}',
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization',
		scopes      => [],
		summary     => 'Get an organization',
		docs        => 'https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#get-an-organization',
		},
	'orgs/get-cluster-deployment-records-job' => {
		method      => 'GET',
		path        => '/orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs/{job_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',     in => 'path', type => 'string',  required => true },
			{ name => 'cluster', in => 'path', type => 'string',  required => true },
			{ name => 'job_id',  in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ClusterDeploymentRecordsJob',
		scopes      => [],
		summary     => 'Get cluster deployment records job status',
		docs        => 'https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#get-cluster-deployment-records-job-status',
		},
	'orgs/get-immutable-releases-settings' => {
		method      => 'GET',
		path        => '/orgs/{org}/settings/immutable-releases',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ImmutableReleasesSettings',
		scopes      => [ 'admin:org', 'repo' ],
		summary     => 'Get immutable releases settings for an organization',
		docs        => 'https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#get-immutable-releases-settings-for-an-organization',
		},
	'orgs/get-immutable-releases-settings-repositories' => {
		method      => 'GET',
		path        => '/orgs/{org}/settings/immutable-releases/repositories',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'repositories',
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository',
		scopes      => [ 'admin:org', 'repo' ],
		summary     => 'List selected repositories for immutable releases enforcement',
		docs        => 'https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#list-selected-repositories-for-immutable-releases-enforcement',
		},
	'orgs/get-membership-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/memberships/orgs/{org}',
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::Membership',
		scopes      => [],
		summary     => 'Get an organization membership for the authenticated user',
		docs        => 'https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#get-an-organization-membership-for-the-authenticated-user',
		},
	'orgs/get-membership-for-user' => {
		method      => 'GET',
		path        => '/orgs/{org}/memberships/{username}',
		parameters  => [
			{ name => 'org',      in => 'path', type => 'string', required => true },
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::Membership',
		scopes      => [],
		summary     => 'Get organization membership for a user',
		docs        => 'https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#get-organization-membership-for-a-user',
		},
	'orgs/get-org-role' => {
		method      => 'GET',
		path        => '/orgs/{org}/organization-roles/{role_id}',
		parameters  => [
			{ name => 'org',     in => 'path', type => 'string',  required => true },
			{ name => 'role_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::Role',
		scopes      => [ 'admin:org' ],
		summary     => 'Get an organization role',
		docs        => 'https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#get-an-organization-role',
		},
	'orgs/get-org-ruleset-history' => {
		method      => 'GET',
		path        => '/orgs/{org}/rulesets/{ruleset_id}/history',
		stub        => true,
		parameters  => [
			{ name => 'org',        in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',   in => 'query', type => 'integer', required => false },
			{ name => 'page',       in => 'query', type => 'integer', required => false },
			{ name => 'ruleset_id', in => 'path',  type => 'integer', required => true  },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Ruleset::Version',
		scopes      => [],
		summary     => 'Get organization ruleset history',
		docs        => 'https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-organization-ruleset-history',
		},
	'orgs/get-org-ruleset-version' => {
		method      => 'GET',
		path        => '/orgs/{org}/rulesets/{ruleset_id}/history/{version_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',        in => 'path', type => 'string',  required => true },
			{ name => 'ruleset_id', in => 'path', type => 'integer', required => true },
			{ name => 'version_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Ruleset::Version',
		scopes      => [],
		summary     => 'Get organization ruleset version',
		docs        => 'https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-organization-ruleset-version',
		},
	'orgs/get-webhook' => {
		method      => 'GET',
		path        => '/orgs/{org}/hooks/{hook_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',     in => 'path', type => 'string',  required => true },
			{ name => 'hook_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Hook',
		scopes      => [ 'admin:org_hook' ],
		summary     => 'Get an organization webhook',
		docs        => 'https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#get-an-organization-webhook',
		},
	'orgs/get-webhook-config-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/hooks/{hook_id}/config',
		stub        => true,
		parameters  => [
			{ name => 'org',     in => 'path', type => 'string',  required => true },
			{ name => 'hook_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Hook::Config',
		scopes      => [ 'admin:org_hook' ],
		summary     => 'Get a webhook configuration for an organization',
		docs        => 'https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#get-a-webhook-configuration-for-an-organization',
		},
	'orgs/get-webhook-delivery' => {
		method      => 'GET',
		path        => '/orgs/{org}/hooks/{hook_id}/deliveries/{delivery_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',         in => 'path', type => 'string',  required => true },
			{ name => 'hook_id',     in => 'path', type => 'integer', required => true },
			{ name => 'delivery_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Hook::Delivery',
		scopes      => [ 'admin:org_hook' ],
		summary     => 'Get a webhook delivery for an organization webhook',
		docs        => 'https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#get-a-webhook-delivery-for-an-organization-webhook',
		},
	'orgs/list' => {
		method      => 'GET',
		path        => '/organizations',
		parameters  => [
			{ name => 'since',    in => 'query', type => 'integer', required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization',
		scopes      => [],
		summary     => 'List organizations',
		docs        => 'https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#list-organizations',
		},
	'orgs/list-app-installations' => {
		method      => 'GET',
		path        => '/orgs/{org}/installations',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'installations',
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::App::Installation',
		scopes      => [ 'admin:read' ],
		summary     => 'List app installations for an organization',
		docs        => 'https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#list-app-installations-for-an-organization',
		},
	'orgs/list-artifact-deployment-records' => {
		method      => 'GET',
		path        => '/orgs/{org}/artifacts/{subject_digest}/metadata/deployment-records',
		stub        => true,
		parameters  => [
			{ name => 'org',            in => 'path', type => 'string', required => true },
			{ name => 'subject_digest', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => 'deployment_records',
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ArtifactDeploymentRecord',
		scopes      => [],
		summary     => 'List artifact deployment records',
		docs        => 'https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#list-artifact-deployment-records',
		},
	'orgs/list-artifact-storage-records' => {
		method      => 'GET',
		path        => '/orgs/{org}/artifacts/{subject_digest}/metadata/storage-records',
		stub        => true,
		parameters  => [
			{ name => 'org',            in => 'path', type => 'string', required => true },
			{ name => 'subject_digest', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => 'storage_records',
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ArtifactStorageRecord',
		scopes      => [],
		summary     => 'List artifact storage records',
		docs        => 'https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#list-artifact-storage-records',
		},
	'orgs/list-attestation-repositories' => {
		method      => 'GET',
		path        => '/orgs/{org}/attestations/repositories',
		stub        => true,
		parameters  => [
			{ name => 'per_page',       in => 'query', type => 'integer', required => false },
			{ name => 'before',         in => 'query', type => 'string',  required => false },
			{ name => 'after',          in => 'query', type => 'string',  required => false },
			{ name => 'org',            in => 'path',  type => 'string',  required => true  },
			{ name => 'predicate_type', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'List attestation repositories',
		docs        => 'https://docs.github.com/rest/orgs/attestations?apiVersion=2026-03-10#list-attestation-repositories',
		},
	'orgs/list-attestations' => {
		method      => 'GET',
		path        => '/orgs/{org}/attestations/{subject_digest}',
		stub        => true,
		parameters  => [
			{ name => 'per_page',       in => 'query', type => 'integer', required => false },
			{ name => 'before',         in => 'query', type => 'string',  required => false },
			{ name => 'after',          in => 'query', type => 'string',  required => false },
			{ name => 'org',            in => 'path',  type => 'string',  required => true  },
			{ name => 'subject_digest', in => 'path',  type => 'string',  required => true  },
			{ name => 'predicate_type', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'attestations',
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Attestation',
		scopes      => [],
		summary     => 'List attestations',
		docs        => 'https://docs.github.com/rest/orgs/attestations?apiVersion=2026-03-10#list-attestations',
		},
	'orgs/list-attestations-bulk' => {
		method      => 'POST',
		path        => '/orgs/{org}/attestations/bulk-list',
		stub        => true,
		parameters  => [
			{ name => 'per_page',        in => 'query', type => 'integer', required => false },
			{ name => 'before',          in => 'query', type => 'string',  required => false },
			{ name => 'after',           in => 'query', type => 'string',  required => false },
			{ name => 'org',             in => 'path',  type => 'string',  required => true  },
			{ name => 'subject_digests', in => 'body',  type => 'array',   required => true  },
			{ name => 'predicate_type',  in => 'body',  type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Attestation::BulkList',
		scopes      => [],
		summary     => 'List attestations by bulk subject digests',
		docs        => 'https://docs.github.com/rest/orgs/attestations?apiVersion=2026-03-10#list-attestations-by-bulk-subject-digests',
		},
	'orgs/list-blocked-users' => {
		method      => 'GET',
		path        => '/orgs/{org}/blocks',
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'List users blocked by an organization',
		docs        => 'https://docs.github.com/rest/orgs/blocking?apiVersion=2026-03-10#list-users-blocked-by-an-organization',
		},
	'orgs/list-failed-invitations' => {
		method      => 'GET',
		path        => '/orgs/{org}/failed_invitations',
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::Invitation',
		scopes      => [],
		summary     => 'List failed organization invitations',
		docs        => 'https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#list-failed-organization-invitations',
		},
	'orgs/list-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/orgs',
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization',
		scopes      => [],
		summary     => 'List organizations for the authenticated user',
		docs        => 'https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#list-organizations-for-the-authenticated-user',
		},
	'orgs/list-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/orgs',
		parameters  => [
			{ name => 'username', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization',
		scopes      => [],
		summary     => 'List organizations for a user',
		docs        => 'https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#list-organizations-for-a-user',
		},
	'orgs/list-invitation-teams' => {
		method      => 'GET',
		path        => '/orgs/{org}/invitations/{invitation_id}/teams',
		parameters  => [
			{ name => 'org',           in => 'path',  type => 'string',  required => true  },
			{ name => 'invitation_id', in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page',      in => 'query', type => 'integer', required => false },
			{ name => 'page',          in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::Team',
		scopes      => [],
		summary     => 'List organization invitation teams',
		docs        => 'https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#list-organization-invitation-teams',
		},
	'orgs/list-issue-fields' => {
		method      => 'GET',
		path        => '/orgs/{org}/issue-fields',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::IssueField',
		scopes      => [ 'read:org' ],
		summary     => 'List issue fields for an organization',
		docs        => 'https://docs.github.com/rest/orgs/issue-fields?apiVersion=2026-03-10#list-issue-fields-for-an-organization',
		},
	'orgs/list-issue-types' => {
		method      => 'GET',
		path        => '/orgs/{org}/issue-types',
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::IssueType',
		scopes      => [],
		summary     => 'List issue types for an organization',
		docs        => 'https://docs.github.com/rest/orgs/issue-types?apiVersion=2026-03-10#list-issue-types-for-an-organization',
		},
	'orgs/list-members' => {
		method      => 'GET',
		path        => '/orgs/{org}/members',
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'filter',   in => 'query', type => 'string',  required => false },
			{ name => 'role',     in => 'query', type => 'string',  required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'List organization members',
		docs        => 'https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#list-organization-members',
		},
	'orgs/list-memberships-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/memberships/orgs',
		parameters  => [
			{ name => 'state',    in => 'query', type => 'string',  required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::Membership',
		scopes      => [],
		summary     => 'List organization memberships for the authenticated user',
		docs        => 'https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#list-organization-memberships-for-the-authenticated-user',
		},
	'orgs/list-org-role-teams' => {
		method      => 'GET',
		path        => '/orgs/{org}/organization-roles/{role_id}/teams',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'role_id',  in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::Role::TeamAssignment',
		scopes      => [ 'admin:org' ],
		summary     => 'List teams that are assigned to an organization role',
		docs        => 'https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#list-teams-that-are-assigned-to-an-organization-role',
		},
	'orgs/list-org-role-users' => {
		method      => 'GET',
		path        => '/orgs/{org}/organization-roles/{role_id}/users',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'role_id',  in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::Role::UserAssignment',
		scopes      => [ 'admin:org' ],
		summary     => 'List users that are assigned to an organization role',
		docs        => 'https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#list-users-that-are-assigned-to-an-organization-role',
		},
	'orgs/list-org-roles' => {
		method      => 'GET',
		path        => '/orgs/{org}/organization-roles',
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => 'roles',
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::Role',
		scopes      => [ 'admin:org' ],
		summary     => 'Get all organization roles for an organization',
		docs        => 'https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#get-all-organization-roles-for-an-organization',
		},
	'orgs/list-outside-collaborators' => {
		method      => 'GET',
		path        => '/orgs/{org}/outside_collaborators',
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'filter',   in => 'query', type => 'string',  required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'List outside collaborators for an organization',
		docs        => 'https://docs.github.com/rest/orgs/outside-collaborators?apiVersion=2026-03-10#list-outside-collaborators-for-an-organization',
		},
	'orgs/list-pat-grant-repositories' => {
		method      => 'GET',
		path        => '/orgs/{org}/personal-access-tokens/{pat_id}/repositories',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'pat_id',   in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'List repositories a fine-grained personal access token has access to',
		docs        => 'https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#list-repositories-a-fine-grained-personal-access-token-has-access-to',
		},
	'orgs/list-pat-grant-request-repositories' => {
		method      => 'GET',
		path        => '/orgs/{org}/personal-access-token-requests/{pat_request_id}/repositories',
		stub        => true,
		parameters  => [
			{ name => 'org',            in => 'path',  type => 'string',  required => true  },
			{ name => 'pat_request_id', in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page',       in => 'query', type => 'integer', required => false },
			{ name => 'page',           in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'List repositories requested to be accessed by a fine-grained personal access token',
		docs        => 'https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#list-repositories-requested-to-be-accessed-by-a-fine-grained-personal-access-token',
		},
	'orgs/list-pat-grant-requests' => {
		method      => 'GET',
		path        => '/orgs/{org}/personal-access-token-requests',
		stub        => true,
		parameters  => [
			{ name => 'org',              in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',         in => 'query', type => 'integer', required => false },
			{ name => 'page',             in => 'query', type => 'integer', required => false },
			{ name => 'sort',             in => 'query', type => 'string',  required => false },
			{ name => 'direction',        in => 'query', type => 'string',  required => false },
			{ name => 'owner',            in => 'query', type => 'array',   required => false },
			{ name => 'repository',       in => 'query', type => 'string',  required => false },
			{ name => 'permission',       in => 'query', type => 'string',  required => false },
			{ name => 'last_used_before', in => 'query', type => 'string',  required => false },
			{ name => 'last_used_after',  in => 'query', type => 'string',  required => false },
			{ name => 'token_id',         in => 'query', type => 'array',   required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ProgrammaticAccessGrantRequest',
		scopes      => [],
		summary     => 'List requests to access organization resources with fine-grained personal access tokens',
		docs        => 'https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#list-requests-to-access-organization-resources-with-fine-grained-personal-access-tokens',
		},
	'orgs/list-pat-grants' => {
		method      => 'GET',
		path        => '/orgs/{org}/personal-access-tokens',
		stub        => true,
		parameters  => [
			{ name => 'org',              in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',         in => 'query', type => 'integer', required => false },
			{ name => 'page',             in => 'query', type => 'integer', required => false },
			{ name => 'sort',             in => 'query', type => 'string',  required => false },
			{ name => 'direction',        in => 'query', type => 'string',  required => false },
			{ name => 'owner',            in => 'query', type => 'array',   required => false },
			{ name => 'repository',       in => 'query', type => 'string',  required => false },
			{ name => 'permission',       in => 'query', type => 'string',  required => false },
			{ name => 'last_used_before', in => 'query', type => 'string',  required => false },
			{ name => 'last_used_after',  in => 'query', type => 'string',  required => false },
			{ name => 'token_id',         in => 'query', type => 'array',   required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ProgrammaticAccessGrant',
		scopes      => [],
		summary     => 'List fine-grained personal access tokens with access to organization resources',
		docs        => 'https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#list-fine-grained-personal-access-tokens-with-access-to-organization-resources',
		},
	'orgs/list-pending-invitations' => {
		method      => 'GET',
		path        => '/orgs/{org}/invitations',
		parameters  => [
			{ name => 'org',               in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',          in => 'query', type => 'integer', required => false },
			{ name => 'page',              in => 'query', type => 'integer', required => false },
			{ name => 'role',              in => 'query', type => 'string',  required => false },
			{ name => 'invitation_source', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::Invitation',
		scopes      => [],
		summary     => 'List pending organization invitations',
		docs        => 'https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#list-pending-organization-invitations',
		},
	'orgs/list-public-members' => {
		method      => 'GET',
		path        => '/orgs/{org}/public_members',
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'List public organization members',
		docs        => 'https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#list-public-organization-members',
		},
	'orgs/list-security-manager-teams' => {
		method      => 'GET',
		path        => '/orgs/{org}/security-managers',
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::Team',
		scopes      => [],
		summary     => 'List security manager teams',
		docs        => 'https://docs.github.com/rest/orgs/security-managers?apiVersion=2026-03-10#list-security-manager-teams',
		},
	'orgs/list-webhook-deliveries' => {
		method      => 'GET',
		path        => '/orgs/{org}/hooks/{hook_id}/deliveries',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'hook_id',  in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'cursor',   in => 'query', type => 'string',  required => false },
			{ name => 'status',   in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Hook::Delivery',
		scopes      => [ 'admin:org_hook' ],
		summary     => 'List deliveries for an organization webhook',
		docs        => 'https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#list-deliveries-for-an-organization-webhook',
		},
	'orgs/list-webhooks' => {
		method      => 'GET',
		path        => '/orgs/{org}/hooks',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Hook',
		scopes      => [ 'admin:org_hook' ],
		summary     => 'List organization webhooks',
		docs        => 'https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#list-organization-webhooks',
		},
	'orgs/ping-webhook' => {
		method      => 'POST',
		path        => '/orgs/{org}/hooks/{hook_id}/pings',
		stub        => true,
		parameters  => [
			{ name => 'org',     in => 'path', type => 'string',  required => true },
			{ name => 'hook_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org_hook' ],
		summary     => 'Ping an organization webhook',
		docs        => 'https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#ping-an-organization-webhook',
		},
	'orgs/redeliver-webhook-delivery' => {
		method      => 'POST',
		path        => '/orgs/{org}/hooks/{hook_id}/deliveries/{delivery_id}/attempts',
		stub        => true,
		parameters  => [
			{ name => 'org',         in => 'path', type => 'string',  required => true },
			{ name => 'hook_id',     in => 'path', type => 'integer', required => true },
			{ name => 'delivery_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 202 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => undef,
		scopes      => [ 'admin:org_hook' ],
		summary     => 'Redeliver a delivery for an organization webhook',
		docs        => 'https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#redeliver-a-delivery-for-an-organization-webhook',
		},
	'orgs/remove-member' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/members/{username}',
		parameters  => [
			{ name => 'org',      in => 'path', type => 'string', required => true },
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Remove an organization member',
		docs        => 'https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#remove-an-organization-member',
		},
	'orgs/remove-membership-for-user' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/memberships/{username}',
		parameters  => [
			{ name => 'org',      in => 'path', type => 'string', required => true },
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Remove organization membership for a user',
		docs        => 'https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#remove-organization-membership-for-a-user',
		},
	'orgs/remove-outside-collaborator' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/outside_collaborators/{username}',
		parameters  => [
			{ name => 'org',      in => 'path', type => 'string', required => true },
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Remove outside collaborator from an organization',
		docs        => 'https://docs.github.com/rest/orgs/outside-collaborators?apiVersion=2026-03-10#remove-outside-collaborator-from-an-organization',
		},
	'orgs/remove-public-membership-for-authenticated-user' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/public_members/{username}',
		parameters  => [
			{ name => 'org',      in => 'path', type => 'string', required => true },
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Remove public organization membership for the authenticated user',
		docs        => 'https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#remove-public-organization-membership-for-the-authenticated-user',
		},
	'orgs/remove-security-manager-team' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/security-managers/teams/{team_slug}',
		parameters  => [
			{ name => 'org',       in => 'path', type => 'string', required => true },
			{ name => 'team_slug', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Remove a security manager team',
		docs        => 'https://docs.github.com/rest/orgs/security-managers?apiVersion=2026-03-10#remove-a-security-manager-team',
		},
	'orgs/review-pat-grant-request' => {
		method      => 'POST',
		path        => '/orgs/{org}/personal-access-token-requests/{pat_request_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',            in => 'path', type => 'string',  required => true  },
			{ name => 'pat_request_id', in => 'path', type => 'integer', required => true  },
			{ name => 'action',         in => 'body', type => 'string',  required => true  },
			{ name => 'reason',         in => 'body', type => 'string',  required => false },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Review a request to access organization resources with a fine-grained personal access token',
		docs        => 'https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#review-a-request-to-access-organization-resources-with-a-fine-grained-personal-access-token',
		},
	'orgs/review-pat-grant-requests-in-bulk' => {
		method      => 'POST',
		path        => '/orgs/{org}/personal-access-token-requests',
		stub        => true,
		parameters  => [
			{ name => 'org',             in => 'path', type => 'string', required => true  },
			{ name => 'pat_request_ids', in => 'body', type => 'array',  required => false },
			{ name => 'action',          in => 'body', type => 'string', required => true  },
			{ name => 'reason',          in => 'body', type => 'string', required => false },
			],
		success     => [ 202 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => undef,
		scopes      => [],
		summary     => 'Review requests to access organization resources with fine-grained personal access tokens',
		docs        => 'https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#review-requests-to-access-organization-resources-with-fine-grained-personal-access-tokens',
		},
	'orgs/revoke-all-org-roles-team' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/organization-roles/teams/{team_slug}',
		parameters  => [
			{ name => 'org',       in => 'path', type => 'string', required => true },
			{ name => 'team_slug', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Remove all organization roles for a team',
		docs        => 'https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#remove-all-organization-roles-for-a-team',
		},
	'orgs/revoke-all-org-roles-user' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/organization-roles/users/{username}',
		parameters  => [
			{ name => 'org',      in => 'path', type => 'string', required => true },
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Remove all organization roles for a user',
		docs        => 'https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#remove-all-organization-roles-for-a-user',
		},
	'orgs/revoke-org-role-team' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/organization-roles/teams/{team_slug}/{role_id}',
		parameters  => [
			{ name => 'org',       in => 'path', type => 'string',  required => true },
			{ name => 'team_slug', in => 'path', type => 'string',  required => true },
			{ name => 'role_id',   in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Remove an organization role from a team',
		docs        => 'https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#remove-an-organization-role-from-a-team',
		},
	'orgs/revoke-org-role-user' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/organization-roles/users/{username}/{role_id}',
		parameters  => [
			{ name => 'org',      in => 'path', type => 'string',  required => true },
			{ name => 'username', in => 'path', type => 'string',  required => true },
			{ name => 'role_id',  in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Remove an organization role from a user',
		docs        => 'https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#remove-an-organization-role-from-a-user',
		},
	'orgs/set-cluster-deployment-records' => {
		method      => 'POST',
		path        => '/orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}',
		stub        => true,
		parameters  => [
			{ name => 'org',                  in => 'path', type => 'string',  required => true  },
			{ name => 'cluster',              in => 'path', type => 'string',  required => true  },
			{ name => 'logical_environment',  in => 'body', type => 'string',  required => true  },
			{ name => 'physical_environment', in => 'body', type => 'string',  required => false },
			{ name => 'deployments',          in => 'body', type => 'array',   required => true  },
			{ name => 'partial_success',      in => 'body', type => 'boolean', required => false },
			{ name => 'return_records',       in => 'body', type => 'boolean', required => false },
			],
		success     => [ 200, 207 ],
		pages       => false,
		list_key    => 'deployment_records',
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::ArtifactDeploymentRecord',
		scopes      => [],
		summary     => 'Set cluster deployment records',
		docs        => 'https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#set-cluster-deployment-records',
		},
	'orgs/set-immutable-releases-settings' => {
		method      => 'PUT',
		path        => '/orgs/{org}/settings/immutable-releases',
		stub        => true,
		parameters  => [
			{ name => 'org',                     in => 'path', type => 'string', required => true  },
			{ name => 'enforced_repositories',   in => 'body', type => 'string', required => true  },
			{ name => 'selected_repository_ids', in => 'body', type => 'array',  required => false },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org', 'repo' ],
		summary     => 'Set immutable releases settings for an organization',
		docs        => 'https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#set-immutable-releases-settings-for-an-organization',
		},
	'orgs/set-immutable-releases-settings-repositories' => {
		method      => 'PUT',
		path        => '/orgs/{org}/settings/immutable-releases/repositories',
		stub        => true,
		parameters  => [
			{ name => 'org',                     in => 'path', type => 'string', required => true },
			{ name => 'selected_repository_ids', in => 'body', type => 'array',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org', 'repo' ],
		summary     => 'Set selected repositories for immutable releases enforcement',
		docs        => 'https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#set-selected-repositories-for-immutable-releases-enforcement',
		},
	'orgs/set-membership-for-user' => {
		method      => 'PUT',
		path        => '/orgs/{org}/memberships/{username}',
		parameters  => [
			{ name => 'org',      in => 'path', type => 'string', required => true  },
			{ name => 'username', in => 'path', type => 'string', required => true  },
			{ name => 'role',     in => 'body', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::Membership',
		scopes      => [],
		summary     => 'Set organization membership for a user',
		docs        => 'https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#set-organization-membership-for-a-user',
		},
	'orgs/set-public-membership-for-authenticated-user' => {
		method      => 'PUT',
		path        => '/orgs/{org}/public_members/{username}',
		parameters  => [
			{ name => 'org',      in => 'path', type => 'string', required => true },
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Set public organization membership for the authenticated user',
		docs        => 'https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#set-public-organization-membership-for-the-authenticated-user',
		},
	'orgs/unblock-user' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/blocks/{username}',
		parameters  => [
			{ name => 'org',      in => 'path', type => 'string', required => true },
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Unblock a user from an organization',
		docs        => 'https://docs.github.com/rest/orgs/blocking?apiVersion=2026-03-10#unblock-a-user-from-an-organization',
		},
	'orgs/update' => {
		method      => 'PATCH',
		path        => '/orgs/{org}',
		stub        => true,
		parameters  => [
			{ name => 'org',                                                          in => 'path', type => 'string',  required => true  },
			{ name => 'billing_email',                                                in => 'body', type => 'string',  required => false },
			{ name => 'company',                                                      in => 'body', type => 'string',  required => false },
			{ name => 'email',                                                        in => 'body', type => 'string',  required => false },
			{ name => 'twitter_username',                                             in => 'body', type => 'string',  required => false },
			{ name => 'location',                                                     in => 'body', type => 'string',  required => false },
			{ name => 'name',                                                         in => 'body', type => 'string',  required => false },
			{ name => 'description',                                                  in => 'body', type => 'string',  required => false },
			{ name => 'has_organization_projects',                                    in => 'body', type => 'boolean', required => false },
			{ name => 'has_repository_projects',                                      in => 'body', type => 'boolean', required => false },
			{ name => 'default_repository_permission',                                in => 'body', type => 'string',  required => false },
			{ name => 'members_can_create_repositories',                              in => 'body', type => 'boolean', required => false },
			{ name => 'members_can_create_internal_repositories',                     in => 'body', type => 'boolean', required => false },
			{ name => 'members_can_create_private_repositories',                      in => 'body', type => 'boolean', required => false },
			{ name => 'members_can_create_public_repositories',                       in => 'body', type => 'boolean', required => false },
			{ name => 'members_allowed_repository_creation_type',                     in => 'body', type => 'string',  required => false },
			{ name => 'members_can_create_pages',                                     in => 'body', type => 'boolean', required => false },
			{ name => 'members_can_create_public_pages',                              in => 'body', type => 'boolean', required => false },
			{ name => 'members_can_create_private_pages',                             in => 'body', type => 'boolean', required => false },
			{ name => 'members_can_fork_private_repositories',                        in => 'body', type => 'boolean', required => false },
			{ name => 'web_commit_signoff_required',                                  in => 'body', type => 'boolean', required => false },
			{ name => 'blog',                                                         in => 'body', type => 'string',  required => false },
			{ name => 'advanced_security_enabled_for_new_repositories',               in => 'body', type => 'boolean', required => false },
			{ name => 'dependabot_alerts_enabled_for_new_repositories',               in => 'body', type => 'boolean', required => false },
			{ name => 'dependabot_security_updates_enabled_for_new_repositories',     in => 'body', type => 'boolean', required => false },
			{ name => 'dependency_graph_enabled_for_new_repositories',                in => 'body', type => 'boolean', required => false },
			{ name => 'secret_scanning_enabled_for_new_repositories',                 in => 'body', type => 'boolean', required => false },
			{ name => 'secret_scanning_push_protection_enabled_for_new_repositories', in => 'body', type => 'boolean', required => false },
			{ name => 'secret_scanning_push_protection_custom_link',                  in => 'body', type => 'string',  required => false },
			{ name => 'deploy_keys_enabled_for_repositories',                         in => 'body', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization',
		scopes      => [ 'admin:org', 'repo' ],
		summary     => 'Update an organization',
		docs        => 'https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#update-an-organization',
		},
	'orgs/update-issue-field' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/issue-fields/{issue_field_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',            in => 'path', type => 'string',  required => true  },
			{ name => 'issue_field_id', in => 'path', type => 'integer', required => true  },
			{ name => 'name',           in => 'body', type => 'string',  required => false },
			{ name => 'description',    in => 'body', type => 'string',  required => false },
			{ name => 'visibility',     in => 'body', type => 'string',  required => false },
			{ name => 'options',        in => 'body', type => 'array',   required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::IssueField',
		scopes      => [ 'admin:org' ],
		summary     => 'Update issue field for an organization',
		docs        => 'https://docs.github.com/rest/orgs/issue-fields?apiVersion=2026-03-10#update-issue-field-for-an-organization',
		},
	'orgs/update-issue-type' => {
		method      => 'PUT',
		path        => '/orgs/{org}/issue-types/{issue_type_id}',
		parameters  => [
			{ name => 'org',           in => 'path', type => 'string',  required => true  },
			{ name => 'issue_type_id', in => 'path', type => 'integer', required => true  },
			{ name => 'name',          in => 'body', type => 'string',  required => true  },
			{ name => 'is_enabled',    in => 'body', type => 'boolean', required => true  },
			{ name => 'description',   in => 'body', type => 'string',  required => false },
			{ name => 'color',         in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::IssueType',
		scopes      => [ 'admin:org' ],
		summary     => 'Update issue type for an organization',
		docs        => 'https://docs.github.com/rest/orgs/issue-types?apiVersion=2026-03-10#update-issue-type-for-an-organization',
		},
	'orgs/update-membership-for-authenticated-user' => {
		method      => 'PATCH',
		path        => '/user/memberships/orgs/{org}',
		parameters  => [
			{ name => 'org',   in => 'path', type => 'string', required => true },
			{ name => 'state', in => 'body', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Organization::Membership',
		scopes      => [],
		summary     => 'Update an organization membership for the authenticated user',
		docs        => 'https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#update-an-organization-membership-for-the-authenticated-user',
		},
	'orgs/update-pat-access' => {
		method      => 'POST',
		path        => '/orgs/{org}/personal-access-tokens/{pat_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',    in => 'path', type => 'string',  required => true },
			{ name => 'pat_id', in => 'path', type => 'integer', required => true },
			{ name => 'action', in => 'body', type => 'string',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Update the access a fine-grained personal access token has to organization resources',
		docs        => 'https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#update-the-access-a-fine-grained-personal-access-token-has-to-organization-resources',
		},
	'orgs/update-pat-accesses' => {
		method      => 'POST',
		path        => '/orgs/{org}/personal-access-tokens',
		stub        => true,
		parameters  => [
			{ name => 'org',     in => 'path', type => 'string', required => true },
			{ name => 'action',  in => 'body', type => 'string', required => true },
			{ name => 'pat_ids', in => 'body', type => 'array',  required => true },
			],
		success     => [ 202 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => undef,
		scopes      => [],
		summary     => 'Update the access to organization resources via fine-grained personal access tokens',
		docs        => 'https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#update-the-access-to-organization-resources-via-fine-grained-personal-access-tokens',
		},
	'orgs/update-webhook' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/hooks/{hook_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',     in => 'path', type => 'string',  required => true  },
			{ name => 'hook_id', in => 'path', type => 'integer', required => true  },
			{ name => 'config',  in => 'body', type => 'object',  required => false },
			{ name => 'events',  in => 'body', type => 'array',   required => false },
			{ name => 'active',  in => 'body', type => 'boolean', required => false },
			{ name => 'name',    in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Hook',
		scopes      => [ 'admin:org_hook' ],
		summary     => 'Update an organization webhook',
		docs        => 'https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#update-an-organization-webhook',
		},
	'orgs/update-webhook-config-for-org' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/hooks/{hook_id}/config',
		stub        => true,
		parameters  => [
			{ name => 'org',          in => 'path', type => 'string',  required => true  },
			{ name => 'hook_id',      in => 'path', type => 'integer', required => true  },
			{ name => 'url',          in => 'body', type => 'string',  required => false },
			{ name => 'content_type', in => 'body', type => 'string',  required => false },
			{ name => 'secret',       in => 'body', type => 'string',  required => false },
			{ name => 'insecure_ssl', in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Hook::Config',
		scopes      => [ 'admin:org_hook' ],
		summary     => 'Update a webhook configuration for an organization',
		docs        => 'https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#update-a-webhook-configuration-for-an-organization',
		},
	'repos/create-org-ruleset' => {
		method      => 'POST',
		path        => '/orgs/{org}/rulesets',
		stub        => true,
		parameters  => [
			{ name => 'org',           in => 'path', type => 'string', required => true  },
			{ name => 'name',          in => 'body', type => 'string', required => true  },
			{ name => 'target',        in => 'body', type => 'string', required => false },
			{ name => 'enforcement',   in => 'body', type => 'string', required => true  },
			{ name => 'bypass_actors', in => 'body', type => 'array',  required => false },
			{ name => 'conditions',    in => 'body', type => 'object', required => false },
			{ name => 'rules',         in => 'body', type => 'array',  required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Ruleset',
		scopes      => [],
		summary     => 'Create an organization repository ruleset',
		docs        => 'https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#create-an-organization-repository-ruleset',
		},
	'repos/delete-org-ruleset' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/rulesets/{ruleset_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',        in => 'path', type => 'string',  required => true },
			{ name => 'ruleset_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Delete an organization repository ruleset',
		docs        => 'https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#delete-an-organization-repository-ruleset',
		},
	'repos/get-org-rule-suite' => {
		method      => 'GET',
		path        => '/orgs/{org}/rulesets/rule-suites/{rule_suite_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',              in => 'path',  type => 'string',  required => true  },
			{ name => 'rule_suite_id',    in => 'path',  type => 'integer', required => true  },
			{ name => 'include_metadata', in => 'query', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository::RuleSuite',
		scopes      => [],
		summary     => 'Get an organization rule suite',
		docs        => 'https://docs.github.com/rest/orgs/rule-suites?apiVersion=2026-03-10#get-an-organization-rule-suite',
		},
	'repos/get-org-rule-suites' => {
		method      => 'GET',
		path        => '/orgs/{org}/rulesets/rule-suites',
		stub        => true,
		parameters  => [
			{ name => 'org',               in => 'path',  type => 'string',  required => true  },
			{ name => 'ref',               in => 'query', type => 'string',  required => false },
			{ name => 'repository_name',   in => 'query', type => 'string',  required => false },
			{ name => 'time_period',       in => 'query', type => 'string',  required => false },
			{ name => 'actor_name',        in => 'query', type => 'string',  required => false },
			{ name => 'rule_suite_result', in => 'query', type => 'string',  required => false },
			{ name => 'evaluate_status',   in => 'query', type => 'string',  required => false },
			{ name => 'per_page',          in => 'query', type => 'integer', required => false },
			{ name => 'page',              in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository::RuleSuite',
		scopes      => [],
		summary     => 'List organization rule suites',
		docs        => 'https://docs.github.com/rest/orgs/rule-suites?apiVersion=2026-03-10#list-organization-rule-suites',
		},
	'repos/get-org-ruleset' => {
		method      => 'GET',
		path        => '/orgs/{org}/rulesets/{ruleset_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',        in => 'path', type => 'string',  required => true },
			{ name => 'ruleset_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Ruleset',
		scopes      => [],
		summary     => 'Get an organization repository ruleset',
		docs        => 'https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-an-organization-repository-ruleset',
		},
	'repos/get-org-rulesets' => {
		method      => 'GET',
		path        => '/orgs/{org}/rulesets',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			{ name => 'targets',  in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Ruleset',
		scopes      => [],
		summary     => 'Get all organization repository rulesets',
		docs        => 'https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-all-organization-repository-rulesets',
		},
	'repos/update-org-ruleset' => {
		method      => 'PUT',
		path        => '/orgs/{org}/rulesets/{ruleset_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',           in => 'path', type => 'string',  required => true  },
			{ name => 'ruleset_id',    in => 'path', type => 'integer', required => true  },
			{ name => 'name',          in => 'body', type => 'string',  required => false },
			{ name => 'target',        in => 'body', type => 'string',  required => false },
			{ name => 'enforcement',   in => 'body', type => 'string',  required => false },
			{ name => 'bypass_actors', in => 'body', type => 'array',   required => false },
			{ name => 'conditions',    in => 'body', type => 'object',  required => false },
			{ name => 'rules',         in => 'body', type => 'array',   required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Ruleset',
		scopes      => [],
		summary     => 'Update an organization repository ruleset',
		docs        => 'https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#update-an-organization-repository-ruleset',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Orgs - the organization operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Orgs;

	my $endpoint = Ghojo::Plumbing::Orgs->endpoints->{'orgs/get'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /orgs/{org}

=head1 DESCRIPTION

This is the table of operations in GitHub's C<orgs> category. Most of
their C<operationId>s start with C<orgs/>, but the category also has
GitHub's API insights (C<api-insights/>), hosted compute network
configurations (C<hosted-compute/>), and organization rulesets
(C<repos/>).

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</orgs/{org}>.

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

An array reference of the media types the response can have. It is
empty for an operation that sends no body.

=item * returns

The L<Ghojo::Type> class of a successful response, C<boolean> for an
operation that answers yes or no with its status, or C<undef> for an
operation that sends no body.

=item * scopes

An array reference of the classic token scopes the operation needs.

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

=item * api-insights/get-route-stats-by-actor

C<GET /orgs/{org}/insights/api/route-stats/{actor_type}/{actor_id}>.
Get route stats by actor. It takes a required C<min_timestamp> and the
optional C<max_timestamp>, C<direction>, C<sort>,
C<api_route_substring>, C<per_page> and C<page>, and returns a list of
L<Ghojo::Type::Organization::ApiInsights::RouteStats>, in pages. Not
implemented yet.

L<https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-route-stats-by-actor>

=item * api-insights/get-subject-stats

C<GET /orgs/{org}/insights/api/subject-stats>. Get subject stats. It
takes a required C<min_timestamp> and the optional C<max_timestamp>,
C<direction>, C<sort>, C<subject_name_substring>, C<per_page> and
C<page>, and returns a list of
L<Ghojo::Type::Organization::ApiInsights::SubjectStats>, in pages.
Not implemented yet.

L<https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-subject-stats>

=item * api-insights/get-summary-stats

C<GET /orgs/{org}/insights/api/summary-stats>. Get summary stats. It
takes a required C<min_timestamp> and an optional C<max_timestamp>, and
returns a L<Ghojo::Type::Organization::ApiInsights::SummaryStats>. Not
implemented yet.

L<https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-summary-stats>

=item * api-insights/get-summary-stats-by-actor

C<GET /orgs/{org}/insights/api/summary-stats/{actor_type}/{actor_id}>.
Get summary stats by actor. It takes a required C<min_timestamp> and an
optional C<max_timestamp>, and returns a
L<Ghojo::Type::Organization::ApiInsights::SummaryStats>. Not
implemented yet.

L<https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-summary-stats-by-actor>

=item * api-insights/get-summary-stats-by-user

C<GET /orgs/{org}/insights/api/summary-stats/users/{user_id}>. Get
summary stats by user. It takes a required C<min_timestamp> and an
optional C<max_timestamp>, and returns a
L<Ghojo::Type::Organization::ApiInsights::SummaryStats>. Not
implemented yet.

L<https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-summary-stats-by-user>

=item * api-insights/get-time-stats

C<GET /orgs/{org}/insights/api/time-stats>. Get time stats. It takes
the required C<min_timestamp> and C<timestamp_increment> and an
optional C<max_timestamp>, and returns a list of
L<Ghojo::Type::Organization::ApiInsights::TimeStats>. Not implemented
yet.

L<https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-time-stats>

=item * api-insights/get-time-stats-by-actor

C<GET /orgs/{org}/insights/api/time-stats/{actor_type}/{actor_id}>.
Get time stats by actor. It takes the required C<min_timestamp> and
C<timestamp_increment> and an optional C<max_timestamp>, and returns a
list of L<Ghojo::Type::Organization::ApiInsights::TimeStats>. Not
implemented yet.

L<https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-time-stats-by-actor>

=item * api-insights/get-time-stats-by-user

C<GET /orgs/{org}/insights/api/time-stats/users/{user_id}>. Get time
stats by user. It takes the required C<min_timestamp> and
C<timestamp_increment> and an optional C<max_timestamp>, and returns a
list of L<Ghojo::Type::Organization::ApiInsights::TimeStats>. Not
implemented yet.

L<https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-time-stats-by-user>

=item * api-insights/get-user-stats

C<GET /orgs/{org}/insights/api/user-stats/{user_id}>. Get user stats.
It takes a required C<min_timestamp> and the optional C<max_timestamp>,
C<direction>, C<sort>, C<actor_name_substring>, C<per_page> and
C<page>, and returns a list of
L<Ghojo::Type::Organization::ApiInsights::UserStats>, in pages. Not
implemented yet.

L<https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-user-stats>

=item * hosted-compute/create-network-configuration-for-org

C<POST /orgs/{org}/settings/network-configurations>. Create a hosted
compute network configuration for an organization. It takes the
required C<name> and C<network_settings_ids> and the optional
C<compute_service>, C<failover_network_settings_ids> and
C<failover_network_enabled>, and returns the new configuration as a
L<Ghojo::Type::Organization::NetworkConfiguration>. Not implemented yet.

L<https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#create-a-hosted-compute-network-configuration-for-an-organization>

=item * hosted-compute/delete-network-configuration-from-org

C<DELETE /orgs/{org}/settings/network-configurations/{network_configuration_id}>.
Delete a hosted compute network configuration from an organization. It
returns no body. Not implemented yet.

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
takes the optional C<name>, C<compute_service>, C<network_settings_ids>,
C<failover_network_settings_ids> and C<failover_network_enabled>, and
returns the configuration as a
L<Ghojo::Type::Organization::NetworkConfiguration>. Not implemented yet.

L<https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#update-a-hosted-compute-network-configuration-for-an-organization>

=item * orgs/add-security-manager-team

C<PUT /orgs/{org}/security-managers/teams/{team_slug}>. Add a security
manager team. It returns no body.

L<https://docs.github.com/rest/orgs/security-managers?apiVersion=2026-03-10#add-a-security-manager-team>

=item * orgs/assign-team-to-org-role

C<PUT /orgs/{org}/organization-roles/teams/{team_slug}/{role_id}>.
Assign an organization role to a team. It returns no body.

L<https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#assign-an-organization-role-to-a-team>

=item * orgs/assign-user-to-org-role

C<PUT /orgs/{org}/organization-roles/users/{username}/{role_id}>. Assign
an organization role to a user. It returns no body.

L<https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#assign-an-organization-role-to-a-user>

=item * orgs/block-user

C<PUT /orgs/{org}/blocks/{username}>. Block a user from an organization.
It returns no body.

L<https://docs.github.com/rest/orgs/blocking?apiVersion=2026-03-10#block-a-user-from-an-organization>

=item * orgs/cancel-invitation

C<DELETE /orgs/{org}/invitations/{invitation_id}>. Cancel an
organization invitation. It returns no body.

L<https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#cancel-an-organization-invitation>

=item * orgs/check-blocked-user

C<GET /orgs/{org}/blocks/{username}>. Check if a user is blocked by an
organization. It returns true or false.

L<https://docs.github.com/rest/orgs/blocking?apiVersion=2026-03-10#check-if-a-user-is-blocked-by-an-organization>

=item * orgs/check-membership-for-user

C<GET /orgs/{org}/members/{username}>. Check organization membership for
a user. It returns true or false.

L<https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#check-organization-membership-for-a-user>

=item * orgs/check-public-membership-for-user

C<GET /orgs/{org}/public_members/{username}>. Check public organization
membership for a user. It returns true or false.

L<https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#check-public-organization-membership-for-a-user>

=item * orgs/convert-member-to-outside-collaborator

C<PUT /orgs/{org}/outside_collaborators/{username}>. Convert an
organization member to outside collaborator. It returns no body.

L<https://docs.github.com/rest/orgs/outside-collaborators?apiVersion=2026-03-10#convert-an-organization-member-to-outside-collaborator>

=item * orgs/create-artifact-deployment-record

C<POST /orgs/{org}/artifacts/metadata/deployment-record>. Create an
artifact deployment record. It takes the required C<name>, C<digest>,
C<status>, C<logical_environment> and C<deployment_name>, and the
optional C<version>, C<physical_environment>, C<cluster>, C<tags>,
C<runtime_risks>, C<github_repository> and C<return_records>, and
returns a list of
L<Ghojo::Type::Organization::ArtifactDeploymentRecord>. Not
implemented yet.

L<https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#create-an-artifact-deployment-record>

=item * orgs/create-artifact-storage-record

C<POST /orgs/{org}/artifacts/metadata/storage-record>. Create artifact
metadata storage record. It takes the required C<name>, C<digest> and
C<registry_url>, and the optional C<version>, C<artifact_url>,
C<path>, C<repository>, C<status>, C<github_repository> and
C<return_records>, and returns a list of
L<Ghojo::Type::Organization::ArtifactStorageRecord>. Not implemented yet.

L<https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#create-artifact-metadata-storage-record>

=item * orgs/create-cluster-deployment-records-job

C<POST /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs>.
Create a cluster deployment records job. It takes the required
C<logical_environment> and C<deployments> and an optional
C<physical_environment>, and returns a
L<Ghojo::Type::Organization::ClusterDeploymentRecordsJob>. Not
implemented yet.

L<https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#create-a-cluster-deployment-records-job>

=item * orgs/create-invitation

C<POST /orgs/{org}/invitations>. Create an organization invitation. It
returns a L<Ghojo::Type::Organization::Invitation>.

L<https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#create-an-organization-invitation>

=item * orgs/create-issue-field

C<POST /orgs/{org}/issue-fields>. Create issue field for an
organization. It takes the required C<name> and C<data_type> and the
optional C<description>, C<visibility> and C<options>, and returns the
new field as a L<Ghojo::Type::Organization::IssueField>. Not
implemented yet.

L<https://docs.github.com/rest/orgs/issue-fields?apiVersion=2026-03-10#create-issue-field-for-an-organization>

=item * orgs/create-issue-type

C<POST /orgs/{org}/issue-types>. Create issue type for an organization.
It returns a L<Ghojo::Type::Organization::IssueType>.

L<https://docs.github.com/rest/orgs/issue-types?apiVersion=2026-03-10#create-issue-type-for-an-organization>

=item * orgs/create-webhook

C<POST /orgs/{org}/hooks>. Create an organization webhook. It takes the
required C<name> and C<config> and the optional C<events> and
C<active>, and returns the new webhook as a L<Ghojo::Type::Hook>. Not
implemented yet.

L<https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#create-an-organization-webhook>

=item * orgs/custom-properties-for-repos-create-or-update-organization-definition

C<PUT /orgs/{org}/properties/schema/{custom_property_name}>. Create or
update a custom property for an organization. It returns a
L<Ghojo::Type::Organization::CustomProperty>.

L<https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#create-or-update-a-custom-property-for-an-organization>

=item * orgs/custom-properties-for-repos-create-or-update-organization-definitions

C<PATCH /orgs/{org}/properties/schema>. Create or update custom
properties for an organization. It returns a list of
L<Ghojo::Type::Organization::CustomProperty>.

L<https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#create-or-update-custom-properties-for-an-organization>

=item * orgs/custom-properties-for-repos-create-or-update-organization-values

C<PATCH /orgs/{org}/properties/values>. Create or update custom property
values for organization repositories. It returns no body.

L<https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#create-or-update-custom-property-values-for-organization-repositories>

=item * orgs/custom-properties-for-repos-delete-organization-definition

C<DELETE /orgs/{org}/properties/schema/{custom_property_name}>. Remove a
custom property for an organization. It returns no body.

L<https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#remove-a-custom-property-for-an-organization>

=item * orgs/custom-properties-for-repos-get-organization-definition

C<GET /orgs/{org}/properties/schema/{custom_property_name}>. Get a
custom property for an organization. It returns a
L<Ghojo::Type::Organization::CustomProperty>.

L<https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#get-a-custom-property-for-an-organization>

=item * orgs/custom-properties-for-repos-get-organization-definitions

C<GET /orgs/{org}/properties/schema>. Get all custom properties for an
organization. It returns a list of
L<Ghojo::Type::Organization::CustomProperty>.

L<https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#get-all-custom-properties-for-an-organization>

=item * orgs/custom-properties-for-repos-get-organization-values

C<GET /orgs/{org}/properties/values>. List custom property values for
organization repositories. It takes the optional C<repository_query>,
C<per_page> and C<page>, and returns a list of
L<Ghojo::Type::Organization::CustomProperty::RepositoryValues>, in
pages. Not implemented yet.

L<https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#list-custom-property-values-for-organization-repositories>

=item * orgs/delete

C<DELETE /orgs/{org}>. Delete an organization. It returns no body.

L<https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#delete-an-organization>

=item * orgs/delete-attestations-bulk

C<POST /orgs/{org}/attestations/delete-request>. Delete attestations
in bulk. It takes either C<subject_digests> or C<attestation_ids>, but
not both, and returns no body. Not implemented yet.

L<https://docs.github.com/rest/orgs/attestations?apiVersion=2026-03-10#delete-attestations-in-bulk>

=item * orgs/delete-attestations-by-id

C<DELETE /orgs/{org}/attestations/{attestation_id}>. Delete
attestations by ID. It returns no body. Not implemented yet.

L<https://docs.github.com/rest/orgs/attestations?apiVersion=2026-03-10#delete-attestations-by-id>

=item * orgs/delete-attestations-by-subject-digest

C<DELETE /orgs/{org}/attestations/digest/{subject_digest}>. Delete
attestations by subject digest. It returns no body. Not implemented
yet.

L<https://docs.github.com/rest/orgs/attestations?apiVersion=2026-03-10#delete-attestations-by-subject-digest>

=item * orgs/delete-issue-field

C<DELETE /orgs/{org}/issue-fields/{issue_field_id}>. Delete issue field
for an organization. It returns no body. Not implemented yet.

L<https://docs.github.com/rest/orgs/issue-fields?apiVersion=2026-03-10#delete-issue-field-for-an-organization>

=item * orgs/delete-issue-type

C<DELETE /orgs/{org}/issue-types/{issue_type_id}>. Delete issue type for
an organization. It returns no body.

L<https://docs.github.com/rest/orgs/issue-types?apiVersion=2026-03-10#delete-issue-type-for-an-organization>

=item * orgs/delete-webhook

C<DELETE /orgs/{org}/hooks/{hook_id}>. Delete an organization webhook.
It returns no body. Not implemented yet.

L<https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#delete-an-organization-webhook>

=item * orgs/disable-selected-repository-immutable-releases-organization

C<DELETE /orgs/{org}/settings/immutable-releases/repositories/{repository_id}>.
Disable a selected repository for immutable releases in an
organization. It returns no body. Not implemented yet.

L<https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#disable-a-selected-repository-for-immutable-releases-in-an-organization>

=item * orgs/enable-or-disable-security-product-on-all-org-repos

C<POST /orgs/{org}/{security_product}/{enablement}>. Enable or disable
a security feature for an organization. It takes an optional
C<query_suite>, and returns no body. Not implemented yet.

L<https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#enable-or-disable-a-security-feature-for-an-organization>

=item * orgs/enable-selected-repository-immutable-releases-organization

C<PUT /orgs/{org}/settings/immutable-releases/repositories/{repository_id}>.
Enable a selected repository for immutable releases in an
organization. It returns no body. Not implemented yet.

L<https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#enable-a-selected-repository-for-immutable-releases-in-an-organization>

=item * orgs/external-properties-for-repos-create-or-update-organization-values

C<PATCH /orgs/{org}/properties/installations/values>. Create or update
external custom property values for organization repositories. It
takes the required C<repository_names> and C<properties>, and returns
no body. Not implemented yet.

L<https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#create-or-update-external-custom-property-values-for-organization-repositories>

=item * orgs/external-properties-for-repos-create-or-update-values-for-organization-property

C<PATCH /orgs/{org}/properties/installations/values/{property_name}>.
Create or update external custom property values for a property across
organization repositories. It takes the required C<repository_values>,
and returns no body. Not implemented yet.

L<https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#create-or-update-external-custom-property-values-for-a-property-across-organization-repositories>

=item * orgs/external-properties-for-repos-delete-organization-values

C<DELETE /orgs/{org}/properties/installations/values/{property_name}>.
Remove all external custom property values for a property across all
organization repositories. It returns no body. Not implemented yet.

L<https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#remove-all-external-custom-property-values-for-a-property-across-all-organization-repositories>

=item * orgs/external-properties-for-repos-get-organization-app-installations

C<GET /orgs/{org}/properties/installations>. Get registered app
installations for external custom properties. It returns a list of
L<Ghojo::Type::Organization::ExternalPropertyInstallation>. Not
implemented yet.

L<https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#get-registered-app-installations-for-external-custom-properties>

=item * orgs/external-properties-for-repos-get-organization-definitions

C<GET /orgs/{org}/properties/installations/schema>. Get all external
custom properties for a GitHub App installation in an organization. It
returns a list of L<Ghojo::Type::Organization::ExternalProperty>. Not
implemented yet.

L<https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#get-all-external-custom-properties-for-a-github-app-installation-in-an-organization>

=item * orgs/external-properties-for-repos-register-organization-app-installation

C<POST /orgs/{org}/properties/installations>. Register an app
installation for external custom properties. It takes a required
C<display_name> and an optional C<installation_id>, and returns the
installation as a
L<Ghojo::Type::Organization::ExternalPropertyInstallation>. Not
implemented yet.

L<https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#register-an-app-installation-for-external-custom-properties>

=item * orgs/get

C<GET /orgs/{org}>. Get an organization. It returns a
L<Ghojo::Type::Organization>.

L<https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#get-an-organization>

=item * orgs/get-cluster-deployment-records-job

C<GET /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs/{job_id}>.
Get cluster deployment records job status. It returns a
L<Ghojo::Type::Organization::ClusterDeploymentRecordsJob>. Not
implemented yet.

L<https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#get-cluster-deployment-records-job-status>

=item * orgs/get-immutable-releases-settings

C<GET /orgs/{org}/settings/immutable-releases>. Get immutable releases
settings for an organization. It returns a
L<Ghojo::Type::Organization::ImmutableReleasesSettings>. Not
implemented yet.

L<https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#get-immutable-releases-settings-for-an-organization>

=item * orgs/get-immutable-releases-settings-repositories

C<GET /orgs/{org}/settings/immutable-releases/repositories>. List
selected repositories for immutable releases enforcement. It takes the
optional C<per_page> and C<page>, and returns a list of
L<Ghojo::Type::Repository>, in pages. Not implemented yet.

L<https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#list-selected-repositories-for-immutable-releases-enforcement>

=item * orgs/get-membership-for-authenticated-user

C<GET /user/memberships/orgs/{org}>. Get an organization membership for
the token user. It returns a L<Ghojo::Type::Organization::Membership>.

L<https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#get-an-organization-membership-for-the-authenticated-user>

=item * orgs/get-membership-for-user

C<GET /orgs/{org}/memberships/{username}>. Get organization membership
for a user. It returns a L<Ghojo::Type::Organization::Membership>.

L<https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#get-organization-membership-for-a-user>

=item * orgs/get-org-role

C<GET /orgs/{org}/organization-roles/{role_id}>. Get an organization
role. It returns a L<Ghojo::Type::Organization::Role>.

L<https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#get-an-organization-role>

=item * orgs/get-org-ruleset-history

C<GET /orgs/{org}/rulesets/{ruleset_id}/history>. Get organization
ruleset history. It takes the optional C<per_page> and C<page>, and
returns a list of L<Ghojo::Type::Ruleset::Version>, in pages. Not
implemented yet.

L<https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-organization-ruleset-history>

=item * orgs/get-org-ruleset-version

C<GET /orgs/{org}/rulesets/{ruleset_id}/history/{version_id}>. Get
organization ruleset version. It returns a
L<Ghojo::Type::Ruleset::Version>. Not implemented yet.

L<https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-organization-ruleset-version>

=item * orgs/get-webhook

C<GET /orgs/{org}/hooks/{hook_id}>. Get an organization webhook. It
returns a L<Ghojo::Type::Hook>. Not implemented yet.

L<https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#get-an-organization-webhook>

=item * orgs/get-webhook-config-for-org

C<GET /orgs/{org}/hooks/{hook_id}/config>. Get a webhook configuration
for an organization. It returns a L<Ghojo::Type::Hook::Config>.
Not implemented yet.

L<https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#get-a-webhook-configuration-for-an-organization>

=item * orgs/get-webhook-delivery

C<GET /orgs/{org}/hooks/{hook_id}/deliveries/{delivery_id}>. Get a
webhook delivery for an organization webhook. It returns a
L<Ghojo::Type::Hook::Delivery>. Not implemented yet.

L<https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#get-a-webhook-delivery-for-an-organization-webhook>

=item * orgs/list

C<GET /organizations>. List organizations. It returns a list of
L<Ghojo::Type::Organization>.

L<https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#list-organizations>

=item * orgs/list-app-installations

C<GET /orgs/{org}/installations>. List app installations for an
organization. It takes the optional C<per_page> and C<page>, and
returns a list of L<Ghojo::Type::App::Installation>, in pages. Not
implemented yet.

L<https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#list-app-installations-for-an-organization>

=item * orgs/list-artifact-deployment-records

C<GET /orgs/{org}/artifacts/{subject_digest}/metadata/deployment-records>.
List artifact deployment records. It returns a list of
L<Ghojo::Type::Organization::ArtifactDeploymentRecord>. Not implemented yet.

L<https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#list-artifact-deployment-records>

=item * orgs/list-artifact-storage-records

C<GET /orgs/{org}/artifacts/{subject_digest}/metadata/storage-records>.
List artifact storage records. It returns a list of
L<Ghojo::Type::Organization::ArtifactStorageRecord>. Not implemented yet.

L<https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#list-artifact-storage-records>

=item * orgs/list-attestation-repositories

C<GET /orgs/{org}/attestations/repositories>. List attestation
repositories. It takes the optional C<predicate_type>, C<per_page>,
C<before> and C<after>, and returns a list of
L<Ghojo::Type::Repository>, in pages. Not implemented yet.

L<https://docs.github.com/rest/orgs/attestations?apiVersion=2026-03-10#list-attestation-repositories>

=item * orgs/list-attestations

C<GET /orgs/{org}/attestations/{subject_digest}>. List attestations. It
takes the optional C<predicate_type>, C<per_page>, C<before> and
C<after>, and returns a list of L<Ghojo::Type::Attestation>, in
pages. Not implemented yet.

L<https://docs.github.com/rest/orgs/attestations?apiVersion=2026-03-10#list-attestations>

=item * orgs/list-attestations-bulk

C<POST /orgs/{org}/attestations/bulk-list>. List attestations by bulk
subject digests. It takes a required C<subject_digests> and the
optional C<predicate_type>, C<per_page>, C<before> and C<after>, and
returns a L<Ghojo::Type::Attestation::BulkList>, in pages. Not
implemented yet.

L<https://docs.github.com/rest/orgs/attestations?apiVersion=2026-03-10#list-attestations-by-bulk-subject-digests>

=item * orgs/list-blocked-users

C<GET /orgs/{org}/blocks>. List users blocked by an organization. It
returns a list of L<Ghojo::Type::User>.

L<https://docs.github.com/rest/orgs/blocking?apiVersion=2026-03-10#list-users-blocked-by-an-organization>

=item * orgs/list-failed-invitations

C<GET /orgs/{org}/failed_invitations>. List failed organization
invitations. It returns a list of
L<Ghojo::Type::Organization::Invitation>.

L<https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#list-failed-organization-invitations>

=item * orgs/list-for-authenticated-user

C<GET /user/orgs>. List organizations for the token user. It returns a
list of L<Ghojo::Type::Organization>.

L<https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#list-organizations-for-the-authenticated-user>

=item * orgs/list-for-user

C<GET /users/{username}/orgs>. List organizations for a user. It returns
a list of L<Ghojo::Type::Organization>.

L<https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#list-organizations-for-a-user>

=item * orgs/list-invitation-teams

C<GET /orgs/{org}/invitations/{invitation_id}/teams>. List organization
invitation teams. It returns a list of
L<Ghojo::Type::Organization::Team>.

L<https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#list-organization-invitation-teams>

=item * orgs/list-issue-fields

C<GET /orgs/{org}/issue-fields>. List issue fields for an organization.
It returns a list of L<Ghojo::Type::Organization::IssueField>. Not
implemented yet.

L<https://docs.github.com/rest/orgs/issue-fields?apiVersion=2026-03-10#list-issue-fields-for-an-organization>

=item * orgs/list-issue-types

C<GET /orgs/{org}/issue-types>. List issue types for an organization. It
returns a list of L<Ghojo::Type::Organization::IssueType>.

L<https://docs.github.com/rest/orgs/issue-types?apiVersion=2026-03-10#list-issue-types-for-an-organization>

=item * orgs/list-members

C<GET /orgs/{org}/members>. List organization members. It returns a list
of L<Ghojo::Type::User>.

L<https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#list-organization-members>

=item * orgs/list-memberships-for-authenticated-user

C<GET /user/memberships/orgs>. List organization memberships for the
token user. It returns a list of
L<Ghojo::Type::Organization::Membership>.

L<https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#list-organization-memberships-for-the-authenticated-user>

=item * orgs/list-org-role-teams

C<GET /orgs/{org}/organization-roles/{role_id}/teams>. List teams that
are assigned to an organization role. It takes the optional
C<per_page> and C<page>, and returns a list of
L<Ghojo::Type::Organization::Role::TeamAssignment>, in pages. Not
implemented yet.

L<https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#list-teams-that-are-assigned-to-an-organization-role>

=item * orgs/list-org-role-users

C<GET /orgs/{org}/organization-roles/{role_id}/users>. List users that
are assigned to an organization role. It takes the optional
C<per_page> and C<page>, and returns a list of
L<Ghojo::Type::Organization::Role::UserAssignment>, in pages. Not
implemented yet.

L<https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#list-users-that-are-assigned-to-an-organization-role>

=item * orgs/list-org-roles

C<GET /orgs/{org}/organization-roles>. Get all organization roles for an
organization. It returns a list of L<Ghojo::Type::Organization::Role>.

L<https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#get-all-organization-roles-for-an-organization>

=item * orgs/list-outside-collaborators

C<GET /orgs/{org}/outside_collaborators>. List outside collaborators for
an organization. It returns a list of L<Ghojo::Type::User>.

L<https://docs.github.com/rest/orgs/outside-collaborators?apiVersion=2026-03-10#list-outside-collaborators-for-an-organization>

=item * orgs/list-pat-grant-repositories

C<GET /orgs/{org}/personal-access-tokens/{pat_id}/repositories>. List
repositories a fine-grained personal access token has access to. It
takes the optional C<per_page> and C<page>, and returns a list of
L<Ghojo::Type::Repository>, in pages. Not implemented yet.

L<https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#list-repositories-a-fine-grained-personal-access-token-has-access-to>

=item * orgs/list-pat-grant-request-repositories

C<GET /orgs/{org}/personal-access-token-requests/{pat_request_id}/repositories>.
List repositories requested to be accessed by a fine-grained personal
access token. It takes the optional C<per_page> and C<page>, and
returns a list of L<Ghojo::Type::Repository>, in pages. Not
implemented yet.

L<https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#list-repositories-requested-to-be-accessed-by-a-fine-grained-personal-access-token>

=item * orgs/list-pat-grant-requests

C<GET /orgs/{org}/personal-access-token-requests>. List requests to
access organization resources with fine-grained personal access
tokens. It takes the optional C<owner>, C<repository>, C<permission>,
C<last_used_before>, C<last_used_after>, C<token_id>, C<sort>,
C<direction>, C<per_page> and C<page>, and returns a list of
L<Ghojo::Type::Organization::ProgrammaticAccessGrantRequest>, in
pages. Not implemented yet.

L<https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#list-requests-to-access-organization-resources-with-fine-grained-personal-access-tokens>

=item * orgs/list-pat-grants

C<GET /orgs/{org}/personal-access-tokens>. List fine-grained personal
access tokens with access to organization resources. It takes the
optional C<owner>, C<repository>, C<permission>, C<last_used_before>,
C<last_used_after>, C<token_id>, C<sort>, C<direction>, C<per_page>
and C<page>, and returns a list of
L<Ghojo::Type::Organization::ProgrammaticAccessGrant>, in pages.
Not implemented yet.

L<https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#list-fine-grained-personal-access-tokens-with-access-to-organization-resources>

=item * orgs/list-pending-invitations

C<GET /orgs/{org}/invitations>. List pending organization invitations.
It returns a list of L<Ghojo::Type::Organization::Invitation>.

L<https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#list-pending-organization-invitations>

=item * orgs/list-public-members

C<GET /orgs/{org}/public_members>. List public organization members. It
returns a list of L<Ghojo::Type::User>.

L<https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#list-public-organization-members>

=item * orgs/list-security-manager-teams

C<GET /orgs/{org}/security-managers>. List security manager teams. It
returns a list of L<Ghojo::Type::Organization::Team>.

L<https://docs.github.com/rest/orgs/security-managers?apiVersion=2026-03-10#list-security-manager-teams>

=item * orgs/list-webhook-deliveries

C<GET /orgs/{org}/hooks/{hook_id}/deliveries>. List deliveries for an
organization webhook. It takes the optional C<status>, C<per_page> and
C<cursor>, and returns a list of L<Ghojo::Type::Hook::Delivery>, in
pages. Not implemented yet.

L<https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#list-deliveries-for-an-organization-webhook>

=item * orgs/list-webhooks

C<GET /orgs/{org}/hooks>. List organization webhooks. It takes the
optional C<per_page> and C<page>, and returns a list of
L<Ghojo::Type::Hook>, in pages. Not implemented yet.

L<https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#list-organization-webhooks>

=item * orgs/ping-webhook

C<POST /orgs/{org}/hooks/{hook_id}/pings>. Ping an organization
webhook. It returns no body. Not implemented yet.

L<https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#ping-an-organization-webhook>

=item * orgs/redeliver-webhook-delivery

C<POST /orgs/{org}/hooks/{hook_id}/deliveries/{delivery_id}/attempts>.
Redeliver a delivery for an organization webhook. It returns no body.
Not implemented yet.

L<https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#redeliver-a-delivery-for-an-organization-webhook>

=item * orgs/remove-member

C<DELETE /orgs/{org}/members/{username}>. Remove an organization member.
It returns no body.

L<https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#remove-an-organization-member>

=item * orgs/remove-membership-for-user

C<DELETE /orgs/{org}/memberships/{username}>. Remove organization
membership for a user. It returns no body.

L<https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#remove-organization-membership-for-a-user>

=item * orgs/remove-outside-collaborator

C<DELETE /orgs/{org}/outside_collaborators/{username}>. Remove outside
collaborator from an organization. It returns no body.

L<https://docs.github.com/rest/orgs/outside-collaborators?apiVersion=2026-03-10#remove-outside-collaborator-from-an-organization>

=item * orgs/remove-public-membership-for-authenticated-user

C<DELETE /orgs/{org}/public_members/{username}>. Remove public
organization membership for the token user. It returns no body.

L<https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#remove-public-organization-membership-for-the-authenticated-user>

=item * orgs/remove-security-manager-team

C<DELETE /orgs/{org}/security-managers/teams/{team_slug}>. Remove a
security manager team. It returns no body.

L<https://docs.github.com/rest/orgs/security-managers?apiVersion=2026-03-10#remove-a-security-manager-team>

=item * orgs/review-pat-grant-request

C<POST /orgs/{org}/personal-access-token-requests/{pat_request_id}>.
Review a request to access organization resources with a fine-grained
personal access token. It takes a required C<action> and an optional
C<reason>, and returns no body. Not implemented yet.

L<https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#review-a-request-to-access-organization-resources-with-a-fine-grained-personal-access-token>

=item * orgs/review-pat-grant-requests-in-bulk

C<POST /orgs/{org}/personal-access-token-requests>. Review requests to
access organization resources with fine-grained personal access
tokens. It takes a required C<action> and the optional
C<pat_request_ids> and C<reason>, and returns no body. Not implemented
yet.

L<https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#review-requests-to-access-organization-resources-with-fine-grained-personal-access-tokens>

=item * orgs/revoke-all-org-roles-team

C<DELETE /orgs/{org}/organization-roles/teams/{team_slug}>. Remove all
organization roles for a team. It returns no body.

L<https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#remove-all-organization-roles-for-a-team>

=item * orgs/revoke-all-org-roles-user

C<DELETE /orgs/{org}/organization-roles/users/{username}>. Remove all
organization roles for a user. It returns no body.

L<https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#remove-all-organization-roles-for-a-user>

=item * orgs/revoke-org-role-team

C<DELETE /orgs/{org}/organization-roles/teams/{team_slug}/{role_id}>.
Remove an organization role from a team. It returns no body.

L<https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#remove-an-organization-role-from-a-team>

=item * orgs/revoke-org-role-user

C<DELETE /orgs/{org}/organization-roles/users/{username}/{role_id}>.
Remove an organization role from a user. It returns no body.

L<https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#remove-an-organization-role-from-a-user>

=item * orgs/set-cluster-deployment-records

C<POST /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}>.
Set cluster deployment records. It takes the required
C<logical_environment> and C<deployments> and the optional
C<physical_environment>, C<partial_success> and C<return_records>, and
returns a list of
L<Ghojo::Type::Organization::ArtifactDeploymentRecord>. Not
implemented yet.

L<https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#set-cluster-deployment-records>

=item * orgs/set-immutable-releases-settings

C<PUT /orgs/{org}/settings/immutable-releases>. Set immutable releases
settings for an organization. It takes a required
C<enforced_repositories> and an optional C<selected_repository_ids>,
and returns no body. Not implemented yet.

L<https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#set-immutable-releases-settings-for-an-organization>

=item * orgs/set-immutable-releases-settings-repositories

C<PUT /orgs/{org}/settings/immutable-releases/repositories>. Set
selected repositories for immutable releases enforcement. It takes the
required C<selected_repository_ids>, and returns no body. Not
implemented yet.

L<https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#set-selected-repositories-for-immutable-releases-enforcement>

=item * orgs/set-membership-for-user

C<PUT /orgs/{org}/memberships/{username}>. Set organization membership
for a user. It returns a L<Ghojo::Type::Organization::Membership>.

L<https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#set-organization-membership-for-a-user>

=item * orgs/set-public-membership-for-authenticated-user

C<PUT /orgs/{org}/public_members/{username}>. Set public organization
membership for the token user. It returns no body.

L<https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#set-public-organization-membership-for-the-authenticated-user>

=item * orgs/unblock-user

C<DELETE /orgs/{org}/blocks/{username}>. Unblock a user from an
organization. It returns no body.

L<https://docs.github.com/rest/orgs/blocking?apiVersion=2026-03-10#unblock-a-user-from-an-organization>

=item * orgs/update

C<PATCH /orgs/{org}>. Update an organization. It takes the optional
C<billing_email>, C<company>, C<email>, C<twitter_username>,
C<location>, C<name>, C<description>, C<has_organization_projects>,
C<has_repository_projects>, C<default_repository_permission>,
C<members_can_create_repositories>,
C<members_can_create_internal_repositories>,
C<members_can_create_private_repositories>,
C<members_can_create_public_repositories>,
C<members_allowed_repository_creation_type>,
C<members_can_create_pages>, C<members_can_create_public_pages>,
C<members_can_create_private_pages>,
C<members_can_fork_private_repositories>,
C<web_commit_signoff_required>, C<blog>,
C<advanced_security_enabled_for_new_repositories>,
C<dependabot_alerts_enabled_for_new_repositories>,
C<dependabot_security_updates_enabled_for_new_repositories>,
C<dependency_graph_enabled_for_new_repositories>,
C<secret_scanning_enabled_for_new_repositories>,
C<secret_scanning_push_protection_enabled_for_new_repositories>,
C<secret_scanning_push_protection_custom_link> and
C<deploy_keys_enabled_for_repositories>, and returns the organization
as a L<Ghojo::Type::Organization>. Not implemented yet.

L<https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#update-an-organization>

=item * orgs/update-issue-field

C<PATCH /orgs/{org}/issue-fields/{issue_field_id}>. Update issue field
for an organization. It takes the optional C<name>, C<description>,
C<visibility> and C<options>, and returns the field as a
L<Ghojo::Type::Organization::IssueField>. Not implemented yet.

L<https://docs.github.com/rest/orgs/issue-fields?apiVersion=2026-03-10#update-issue-field-for-an-organization>

=item * orgs/update-issue-type

C<PUT /orgs/{org}/issue-types/{issue_type_id}>. Update issue type for an
organization. It returns a L<Ghojo::Type::Organization::IssueType>.

L<https://docs.github.com/rest/orgs/issue-types?apiVersion=2026-03-10#update-issue-type-for-an-organization>

=item * orgs/update-membership-for-authenticated-user

C<PATCH /user/memberships/orgs/{org}>. Update an organization membership
for the token user. It returns a
L<Ghojo::Type::Organization::Membership>.

L<https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#update-an-organization-membership-for-the-authenticated-user>

=item * orgs/update-pat-access

C<POST /orgs/{org}/personal-access-tokens/{pat_id}>. Update the access a
fine-grained personal access token has to organization resources. It
takes a required C<action>, and returns no body. Not implemented yet.

L<https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#update-the-access-a-fine-grained-personal-access-token-has-to-organization-resources>

=item * orgs/update-pat-accesses

C<POST /orgs/{org}/personal-access-tokens>. Update the access to
organization resources via fine-grained personal access tokens. It
takes the required C<action> and C<pat_ids>, and returns no body. Not
implemented yet.

L<https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#update-the-access-to-organization-resources-via-fine-grained-personal-access-tokens>

=item * orgs/update-webhook

C<PATCH /orgs/{org}/hooks/{hook_id}>. Update an organization webhook.
It takes the optional C<config>, C<events>, C<active> and C<name>, and
returns the webhook as a L<Ghojo::Type::Hook>. Not implemented yet.

L<https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#update-an-organization-webhook>

=item * orgs/update-webhook-config-for-org

C<PATCH /orgs/{org}/hooks/{hook_id}/config>. Update a webhook
configuration for an organization. It takes the optional C<url>,
C<content_type>, C<secret> and C<insecure_ssl>, and returns a
L<Ghojo::Type::Hook::Config>. Not implemented yet.

L<https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#update-a-webhook-configuration-for-an-organization>

=item * repos/create-org-ruleset

C<POST /orgs/{org}/rulesets>. Create an organization repository
ruleset. It takes the required C<name> and C<enforcement> and the
optional C<target>, C<bypass_actors>, C<conditions> and C<rules>, and
returns the new ruleset as a L<Ghojo::Type::Ruleset>. Not implemented
yet.

L<https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#create-an-organization-repository-ruleset>

=item * repos/delete-org-ruleset

C<DELETE /orgs/{org}/rulesets/{ruleset_id}>. Delete an organization
repository ruleset. It returns no body. Not implemented yet.

L<https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#delete-an-organization-repository-ruleset>

=item * repos/get-org-rule-suite

C<GET /orgs/{org}/rulesets/rule-suites/{rule_suite_id}>. Get an
organization rule suite. It takes an optional C<include_metadata>, and
returns a L<Ghojo::Type::Repository::RuleSuite>. Not implemented yet.

L<https://docs.github.com/rest/orgs/rule-suites?apiVersion=2026-03-10#get-an-organization-rule-suite>

=item * repos/get-org-rule-suites

C<GET /orgs/{org}/rulesets/rule-suites>. List organization rule suites.
It takes the optional C<ref>, C<repository_name>, C<time_period>,
C<actor_name>, C<rule_suite_result>, C<evaluate_status>, C<per_page>
and C<page>, and returns a list of
L<Ghojo::Type::Repository::RuleSuite>, in pages. Not implemented yet.

L<https://docs.github.com/rest/orgs/rule-suites?apiVersion=2026-03-10#list-organization-rule-suites>

=item * repos/get-org-ruleset

C<GET /orgs/{org}/rulesets/{ruleset_id}>. Get an organization
repository ruleset. It returns a L<Ghojo::Type::Ruleset>. Not
implemented yet.

L<https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-an-organization-repository-ruleset>

=item * repos/get-org-rulesets

C<GET /orgs/{org}/rulesets>. Get all organization repository rulesets.
It takes the optional C<targets>, C<per_page> and C<page>, and returns
a list of L<Ghojo::Type::Ruleset>, in pages. Not implemented yet.

L<https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-all-organization-repository-rulesets>

=item * repos/update-org-ruleset

C<PUT /orgs/{org}/rulesets/{ruleset_id}>. Update an organization
repository ruleset. It takes the optional C<name>, C<target>,
C<enforcement>, C<bypass_actors>, C<conditions> and C<rules>, and
returns the ruleset as a L<Ghojo::Type::Ruleset>. Not implemented yet.

L<https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#update-an-organization-repository-ruleset>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<orgs> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
