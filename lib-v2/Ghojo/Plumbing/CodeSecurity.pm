package Ghojo::Plumbing::CodeSecurity;
use v5.40;

my %Endpoints = (
	'code-security/attach-configuration' => {
		method      => 'POST',
		path        => '/orgs/{org}/code-security/configurations/{configuration_id}/attach',
		parameters  => [
			{ name => 'org',                     in => 'path', type => 'string',  required => true  },
			{ name => 'configuration_id',        in => 'path', type => 'integer', required => true  },
			{ name => 'scope',                   in => 'body', type => 'string',  required => true  },
			{ name => 'selected_repository_ids', in => 'body', type => 'array',   required => false },
			],
		success     => [ 202 ],
		pages       => false,
		list_key    => undef,
		media_types => { 202 => [ 'application/json' ] },
		returns     => 'empty_object',
		scopes      => [ 'write:org' ],
		summary     => 'Attach a configuration to repositories',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#attach-a-configuration-to-repositories',
		},
	'code-security/attach-enterprise-configuration' => {
		method      => 'POST',
		path        => '/enterprises/{enterprise}/code-security/configurations/{configuration_id}/attach',
		parameters  => [
			{ name => 'enterprise',       in => 'path', type => 'string',  required => true },
			{ name => 'configuration_id', in => 'path', type => 'integer', required => true },
			{ name => 'scope',            in => 'body', type => 'string',  required => true },
			],
		success     => [ 202 ],
		pages       => false,
		list_key    => undef,
		media_types => { 202 => [ 'application/json' ] },
		returns     => 'empty_object',
		scopes      => [ 'admin:enterprise' ],
		summary     => 'Attach an enterprise configuration to repositories',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#attach-an-enterprise-configuration-to-repositories',
		},
	'code-security/create-configuration' => {
		method      => 'POST',
		path        => '/orgs/{org}/code-security/configurations',
		parameters  => [
			{ name => 'org',                                             in => 'path', type => 'string', required => true  },
			{ name => 'name',                                            in => 'body', type => 'string', required => true  },
			{ name => 'description',                                     in => 'body', type => 'string', required => false },
			{ name => 'advanced_security',                               in => 'body', type => 'string', required => false },
			{ name => 'code_security',                                   in => 'body', type => 'string', required => false },
			{ name => 'dependency_graph',                                in => 'body', type => 'string', required => false },
			{ name => 'dependency_graph_autosubmit_action',              in => 'body', type => 'string', required => false },
			{ name => 'dependency_graph_autosubmit_action_options',      in => 'body', type => 'object', required => false },
			{ name => 'dependabot_alerts',                               in => 'body', type => 'string', required => false },
			{ name => 'dependabot_reachability',                         in => 'body', type => 'string', required => false },
			{ name => 'dependabot_security_updates',                     in => 'body', type => 'string', required => false },
			{ name => 'dependabot_delegated_alert_dismissal',            in => 'body', type => 'string', required => false },
			{ name => 'code_scanning_options',                           in => 'body', type => 'object', required => false },
			{ name => 'code_scanning_default_setup',                     in => 'body', type => 'string', required => false },
			{ name => 'code_scanning_default_setup_options',             in => 'body', type => 'object', required => false },
			{ name => 'code_scanning_delegated_alert_dismissal',         in => 'body', type => 'string', required => false },
			{ name => 'secret_protection',                               in => 'body', type => 'string', required => false },
			{ name => 'secret_scanning',                                 in => 'body', type => 'string', required => false },
			{ name => 'secret_scanning_push_protection',                 in => 'body', type => 'string', required => false },
			{ name => 'secret_scanning_delegated_bypass',                in => 'body', type => 'string', required => false },
			{ name => 'secret_scanning_delegated_bypass_options',        in => 'body', type => 'object', required => false },
			{ name => 'secret_scanning_validity_checks',                 in => 'body', type => 'string', required => false },
			{ name => 'secret_scanning_non_provider_patterns',           in => 'body', type => 'string', required => false },
			{ name => 'secret_scanning_generic_secrets',                 in => 'body', type => 'string', required => false },
			{ name => 'secret_scanning_generic_secrets_push_protection', in => 'body', type => 'string', required => false },
			{ name => 'secret_scanning_delegated_alert_dismissal',       in => 'body', type => 'string', required => false },
			{ name => 'secret_scanning_extended_metadata',               in => 'body', type => 'string', required => false },
			{ name => 'private_vulnerability_reporting',                 in => 'body', type => 'string', required => false },
			{ name => 'enforcement',                                     in => 'body', type => 'string', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CodeSecurity::Configuration',
		scopes      => [ 'write:org' ],
		summary     => 'Create a code security configuration',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#create-a-code-security-configuration',
		},
	'code-security/create-configuration-for-enterprise' => {
		method      => 'POST',
		path        => '/enterprises/{enterprise}/code-security/configurations',
		parameters  => [
			{ name => 'enterprise',                                      in => 'path', type => 'string', required => true  },
			{ name => 'name',                                            in => 'body', type => 'string', required => true  },
			{ name => 'description',                                     in => 'body', type => 'string', required => false },
			{ name => 'advanced_security',                               in => 'body', type => 'string', required => false },
			{ name => 'code_security',                                   in => 'body', type => 'string', required => false },
			{ name => 'dependency_graph',                                in => 'body', type => 'string', required => false },
			{ name => 'dependency_graph_autosubmit_action',              in => 'body', type => 'string', required => false },
			{ name => 'dependency_graph_autosubmit_action_options',      in => 'body', type => 'object', required => false },
			{ name => 'dependabot_alerts',                               in => 'body', type => 'string', required => false },
			{ name => 'dependabot_reachability',                         in => 'body', type => 'string', required => false },
			{ name => 'dependabot_security_updates',                     in => 'body', type => 'string', required => false },
			{ name => 'code_scanning_options',                           in => 'body', type => 'object', required => false },
			{ name => 'code_scanning_default_setup',                     in => 'body', type => 'string', required => false },
			{ name => 'code_scanning_default_setup_options',             in => 'body', type => 'object', required => false },
			{ name => 'code_scanning_delegated_alert_dismissal',         in => 'body', type => 'string', required => false },
			{ name => 'secret_protection',                               in => 'body', type => 'string', required => false },
			{ name => 'secret_scanning',                                 in => 'body', type => 'string', required => false },
			{ name => 'secret_scanning_push_protection',                 in => 'body', type => 'string', required => false },
			{ name => 'secret_scanning_validity_checks',                 in => 'body', type => 'string', required => false },
			{ name => 'secret_scanning_non_provider_patterns',           in => 'body', type => 'string', required => false },
			{ name => 'secret_scanning_generic_secrets',                 in => 'body', type => 'string', required => false },
			{ name => 'secret_scanning_generic_secrets_push_protection', in => 'body', type => 'string', required => false },
			{ name => 'secret_scanning_delegated_alert_dismissal',       in => 'body', type => 'string', required => false },
			{ name => 'secret_scanning_extended_metadata',               in => 'body', type => 'string', required => false },
			{ name => 'private_vulnerability_reporting',                 in => 'body', type => 'string', required => false },
			{ name => 'enforcement',                                     in => 'body', type => 'string', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CodeSecurity::Configuration',
		scopes      => [ 'admin:enterprise' ],
		summary     => 'Create a code security configuration for an enterprise',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#create-a-code-security-configuration-for-an-enterprise',
		},
	'code-security/delete-configuration' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/code-security/configurations/{configuration_id}',
		parameters  => [
			{ name => 'org',              in => 'path', type => 'string',  required => true },
			{ name => 'configuration_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'write:org' ],
		summary     => 'Delete a code security configuration',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#delete-a-code-security-configuration',
		},
	'code-security/delete-configuration-for-enterprise' => {
		method      => 'DELETE',
		path        => '/enterprises/{enterprise}/code-security/configurations/{configuration_id}',
		parameters  => [
			{ name => 'enterprise',       in => 'path', type => 'string',  required => true },
			{ name => 'configuration_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'admin:enterprise' ],
		summary     => 'Delete a code security configuration for an enterprise',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#delete-a-code-security-configuration-for-an-enterprise',
		},
	'code-security/detach-configuration' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/code-security/configurations/detach',
		parameters  => [
			{ name => 'org',                     in => 'path', type => 'string', required => true },
			{ name => 'selected_repository_ids', in => 'body', type => 'array',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'write:org' ],
		summary     => 'Detach configurations from repositories',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#detach-configurations-from-repositories',
		},
	'code-security/get-configuration' => {
		method      => 'GET',
		path        => '/orgs/{org}/code-security/configurations/{configuration_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',              in => 'path', type => 'string',  required => true },
			{ name => 'configuration_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::CodeSecurity::Configuration',
		scopes      => [ 'write:org' ],
		summary     => 'Get a code security configuration',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-a-code-security-configuration',
		},
	'code-security/get-configuration-for-repository' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/code-security-configuration',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200, 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 204 => [], 304 => [] },
		returns     => 'Ghojo::Type::Repository::CodeSecurityConfiguration',
		scopes      => [ 'repo' ],
		summary     => 'Get the code security configuration associated with a repository',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-the-code-security-configuration-associated-with-a-repository',
		},
	'code-security/get-configurations-for-enterprise' => {
		method      => 'GET',
		path        => '/enterprises/{enterprise}/code-security/configurations',
		stub        => true,
		parameters  => [
			{ name => 'enterprise', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',   in => 'query', type => 'integer', required => false },
			{ name => 'before',     in => 'query', type => 'string',  required => false },
			{ name => 'after',      in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CodeSecurity::Configuration',
		scopes      => [ 'read:enterprise' ],
		summary     => 'Get code security configurations for an enterprise',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-code-security-configurations-for-an-enterprise',
		},
	'code-security/get-configurations-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/code-security/configurations',
		stub        => true,
		parameters  => [
			{ name => 'org',         in => 'path',  type => 'string',  required => true  },
			{ name => 'target_type', in => 'query', type => 'string',  required => false },
			{ name => 'per_page',    in => 'query', type => 'integer', required => false },
			{ name => 'before',      in => 'query', type => 'string',  required => false },
			{ name => 'after',       in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CodeSecurity::Configuration',
		scopes      => [ 'read:org' ],
		summary     => 'Get code security configurations for an organization',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-code-security-configurations-for-an-organization',
		},
	'code-security/get-default-configurations' => {
		method      => 'GET',
		path        => '/orgs/{org}/code-security/configurations/defaults',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::CodeSecurity::DefaultConfiguration',
		scopes      => [ 'read:org' ],
		summary     => 'Get default code security configurations',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-default-code-security-configurations',
		},
	'code-security/get-default-configurations-for-enterprise' => {
		method      => 'GET',
		path        => '/enterprises/{enterprise}/code-security/configurations/defaults',
		stub        => true,
		parameters  => [
			{ name => 'enterprise', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CodeSecurity::DefaultConfiguration',
		scopes      => [ 'read:enterprise' ],
		summary     => 'Get default code security configurations for an enterprise',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-default-code-security-configurations-for-an-enterprise',
		},
	'code-security/get-repositories-for-configuration' => {
		method      => 'GET',
		path        => '/orgs/{org}/code-security/configurations/{configuration_id}/repositories',
		stub        => true,
		parameters  => [
			{ name => 'org',              in => 'path',  type => 'string',  required => true  },
			{ name => 'configuration_id', in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page',         in => 'query', type => 'integer', required => false },
			{ name => 'before',           in => 'query', type => 'string',  required => false },
			{ name => 'after',            in => 'query', type => 'string',  required => false },
			{ name => 'status',           in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CodeSecurity::Configuration::Repository',
		scopes      => [ 'read:org' ],
		summary     => 'Get repositories associated with a code security configuration',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-repositories-associated-with-a-code-security-configuration',
		},
	'code-security/get-repositories-for-enterprise-configuration' => {
		method      => 'GET',
		path        => '/enterprises/{enterprise}/code-security/configurations/{configuration_id}/repositories',
		stub        => true,
		parameters  => [
			{ name => 'enterprise',       in => 'path',  type => 'string',  required => true  },
			{ name => 'configuration_id', in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page',         in => 'query', type => 'integer', required => false },
			{ name => 'before',           in => 'query', type => 'string',  required => false },
			{ name => 'after',            in => 'query', type => 'string',  required => false },
			{ name => 'status',           in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CodeSecurity::Configuration::Repository',
		scopes      => [ 'read:enterprise' ],
		summary     => 'Get repositories associated with an enterprise code security configuration',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-repositories-associated-with-an-enterprise-code-security-configuration',
		},
	'code-security/get-single-configuration-for-enterprise' => {
		method      => 'GET',
		path        => '/enterprises/{enterprise}/code-security/configurations/{configuration_id}',
		stub        => true,
		parameters  => [
			{ name => 'enterprise',       in => 'path', type => 'string',  required => true },
			{ name => 'configuration_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::CodeSecurity::Configuration',
		scopes      => [ 'read:enterprise' ],
		summary     => 'Retrieve a code security configuration of an enterprise',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#retrieve-a-code-security-configuration-of-an-enterprise',
		},
	'code-security/set-configuration-as-default' => {
		method      => 'PUT',
		path        => '/orgs/{org}/code-security/configurations/{configuration_id}/defaults',
		parameters  => [
			{ name => 'org',                   in => 'path', type => 'string',  required => true  },
			{ name => 'configuration_id',      in => 'path', type => 'integer', required => true  },
			{ name => 'default_for_new_repos', in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CodeSecurity::DefaultConfiguration',
		scopes      => [ 'write:org' ],
		summary     => 'Set a code security configuration as a default for an organization',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#set-a-code-security-configuration-as-a-default-for-an-organization',
		},
	'code-security/set-configuration-as-default-for-enterprise' => {
		method      => 'PUT',
		path        => '/enterprises/{enterprise}/code-security/configurations/{configuration_id}/defaults',
		parameters  => [
			{ name => 'enterprise',            in => 'path', type => 'string',  required => true  },
			{ name => 'configuration_id',      in => 'path', type => 'integer', required => true  },
			{ name => 'default_for_new_repos', in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CodeSecurity::DefaultConfiguration',
		scopes      => [ 'admin:enterprise' ],
		summary     => 'Set a code security configuration as a default for an enterprise',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#set-a-code-security-configuration-as-a-default-for-an-enterprise',
		},
	'code-security/update-configuration' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/code-security/configurations/{configuration_id}',
		parameters  => [
			{ name => 'org',                                             in => 'path', type => 'string',  required => true  },
			{ name => 'configuration_id',                                in => 'path', type => 'integer', required => true  },
			{ name => 'name',                                            in => 'body', type => 'string',  required => false },
			{ name => 'description',                                     in => 'body', type => 'string',  required => false },
			{ name => 'advanced_security',                               in => 'body', type => 'string',  required => false },
			{ name => 'code_security',                                   in => 'body', type => 'string',  required => false },
			{ name => 'dependency_graph',                                in => 'body', type => 'string',  required => false },
			{ name => 'dependency_graph_autosubmit_action',              in => 'body', type => 'string',  required => false },
			{ name => 'dependency_graph_autosubmit_action_options',      in => 'body', type => 'object',  required => false },
			{ name => 'dependabot_alerts',                               in => 'body', type => 'string',  required => false },
			{ name => 'dependabot_reachability',                         in => 'body', type => 'string',  required => false },
			{ name => 'dependabot_security_updates',                     in => 'body', type => 'string',  required => false },
			{ name => 'dependabot_delegated_alert_dismissal',            in => 'body', type => 'string',  required => false },
			{ name => 'code_scanning_default_setup',                     in => 'body', type => 'string',  required => false },
			{ name => 'code_scanning_default_setup_options',             in => 'body', type => 'object',  required => false },
			{ name => 'code_scanning_options',                           in => 'body', type => 'object',  required => false },
			{ name => 'code_scanning_delegated_alert_dismissal',         in => 'body', type => 'string',  required => false },
			{ name => 'secret_protection',                               in => 'body', type => 'string',  required => false },
			{ name => 'secret_scanning',                                 in => 'body', type => 'string',  required => false },
			{ name => 'secret_scanning_push_protection',                 in => 'body', type => 'string',  required => false },
			{ name => 'secret_scanning_delegated_bypass',                in => 'body', type => 'string',  required => false },
			{ name => 'secret_scanning_delegated_bypass_options',        in => 'body', type => 'object',  required => false },
			{ name => 'secret_scanning_validity_checks',                 in => 'body', type => 'string',  required => false },
			{ name => 'secret_scanning_non_provider_patterns',           in => 'body', type => 'string',  required => false },
			{ name => 'secret_scanning_generic_secrets',                 in => 'body', type => 'string',  required => false },
			{ name => 'secret_scanning_generic_secrets_push_protection', in => 'body', type => 'string',  required => false },
			{ name => 'secret_scanning_delegated_alert_dismissal',       in => 'body', type => 'string',  required => false },
			{ name => 'secret_scanning_extended_metadata',               in => 'body', type => 'string',  required => false },
			{ name => 'private_vulnerability_reporting',                 in => 'body', type => 'string',  required => false },
			{ name => 'enforcement',                                     in => 'body', type => 'string',  required => false },
			],
		success     => [ 200, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 204 => [] },
		returns     => 'Ghojo::Type::CodeSecurity::Configuration',
		scopes      => [ 'write:org' ],
		summary     => 'Update a code security configuration',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#update-a-code-security-configuration',
		},
	'code-security/update-enterprise-configuration' => {
		method      => 'PATCH',
		path        => '/enterprises/{enterprise}/code-security/configurations/{configuration_id}',
		parameters  => [
			{ name => 'enterprise',                                      in => 'path', type => 'string',  required => true  },
			{ name => 'configuration_id',                                in => 'path', type => 'integer', required => true  },
			{ name => 'name',                                            in => 'body', type => 'string',  required => false },
			{ name => 'description',                                     in => 'body', type => 'string',  required => false },
			{ name => 'advanced_security',                               in => 'body', type => 'string',  required => false },
			{ name => 'code_security',                                   in => 'body', type => 'string',  required => false },
			{ name => 'dependency_graph',                                in => 'body', type => 'string',  required => false },
			{ name => 'dependency_graph_autosubmit_action',              in => 'body', type => 'string',  required => false },
			{ name => 'dependency_graph_autosubmit_action_options',      in => 'body', type => 'object',  required => false },
			{ name => 'dependabot_alerts',                               in => 'body', type => 'string',  required => false },
			{ name => 'dependabot_reachability',                         in => 'body', type => 'string',  required => false },
			{ name => 'dependabot_security_updates',                     in => 'body', type => 'string',  required => false },
			{ name => 'code_scanning_default_setup',                     in => 'body', type => 'string',  required => false },
			{ name => 'code_scanning_default_setup_options',             in => 'body', type => 'object',  required => false },
			{ name => 'code_scanning_options',                           in => 'body', type => 'object',  required => false },
			{ name => 'code_scanning_delegated_alert_dismissal',         in => 'body', type => 'string',  required => false },
			{ name => 'secret_protection',                               in => 'body', type => 'string',  required => false },
			{ name => 'secret_scanning',                                 in => 'body', type => 'string',  required => false },
			{ name => 'secret_scanning_push_protection',                 in => 'body', type => 'string',  required => false },
			{ name => 'secret_scanning_validity_checks',                 in => 'body', type => 'string',  required => false },
			{ name => 'secret_scanning_non_provider_patterns',           in => 'body', type => 'string',  required => false },
			{ name => 'secret_scanning_generic_secrets',                 in => 'body', type => 'string',  required => false },
			{ name => 'secret_scanning_generic_secrets_push_protection', in => 'body', type => 'string',  required => false },
			{ name => 'secret_scanning_delegated_alert_dismissal',       in => 'body', type => 'string',  required => false },
			{ name => 'secret_scanning_extended_metadata',               in => 'body', type => 'string',  required => false },
			{ name => 'private_vulnerability_reporting',                 in => 'body', type => 'string',  required => false },
			{ name => 'enforcement',                                     in => 'body', type => 'string',  required => false },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::CodeSecurity::Configuration',
		scopes      => [ 'admin:enterprise' ],
		summary     => 'Update a custom code security configuration for an enterprise',
		docs        => 'https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#update-a-custom-code-security-configuration-for-an-enterprise',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::CodeSecurity - the code security configuration operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::CodeSecurity;

	my $endpoint = Ghojo::Plumbing::CodeSecurity->endpoints->{'code-security/get-configurations-for-org'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /orgs/{org}/code-security/configurations

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<code-security/>: code security configurations, the named sets of
security settings (GitHub Advanced Security, Dependabot, code scanning,
secret scanning and so on) that an enterprise or organization attaches
to its repositories. The operations create, change and delete
configurations, attach them to and detach them from repositories,
choose the defaults for new repositories, and show which configuration
a repository has.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</orgs/{org}/code-security/configurations/{configuration_id}>.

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
operation that answers yes or no with its status, C<empty_object> for
an operation whose success body is an empty JSON object, C<{}>, or
C<undef> for an operation that sends no body.

=item * scopes

An array reference of the classic token scopes that every call needs.
When it lists several, the call needs every one of them.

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

=item * code-security/attach-configuration

C<POST /orgs/{org}/code-security/configurations/{configuration_id}/attach>.
Attach a code security configuration to repositories. It requires the
C<org>, the C<configuration_id> and the C<scope>: C<all>,
C<all_without_configurations>, C<public>, C<private_or_internal>, or
C<selected> with the repository IDs in C<selected_repository_ids>. A
repository that already has a configuration gets this one instead, and
without enough GitHub Advanced Security licenses a repository gets
only the free features. The token user must be an administrator or
security manager of the organization, and must also be able to manage
the enterprise's code security settings to attach an
enterprise-enforced configuration. GitHub answers 202: it has accepted
the request and attaches the configuration later, so a success holds
nothing and doesn't mean the repositories have the configuration yet.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#attach-a-configuration-to-repositories>

=item * code-security/attach-enterprise-configuration

C<POST /enterprises/{enterprise}/code-security/configurations/{configuration_id}/attach>.
Attach an enterprise code security configuration to repositories. It
requires the C<enterprise>, the C<configuration_id> and the C<scope>,
C<all> or C<all_without_configurations>, which says which repositories
get it; a repository that already has a configuration gets this one
instead. Without enough GitHub Advanced Security licenses, a
repository gets only the free features. The token user must be an
administrator of the enterprise. GitHub answers 202: it has accepted
the request and attaches the configuration later, so a success holds
nothing and doesn't mean the repositories have the configuration yet.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#attach-an-enterprise-configuration-to-repositories>

=item * code-security/create-configuration

C<POST /orgs/{org}/code-security/configurations>. Create a code
security configuration in an organization. It requires the C<org> and
a C<name>, unique in the organization, and optionally takes a
C<description>, the C<enforcement>, and the status of each security
feature, such as C<advanced_security>, C<dependabot_alerts> or
C<secret_scanning>. The token user must be an administrator or
security manager of the organization. A success holds the new
L<Ghojo::Type::CodeSecurity::Configuration>.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#create-a-code-security-configuration>

=item * code-security/create-configuration-for-enterprise

C<POST /enterprises/{enterprise}/code-security/configurations>. Create
a code security configuration in an enterprise. It requires the
C<enterprise> and a C<name>, unique in the enterprise, and optionally
takes a C<description>, the C<enforcement>, and the status of each
security feature, such as C<advanced_security>, C<dependabot_alerts>
or C<secret_scanning>. The token user must be an administrator of the
enterprise. A success holds the new
L<Ghojo::Type::CodeSecurity::Configuration>.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#create-a-code-security-configuration-for-an-enterprise>

=item * code-security/delete-configuration

C<DELETE /orgs/{org}/code-security/configurations/{configuration_id}>.
Delete a code security configuration from an organization. It requires
the C<org> and the C<configuration_id>. The repositories it was
attached to keep their settings but no longer have a configuration.
The token user must be an administrator or security manager of the
organization. This response returns no message body.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#delete-a-code-security-configuration>

=item * code-security/delete-configuration-for-enterprise

C<DELETE /enterprises/{enterprise}/code-security/configurations/{configuration_id}>.
Delete a code security configuration from an enterprise. It requires
the C<enterprise> and the C<configuration_id>. The repositories it was
attached to keep their settings but no longer have a configuration.
The token user must be an administrator of the enterprise. This
response returns no message body.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#delete-a-code-security-configuration-for-an-enterprise>

=item * code-security/detach-configuration

C<DELETE /orgs/{org}/code-security/configurations/detach>. Detach
whatever code security configuration each repository in
C<selected_repository_ids> has. It requires the C<org> and
C<selected_repository_ids>, an array reference of 1 to 250 repository
IDs. The repositories keep their settings but no longer have a
configuration. A repository with an active enterprise-enforced
configuration is skipped unless the token user can manage the
enterprise's code security settings, and the call still succeeds if
every repository is skipped. The token user must be an administrator
or security manager of the organization. This response returns no
message body.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#detach-configurations-from-repositories>

=item * code-security/get-configuration

C<GET /orgs/{org}/code-security/configurations/{configuration_id}>.
Get one of an organization's code security configurations. The token
user must be an administrator or security manager of the
organization. It returns a L<Ghojo::Type::CodeSecurity::Configuration>.
Not implemented yet.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-a-code-security-configuration>

=item * code-security/get-configuration-for-repository

C<GET /repos/{owner}/{repo}/code-security-configuration>. Get the code
security configuration that manages a repository's security settings.
The token user must be an administrator or security manager of the
organization. It returns a
L<Ghojo::Type::Repository::CodeSecurityConfiguration> with the
attachment status and the configuration. GitHub answers 204 when the
repository has no configuration. This response returns no message
body. Not implemented yet.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-the-code-security-configuration-associated-with-a-repository>

=item * code-security/get-configurations-for-enterprise

C<GET /enterprises/{enterprise}/code-security/configurations>. Get the
code security configurations an enterprise has, optionally from the
C<before> or C<after> cursor. The token user must be an administrator
of the enterprise. It returns a paged list of
L<Ghojo::Type::CodeSecurity::Configuration>. Not implemented yet.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-code-security-configurations-for-an-enterprise>

=item * code-security/get-configurations-for-org

C<GET /orgs/{org}/code-security/configurations>. Get the code security
configurations an organization can use, optionally only the
C<global> ones with C<target_type>, and optionally from the C<before>
or C<after> cursor. The token user must be an administrator or
security manager of the organization. It returns a paged list of
L<Ghojo::Type::CodeSecurity::Configuration>. Not implemented yet.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-code-security-configurations-for-an-organization>

=item * code-security/get-default-configurations

C<GET /orgs/{org}/code-security/configurations/defaults>. Get the
organization's default code security configurations, the ones applied
to new repositories. The token user must be an administrator or
security manager of the organization. It returns a list of
L<Ghojo::Type::CodeSecurity::DefaultConfiguration>, each with the
kind of new repository it applies to and the configuration. Not
implemented yet.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-default-code-security-configurations>

=item * code-security/get-default-configurations-for-enterprise

C<GET /enterprises/{enterprise}/code-security/configurations/defaults>.
Get the enterprise's default code security configurations, the ones
applied to new repositories. The token user must be an administrator
of the enterprise. It returns a list of
L<Ghojo::Type::CodeSecurity::DefaultConfiguration>, each with the
kind of new repository it applies to and the configuration. Not
implemented yet.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-default-code-security-configurations-for-an-enterprise>

=item * code-security/get-repositories-for-configuration

C<GET /orgs/{org}/code-security/configurations/{configuration_id}/repositories>.
Get the repositories a code security configuration is attached to,
optionally only those whose attachment C<status> is in a
comma-separated list, and optionally from the C<before> or C<after>
cursor. The token user must be an administrator or security manager
of the organization. It returns a paged list of
L<Ghojo::Type::CodeSecurity::Configuration::Repository>, each with the
attachment status and the repository. Not implemented yet.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-repositories-associated-with-a-code-security-configuration>

=item * code-security/get-repositories-for-enterprise-configuration

C<GET /enterprises/{enterprise}/code-security/configurations/{configuration_id}/repositories>.
Get the repositories an enterprise code security configuration is
attached to, optionally only those whose attachment C<status> is in a
comma-separated list, and optionally from the C<before> or C<after>
cursor. The token user must be an administrator of the enterprise. It
returns a paged list of
L<Ghojo::Type::CodeSecurity::Configuration::Repository>, each with the
attachment status and the repository. Not implemented yet.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-repositories-associated-with-an-enterprise-code-security-configuration>

=item * code-security/get-single-configuration-for-enterprise

C<GET /enterprises/{enterprise}/code-security/configurations/{configuration_id}>.
Get one of an enterprise's code security configurations. The token
user must be an administrator of the enterprise. It returns a
L<Ghojo::Type::CodeSecurity::Configuration>. Not implemented yet.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#retrieve-a-code-security-configuration-of-an-enterprise>

=item * code-security/set-configuration-as-default

C<PUT /orgs/{org}/code-security/configurations/{configuration_id}/defaults>.
Make a code security configuration the organization's default for new
repositories. Both C<org> and C<configuration_id> are required. It
takes the optional C<default_for_new_repos>, the kind of new
repository it applies to: C<all>, C<none>, C<private_and_internal> or
C<public>. The token user must be an administrator or security manager
of the organization. A success holds a
L<Ghojo::Type::CodeSecurity::DefaultConfiguration> with the
configuration and the kind of new repository it now applies to. A
classic token needs the C<write:org> scope, and also
C<admin:enterprise> to make an enterprise-enforced configuration the
default.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#set-a-code-security-configuration-as-a-default-for-an-organization>

=item * code-security/set-configuration-as-default-for-enterprise

C<PUT /enterprises/{enterprise}/code-security/configurations/{configuration_id}/defaults>.
Make a code security configuration the default for new repositories in
the enterprise's organizations that don't have a default of their own.
Both C<enterprise> and C<configuration_id> are required. It takes the
optional C<default_for_new_repos>, the kind of new repository it
applies to: C<all>, C<none>, C<private_and_internal> or C<public>.
The token user must be an administrator of the enterprise. A success
holds a L<Ghojo::Type::CodeSecurity::DefaultConfiguration> with the
configuration and the kind of new repository it now applies to. A
classic token needs the C<admin:enterprise> scope.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#set-a-code-security-configuration-as-a-default-for-an-enterprise>

=item * code-security/update-configuration

C<PATCH /orgs/{org}/code-security/configurations/{configuration_id}>.
Update a code security configuration in an organization. It requires
the C<org> and the C<configuration_id>, and takes any of the settings
that L</code-security/create-configuration> takes, all optional; it
changes only the ones given. The token user must be an administrator
or security manager of the organization. A success holds the updated
L<Ghojo::Type::CodeSecurity::Configuration>. GitHub answers 204 when
nothing changed. This response returns no message body, and the
success holds nothing.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#update-a-code-security-configuration>

=item * code-security/update-enterprise-configuration

C<PATCH /enterprises/{enterprise}/code-security/configurations/{configuration_id}>.
Update a custom code security configuration in an enterprise. It
requires the C<enterprise> and the C<configuration_id>, and takes any
of the settings that
L</code-security/create-configuration-for-enterprise> takes, all
optional; it changes only the ones given. The token user must be an
administrator of the enterprise. A success holds the updated
L<Ghojo::Type::CodeSecurity::Configuration>. A success may also be a
C<304 Not Modified>, meaning nothing changed, with no body.

L<https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#update-a-custom-code-security-configuration-for-an-enterprise>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<code-security> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
