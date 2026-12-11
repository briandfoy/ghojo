package Ghojo::Plumbing::Agents;
use v5.40;

my %Endpoints = (
	'agents/add-selected-repo-to-org-secret' => {
		method      => 'PUT',
		path        => '/orgs/{org}/agents/secrets/{secret_name}/repositories/{repository_id}',
		parameters  => [
			{ name => 'org',           in => 'path', type => 'string',  required => true },
			{ name => 'secret_name',   in => 'path', type => 'string',  required => true },
			{ name => 'repository_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'admin:org' ],
		private_scopes => [ 'repo' ],
		summary     => 'Add selected repository to an organization secret',
		docs        => 'https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#add-selected-repository-to-an-organization-secret',
		},
	'agents/add-selected-repo-to-org-variable' => {
		method      => 'PUT',
		path        => '/orgs/{org}/agents/variables/{name}/repositories/{repository_id}',
		parameters  => [
			{ name => 'org',           in => 'path', type => 'string',  required => true },
			{ name => 'name',          in => 'path', type => 'string',  required => true },
			{ name => 'repository_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'admin:org' ],
		private_scopes => [ 'repo' ],
		summary     => 'Add selected repository to an organization variable',
		docs        => 'https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#add-selected-repository-to-an-organization-variable',
		},
	'agents/create-or-update-org-secret' => {
		method      => 'PUT',
		path        => '/orgs/{org}/agents/secrets/{secret_name}',
		parameters  => [
			{ name => 'org',                     in => 'path', type => 'string', required => true  },
			{ name => 'secret_name',             in => 'path', type => 'string', required => true  },
			{ name => 'encrypted_value',         in => 'body', type => 'string', required => true  },
			{ name => 'key_id',                  in => 'body', type => 'string', required => true  },
			{ name => 'visibility',              in => 'body', type => 'string', required => true  },
			{ name => 'selected_repository_ids', in => 'body', type => 'array',  required => false },
			],
		success     => [ 201, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ], 204 => [] },
		returns     => 'empty_object',
		scopes      => [ 'admin:org' ],
		private_scopes => [ 'repo' ],
		summary     => 'Create or update an organization secret',
		docs        => 'https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#create-or-update-an-organization-secret',
		},
	'agents/create-or-update-repo-secret' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/agents/secrets/{secret_name}',
		parameters  => [
			{ name => 'owner',           in => 'path', type => 'string', required => true },
			{ name => 'repo',            in => 'path', type => 'string', required => true },
			{ name => 'secret_name',     in => 'path', type => 'string', required => true },
			{ name => 'encrypted_value', in => 'body', type => 'string', required => true },
			{ name => 'key_id',          in => 'body', type => 'string', required => true },
			],
		success     => [ 201, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ], 204 => [] },
		returns     => 'empty_object',
		scopes      => [ 'repo' ],
		summary     => 'Create or update a repository secret',
		docs        => 'https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#create-or-update-a-repository-secret',
		},
	'agents/create-org-variable' => {
		method      => 'POST',
		path        => '/orgs/{org}/agents/variables',
		parameters  => [
			{ name => 'org',                     in => 'path', type => 'string', required => true  },
			{ name => 'name',                    in => 'body', type => 'string', required => true  },
			{ name => 'value',                   in => 'body', type => 'string', required => true  },
			{ name => 'visibility',              in => 'body', type => 'string', required => true  },
			{ name => 'selected_repository_ids', in => 'body', type => 'array',  required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'empty_object',
		scopes      => [ 'admin:org' ],
		private_scopes => [ 'repo' ],
		summary     => 'Create an organization variable',
		docs        => 'https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#create-an-organization-variable',
		},
	'agents/create-repo-variable' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/agents/variables',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			{ name => 'name',  in => 'body', type => 'string', required => true },
			{ name => 'value', in => 'body', type => 'string', required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'empty_object',
		scopes      => [ 'repo' ],
		summary     => 'Create a repository variable',
		docs        => 'https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#create-a-repository-variable',
		},
	'agents/delete-org-secret' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/agents/secrets/{secret_name}',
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
		private_scopes => [ 'repo' ],
		summary     => 'Delete an organization secret',
		docs        => 'https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#delete-an-organization-secret',
		},
	'agents/delete-org-variable' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/agents/variables/{name}',
		parameters  => [
			{ name => 'org',  in => 'path', type => 'string', required => true },
			{ name => 'name', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'admin:org' ],
		private_scopes => [ 'repo' ],
		summary     => 'Delete an organization variable',
		docs        => 'https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#delete-an-organization-variable',
		},
	'agents/delete-repo-secret' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/agents/secrets/{secret_name}',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string', required => true },
			{ name => 'repo',        in => 'path', type => 'string', required => true },
			{ name => 'secret_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Delete a repository secret',
		docs        => 'https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#delete-a-repository-secret',
		},
	'agents/delete-repo-variable' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/agents/variables/{name}',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			{ name => 'name',  in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Delete a repository variable',
		docs        => 'https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#delete-a-repository-variable',
		},
	'agents/get-org-public-key' => {
		method      => 'GET',
		path        => '/orgs/{org}/agents/secrets/public-key',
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
		private_scopes => [ 'repo' ],
		summary     => 'Get an organization public key',
		docs        => 'https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#get-an-organization-public-key',
		},
	'agents/get-org-secret' => {
		method      => 'GET',
		path        => '/orgs/{org}/agents/secrets/{secret_name}',
		stub        => true,
		parameters  => [
			{ name => 'org',         in => 'path', type => 'string', required => true },
			{ name => 'secret_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Secret',
		scopes      => [ 'admin:org' ],
		private_scopes => [ 'repo' ],
		summary     => 'Get an organization secret',
		docs        => 'https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#get-an-organization-secret',
		},
	'agents/get-org-variable' => {
		method      => 'GET',
		path        => '/orgs/{org}/agents/variables/{name}',
		stub        => true,
		parameters  => [
			{ name => 'org',  in => 'path', type => 'string', required => true },
			{ name => 'name', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Variable',
		scopes      => [ 'admin:org' ],
		private_scopes => [ 'repo' ],
		summary     => 'Get an organization variable',
		docs        => 'https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#get-an-organization-variable',
		},
	'agents/get-repo-public-key' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/agents/secrets/public-key',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Secret::PublicKey',
		scopes      => [],
		private_scopes => [ 'repo' ],
		summary     => 'Get a repository public key',
		docs        => 'https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#get-a-repository-public-key',
		},
	'agents/get-repo-secret' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/agents/secrets/{secret_name}',
		stub        => true,
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string', required => true },
			{ name => 'repo',        in => 'path', type => 'string', required => true },
			{ name => 'secret_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Secret',
		scopes      => [ 'repo' ],
		summary     => 'Get a repository secret',
		docs        => 'https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#get-a-repository-secret',
		},
	'agents/get-repo-variable' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/agents/variables/{name}',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			{ name => 'name',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Variable',
		scopes      => [ 'repo' ],
		summary     => 'Get a repository variable',
		docs        => 'https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#get-a-repository-variable',
		},
	'agents/list-org-secrets' => {
		method      => 'GET',
		path        => '/orgs/{org}/agents/secrets',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'secrets',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Secret',
		scopes      => [ 'admin:org' ],
		private_scopes => [ 'repo' ],
		summary     => 'List organization secrets',
		docs        => 'https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#list-organization-secrets',
		},
	'agents/list-org-variables' => {
		method      => 'GET',
		path        => '/orgs/{org}/agents/variables',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'variables',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Variable',
		scopes      => [ 'admin:org' ],
		private_scopes => [ 'repo' ],
		summary     => 'List organization variables',
		docs        => 'https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#list-organization-variables',
		},
	'agents/list-repo-organization-secrets' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/agents/organization-secrets',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'secrets',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Secret',
		scopes      => [ 'repo' ],
		summary     => 'List repository organization secrets',
		docs        => 'https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#list-repository-organization-secrets',
		},
	'agents/list-repo-organization-variables' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/agents/organization-variables',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'variables',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Variable',
		scopes      => [ 'repo' ],
		summary     => 'List repository organization variables',
		docs        => 'https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#list-repository-organization-variables',
		},
	'agents/list-repo-secrets' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/agents/secrets',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'secrets',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Secret',
		scopes      => [ 'repo' ],
		summary     => 'List repository secrets',
		docs        => 'https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#list-repository-secrets',
		},
	'agents/list-repo-variables' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/agents/variables',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'variables',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Variable',
		scopes      => [ 'repo' ],
		summary     => 'List repository variables',
		docs        => 'https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#list-repository-variables',
		},
	'agents/list-selected-repos-for-org-secret' => {
		method      => 'GET',
		path        => '/orgs/{org}/agents/secrets/{secret_name}/repositories',
		stub        => true,
		parameters  => [
			{ name => 'org',         in => 'path',  type => 'string',  required => true  },
			{ name => 'secret_name', in => 'path',  type => 'string',  required => true  },
			{ name => 'page',        in => 'query', type => 'integer', required => false },
			{ name => 'per_page',    in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'repositories',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [ 'admin:org' ],
		private_scopes => [ 'repo' ],
		summary     => 'List selected repositories for an organization secret',
		docs        => 'https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#list-selected-repositories-for-an-organization-secret',
		},
	'agents/list-selected-repos-for-org-variable' => {
		method      => 'GET',
		path        => '/orgs/{org}/agents/variables/{name}/repositories',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'name',     in => 'path',  type => 'string',  required => true  },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'repositories',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [ 'admin:org' ],
		private_scopes => [ 'repo' ],
		summary     => 'List selected repositories for an organization variable',
		docs        => 'https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#list-selected-repositories-for-an-organization-variable',
		},
	'agents/remove-selected-repo-from-org-secret' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/agents/secrets/{secret_name}/repositories/{repository_id}',
		parameters  => [
			{ name => 'org',           in => 'path', type => 'string',  required => true },
			{ name => 'secret_name',   in => 'path', type => 'string',  required => true },
			{ name => 'repository_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'admin:org' ],
		private_scopes => [ 'repo' ],
		summary     => 'Remove selected repository from an organization secret',
		docs        => 'https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#remove-selected-repository-from-an-organization-secret',
		},
	'agents/remove-selected-repo-from-org-variable' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/agents/variables/{name}/repositories/{repository_id}',
		parameters  => [
			{ name => 'org',           in => 'path', type => 'string',  required => true },
			{ name => 'name',          in => 'path', type => 'string',  required => true },
			{ name => 'repository_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'admin:org' ],
		private_scopes => [ 'repo' ],
		summary     => 'Remove selected repository from an organization variable',
		docs        => 'https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#remove-selected-repository-from-an-organization-variable',
		},
	'agents/set-selected-repos-for-org-secret' => {
		method      => 'PUT',
		path        => '/orgs/{org}/agents/secrets/{secret_name}/repositories',
		parameters  => [
			{ name => 'org',                     in => 'path', type => 'string', required => true },
			{ name => 'secret_name',             in => 'path', type => 'string', required => true },
			{ name => 'selected_repository_ids', in => 'body', type => 'array',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'admin:org' ],
		private_scopes => [ 'repo' ],
		summary     => 'Set selected repositories for an organization secret',
		docs        => 'https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#set-selected-repositories-for-an-organization-secret',
		},
	'agents/set-selected-repos-for-org-variable' => {
		method      => 'PUT',
		path        => '/orgs/{org}/agents/variables/{name}/repositories',
		parameters  => [
			{ name => 'org',                     in => 'path', type => 'string', required => true },
			{ name => 'name',                    in => 'path', type => 'string', required => true },
			{ name => 'selected_repository_ids', in => 'body', type => 'array',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'admin:org' ],
		private_scopes => [ 'repo' ],
		summary     => 'Set selected repositories for an organization variable',
		docs        => 'https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#set-selected-repositories-for-an-organization-variable',
		},
	'agents/update-org-variable' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/agents/variables/{current_name}',
		parameters  => [
			{ name => 'org',                     in => 'path', type => 'string', required => true  },
			{ name => 'current_name',            in => 'path', type => 'string', required => true  },
			{ name => 'new_name',                in => 'body', type => 'string', required => false, field => 'name' },
			{ name => 'value',                   in => 'body', type => 'string', required => false },
			{ name => 'visibility',              in => 'body', type => 'string', required => false },
			{ name => 'selected_repository_ids', in => 'body', type => 'array',  required => false },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'admin:org' ],
		private_scopes => [ 'repo' ],
		summary     => 'Update an organization variable',
		docs        => 'https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#update-an-organization-variable',
		},
	'agents/update-repo-variable' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/agents/variables/{current_name}',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string', required => true  },
			{ name => 'repo',         in => 'path', type => 'string', required => true  },
			{ name => 'current_name', in => 'path', type => 'string', required => true  },
			{ name => 'new_name',     in => 'body', type => 'string', required => false, field => 'name' },
			{ name => 'value',        in => 'body', type => 'string', required => false },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Update a repository variable',
		docs        => 'https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#update-a-repository-variable',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Agents - the coding agent secret and variable operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Agents;

	my $endpoint = Ghojo::Plumbing::Agents->endpoints->{'agents/list-repo-secrets'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /repos/{owner}/{repo}/agents/secrets

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<agents/>: the secrets and variables that GitHub's coding agents can
use, kept for an organization or for a repository. It covers listing,
reading, creating, updating and deleting them, the public keys that
encrypt the secrets, and the repositories that may use an
organization's secrets and variables.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</repos/{owner}/{repo}/agents/secrets>.

=item * parameters

An array reference of the operation's parameters. Each is a hash
reference with the parameter's C<name>, where it goes (C<in>), its
C<type>, and whether it is C<required>. A parameter with a C<field>
goes to GitHub under that name instead: the caller gives C<new_name>,
and GitHub gets C<name>.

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
an operation whose response is an empty JSON object, C<{}>, or
C<undef> for an operation that sends no body. A success for
C<empty_object> or C<undef> holds nothing.

=item * scopes

An array reference of the classic token scopes that every call of the
operation needs. The token needs every listed scope, not just one of
them. It is empty when GitHub names none.

=item * private_scopes

An array reference of the classic token scopes a call needs as well
when the repository is private. Only an entry with such scopes has
this key.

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

=item * agents/add-selected-repo-to-org-secret

C<PUT /orgs/{org}/agents/secrets/{secret_name}/repositories/{repository_id}>.
Add selected repository to an organization secret whose visibility is
C<selected>. It requires C<org>, C<secret_name> and C<repository_id>.
This response returns no message body.

L<https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#add-selected-repository-to-an-organization-secret>

=item * agents/add-selected-repo-to-org-variable

C<PUT /orgs/{org}/agents/variables/{name}/repositories/{repository_id}>.
Add selected repository to an organization variable whose visibility
is C<selected>. It requires C<org>, C<name> and C<repository_id>. This
response returns no message body.

L<https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#add-selected-repository-to-an-organization-variable>

=item * agents/create-or-update-org-secret

C<PUT /orgs/{org}/agents/secrets/{secret_name}>. Create or update an
organization secret. It requires C<org>, C<secret_name>,
C<encrypted_value>, already encrypted with the organization's public
key, the C<key_id> of that key, and C<visibility> (C<all>, C<private>
or C<selected>), and optionally takes C<selected_repository_ids>.
GitHub answers a new secret with an empty JSON object and an updated
one with no message body, so a success holds nothing.

L<https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#create-or-update-an-organization-secret>

=item * agents/create-or-update-repo-secret

C<PUT /repos/{owner}/{repo}/agents/secrets/{secret_name}>. Create or
update a repository secret. It requires C<owner>, C<repo>,
C<secret_name>, C<encrypted_value>, already encrypted with the
repository's public key, and the C<key_id> of that key. GitHub answers
a new secret with an empty JSON object and an updated one with no
message body, so a success holds nothing.

L<https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#create-or-update-a-repository-secret>

=item * agents/create-org-variable

C<POST /orgs/{org}/agents/variables>. Create an organization variable.
It requires C<org>, C<name>, C<value> and C<visibility> (C<all>,
C<private> or C<selected>), and optionally takes
C<selected_repository_ids>. GitHub answers with an empty JSON object,
so a success holds nothing.

L<https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#create-an-organization-variable>

=item * agents/create-repo-variable

C<POST /repos/{owner}/{repo}/agents/variables>. Create a repository
variable. It requires C<owner>, C<repo>, C<name> and C<value>. GitHub
answers with an empty JSON object, so a success holds nothing.

L<https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#create-a-repository-variable>

=item * agents/delete-org-secret

C<DELETE /orgs/{org}/agents/secrets/{secret_name}>. Delete an
organization secret. It requires C<org> and C<secret_name>. This
response returns no message body.

L<https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#delete-an-organization-secret>

=item * agents/delete-org-variable

C<DELETE /orgs/{org}/agents/variables/{name}>. Delete an organization
variable. It requires C<org> and C<name>. This response returns no
message body.

L<https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#delete-an-organization-variable>

=item * agents/delete-repo-secret

C<DELETE /repos/{owner}/{repo}/agents/secrets/{secret_name}>. Delete a
repository secret. It requires C<owner>, C<repo> and C<secret_name>.
This response returns no message body.

L<https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#delete-a-repository-secret>

=item * agents/delete-repo-variable

C<DELETE /repos/{owner}/{repo}/agents/variables/{name}>. Delete a
repository variable. It requires C<owner>, C<repo> and C<name>. This
response returns no message body.

L<https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#delete-a-repository-variable>

=item * agents/get-org-public-key

C<GET /orgs/{org}/agents/secrets/public-key>. Get an organization
public key, the key that encrypts the organization's agent secrets. It
returns a L<Ghojo::Type::Secret::PublicKey>. Not implemented yet.

L<https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#get-an-organization-public-key>

=item * agents/get-org-secret

C<GET /orgs/{org}/agents/secrets/{secret_name}>. Get an organization
secret, without its encrypted value. It returns a
L<Ghojo::Type::Secret>. Not implemented yet.

L<https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#get-an-organization-secret>

=item * agents/get-org-variable

C<GET /orgs/{org}/agents/variables/{name}>. Get an organization
variable. It returns a L<Ghojo::Type::Variable>. Not implemented yet.

L<https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#get-an-organization-variable>

=item * agents/get-repo-public-key

C<GET /repos/{owner}/{repo}/agents/secrets/public-key>. Get a
repository public key, the key that encrypts the repository's agent
secrets. It returns a L<Ghojo::Type::Secret::PublicKey>. Not
implemented yet.

L<https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#get-a-repository-public-key>

=item * agents/get-repo-secret

C<GET /repos/{owner}/{repo}/agents/secrets/{secret_name}>. Get a
repository secret, without its encrypted value. It returns a
L<Ghojo::Type::Secret>. Not implemented yet.

L<https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#get-a-repository-secret>

=item * agents/get-repo-variable

C<GET /repos/{owner}/{repo}/agents/variables/{name}>. Get a repository
variable. It returns a L<Ghojo::Type::Variable>. Not implemented yet.

L<https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#get-a-repository-variable>

=item * agents/list-org-secrets

C<GET /orgs/{org}/agents/secrets>. List organization secrets, without
their encrypted values. It returns a paged list of
L<Ghojo::Type::Secret>. Not implemented yet.

L<https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#list-organization-secrets>

=item * agents/list-org-variables

C<GET /orgs/{org}/agents/variables>. List organization variables, with
their values. It returns a paged list of L<Ghojo::Type::Variable>. Not
implemented yet.

L<https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#list-organization-variables>

=item * agents/list-repo-organization-secrets

C<GET /repos/{owner}/{repo}/agents/organization-secrets>. List
repository organization secrets, the organization secrets that the
repository can use, without their encrypted values. It returns a paged
list of L<Ghojo::Type::Secret>. Not implemented yet.

L<https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#list-repository-organization-secrets>

=item * agents/list-repo-organization-variables

C<GET /repos/{owner}/{repo}/agents/organization-variables>. List
repository organization variables, the organization variables that the
repository can use. It returns a paged list of
L<Ghojo::Type::Variable>. Not implemented yet.

L<https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#list-repository-organization-variables>

=item * agents/list-repo-secrets

C<GET /repos/{owner}/{repo}/agents/secrets>. List repository secrets,
without their encrypted values. It returns a paged list of
L<Ghojo::Type::Secret>. Not implemented yet.

L<https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#list-repository-secrets>

=item * agents/list-repo-variables

C<GET /repos/{owner}/{repo}/agents/variables>. List repository
variables, with their values. It returns a paged list of
L<Ghojo::Type::Variable>. Not implemented yet.

L<https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#list-repository-variables>

=item * agents/list-selected-repos-for-org-secret

C<GET /orgs/{org}/agents/secrets/{secret_name}/repositories>. List
selected repositories for an organization secret whose visibility is
C<selected>. It returns a paged list of L<Ghojo::Type::Repository>.
Not implemented yet.

L<https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#list-selected-repositories-for-an-organization-secret>

=item * agents/list-selected-repos-for-org-variable

C<GET /orgs/{org}/agents/variables/{name}/repositories>. List selected
repositories for an organization variable whose visibility is
C<selected>. It returns a paged list of L<Ghojo::Type::Repository>.
Not implemented yet.

L<https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#list-selected-repositories-for-an-organization-variable>

=item * agents/remove-selected-repo-from-org-secret

C<DELETE /orgs/{org}/agents/secrets/{secret_name}/repositories/{repository_id}>.
Remove selected repository from an organization secret whose
visibility is C<selected>. It requires C<org>, C<secret_name> and
C<repository_id>. This response returns no message body.

L<https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#remove-selected-repository-from-an-organization-secret>

=item * agents/remove-selected-repo-from-org-variable

C<DELETE /orgs/{org}/agents/variables/{name}/repositories/{repository_id}>.
Remove selected repository from an organization variable whose
visibility is C<selected>. It requires C<org>, C<name> and
C<repository_id>. This response returns no message body.

L<https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#remove-selected-repository-from-an-organization-variable>

=item * agents/set-selected-repos-for-org-secret

C<PUT /orgs/{org}/agents/secrets/{secret_name}/repositories>. Set
selected repositories for an organization secret. It requires C<org>,
C<secret_name> and C<selected_repository_ids>, which replaces the whole
list. This response returns no message body.

L<https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#set-selected-repositories-for-an-organization-secret>

=item * agents/set-selected-repos-for-org-variable

C<PUT /orgs/{org}/agents/variables/{name}/repositories>. Set selected
repositories for an organization variable. It requires C<org>, C<name>
and C<selected_repository_ids>, which replaces the whole list. This
response returns no message body.

L<https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#set-selected-repositories-for-an-organization-variable>

=item * agents/update-org-variable

C<PATCH /orgs/{org}/agents/variables/{current_name}>. Update an
organization variable. It requires C<org> and C<current_name>, the
variable's name now. It optionally takes C<new_name>, sent as GitHub's
C<name>, C<value>, C<visibility> (C<all>, C<private> or C<selected>)
and C<selected_repository_ids>, which GitHub takes only with a
C<visibility> of C<selected>. A call with none of these sends an empty
body. This response returns no message body.

L<https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#update-an-organization-variable>

=item * agents/update-repo-variable

C<PATCH /repos/{owner}/{repo}/agents/variables/{current_name}>.
Update a repository variable. It requires C<owner>, C<repo> and
C<current_name>, the variable's name now. It optionally takes
C<new_name>, sent as GitHub's C<name>, and C<value>. A call with
neither sends an empty body. This response returns no message body.

L<https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#update-a-repository-variable>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<agents> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
