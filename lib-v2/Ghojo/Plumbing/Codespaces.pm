package Ghojo::Plumbing::Codespaces;
use v5.40;

my %Endpoints = (
	'codespaces/add-repository-for-secret-for-authenticated-user' => {
		method      => 'PUT',
		path        => '/user/codespaces/secrets/{secret_name}/repositories/{repository_id}',
		parameters  => [
			{ name => 'secret_name',   in => 'path', type => 'string',  required => true },
			{ name => 'repository_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'codespace' ],
		summary     => 'Add a selected repository to a user secret',
		docs        => 'https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#add-a-selected-repository-to-a-user-secret',
		},
	'codespaces/add-selected-repo-to-org-secret' => {
		method      => 'PUT',
		path        => '/orgs/{org}/codespaces/secrets/{secret_name}/repositories/{repository_id}',
		parameters  => [
			{ name => 'org',           in => 'path', type => 'string',  required => true },
			{ name => 'secret_name',   in => 'path', type => 'string',  required => true },
			{ name => 'repository_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Add selected repository to an organization secret',
		docs        => 'https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#add-selected-repository-to-an-organization-secret',
		},
	'codespaces/check-permissions-for-devcontainer' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/codespaces/permissions_check',
		stub    => true,
		summary => 'Check if permissions defined by a devcontainer have been accepted by the authenticated user',
		docs    => 'https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#check-if-permissions-defined-by-a-devcontainer-have-been-accepted-by-the-authenticated-user',
		},
	'codespaces/codespace-machines-for-authenticated-user' => {
		method  => 'GET',
		path    => '/user/codespaces/{codespace_name}/machines',
		stub    => true,
		summary => 'List machine types for a codespace',
		docs    => 'https://docs.github.com/rest/codespaces/machines?apiVersion=2026-03-10#list-machine-types-for-a-codespace',
		},
	'codespaces/create-for-authenticated-user' => {
		method  => 'POST',
		path    => '/user/codespaces',
		stub    => true,
		summary => 'Create a codespace for the authenticated user',
		docs    => 'https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#create-a-codespace-for-the-authenticated-user',
		},
	'codespaces/create-or-update-org-secret' => {
		method      => 'PUT',
		path        => '/orgs/{org}/codespaces/secrets/{secret_name}',
		parameters  => [
			{ name => 'org',                     in => 'path', type => 'string', required => true  },
			{ name => 'secret_name',             in => 'path', type => 'string', required => true  },
			{ name => 'encrypted_value',         in => 'body', type => 'string', required => false },
			{ name => 'key_id',                  in => 'body', type => 'string', required => false },
			{ name => 'visibility',              in => 'body', type => 'string', required => true  },
			{ name => 'selected_repository_ids', in => 'body', type => 'array',  required => false },
			],
		success     => [ 201, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Create or update an organization secret',
		docs        => 'https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#create-or-update-an-organization-secret',
		},
	'codespaces/create-or-update-repo-secret' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/codespaces/secrets/{secret_name}',
		parameters  => [
			{ name => 'owner',           in => 'path', type => 'string', required => true  },
			{ name => 'repo',            in => 'path', type => 'string', required => true  },
			{ name => 'secret_name',     in => 'path', type => 'string', required => true  },
			{ name => 'encrypted_value', in => 'body', type => 'string', required => false },
			{ name => 'key_id',          in => 'body', type => 'string', required => false },
			],
		success     => [ 201, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Create or update a repository secret',
		docs        => 'https://docs.github.com/rest/codespaces/repository-secrets?apiVersion=2026-03-10#create-or-update-a-repository-secret',
		},
	'codespaces/create-or-update-secret-for-authenticated-user' => {
		method      => 'PUT',
		path        => '/user/codespaces/secrets/{secret_name}',
		parameters  => [
			{ name => 'secret_name',             in => 'path', type => 'string', required => true  },
			{ name => 'encrypted_value',         in => 'body', type => 'string', required => false },
			{ name => 'key_id',                  in => 'body', type => 'string', required => true  },
			{ name => 'selected_repository_ids', in => 'body', type => 'array',  required => false },
			],
		success     => [ 201, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => undef,
		scopes      => [ 'codespace' ],
		summary     => 'Create or update a secret for the authenticated user',
		docs        => 'https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#create-or-update-a-secret-for-the-authenticated-user',
		},
	'codespaces/create-with-pr-for-authenticated-user' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/pulls/{pull_number}/codespaces',
		stub    => true,
		summary => 'Create a codespace from a pull request',
		docs    => 'https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#create-a-codespace-from-a-pull-request',
		},
	'codespaces/create-with-repo-for-authenticated-user' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/codespaces',
		stub    => true,
		summary => 'Create a codespace in a repository',
		docs    => 'https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#create-a-codespace-in-a-repository',
		},
	'codespaces/delete-codespaces-access-users' => {
		method  => 'DELETE',
		path    => '/orgs/{org}/codespaces/access/selected_users',
		stub    => true,
		summary => 'Remove users from Codespaces access for an organization',
		docs    => 'https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#remove-users-from-codespaces-access-for-an-organization',
		},
	'codespaces/delete-for-authenticated-user' => {
		method  => 'DELETE',
		path    => '/user/codespaces/{codespace_name}',
		stub    => true,
		summary => 'Delete a codespace for the authenticated user',
		docs    => 'https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#delete-a-codespace-for-the-authenticated-user',
		},
	'codespaces/delete-from-organization' => {
		method  => 'DELETE',
		path    => '/orgs/{org}/members/{username}/codespaces/{codespace_name}',
		stub    => true,
		summary => 'Delete a codespace from the organization',
		docs    => 'https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#delete-a-codespace-from-the-organization',
		},
	'codespaces/delete-org-secret' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/codespaces/secrets/{secret_name}',
		parameters  => [
			{ name => 'org',         in => 'path', type => 'string', required => true },
			{ name => 'secret_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Delete an organization secret',
		docs        => 'https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#delete-an-organization-secret',
		},
	'codespaces/delete-repo-secret' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/codespaces/secrets/{secret_name}',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string', required => true },
			{ name => 'repo',        in => 'path', type => 'string', required => true },
			{ name => 'secret_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Delete a repository secret',
		docs        => 'https://docs.github.com/rest/codespaces/repository-secrets?apiVersion=2026-03-10#delete-a-repository-secret',
		},
	'codespaces/delete-secret-for-authenticated-user' => {
		method      => 'DELETE',
		path        => '/user/codespaces/secrets/{secret_name}',
		parameters  => [
			{ name => 'secret_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'codespace' ],
		summary     => 'Delete a secret for the authenticated user',
		docs        => 'https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#delete-a-secret-for-the-authenticated-user',
		},
	'codespaces/export-for-authenticated-user' => {
		method  => 'POST',
		path    => '/user/codespaces/{codespace_name}/exports',
		stub    => true,
		summary => 'Export a codespace for the authenticated user',
		docs    => 'https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#export-a-codespace-for-the-authenticated-user',
		},
	'codespaces/get-codespaces-for-user-in-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/members/{username}/codespaces',
		stub    => true,
		summary => 'List codespaces for a user in organization',
		docs    => 'https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#list-codespaces-for-a-user-in-organization',
		},
	'codespaces/get-export-details-for-authenticated-user' => {
		method  => 'GET',
		path    => '/user/codespaces/{codespace_name}/exports/{export_id}',
		stub    => true,
		summary => 'Get details about a codespace export',
		docs    => 'https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#get-details-about-a-codespace-export',
		},
	'codespaces/get-for-authenticated-user' => {
		method  => 'GET',
		path    => '/user/codespaces/{codespace_name}',
		stub    => true,
		summary => 'Get a codespace for the authenticated user',
		docs    => 'https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#get-a-codespace-for-the-authenticated-user',
		},
	'codespaces/get-org-public-key' => {
		method      => 'GET',
		path        => '/orgs/{org}/codespaces/secrets/public-key',
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Secret::PublicKey',
		scopes      => [ 'admin:org' ],
		summary     => 'Get an organization public key',
		docs        => 'https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#get-an-organization-public-key',
		},
	'codespaces/get-org-secret' => {
		method      => 'GET',
		path        => '/orgs/{org}/codespaces/secrets/{secret_name}',
		parameters  => [
			{ name => 'org',         in => 'path', type => 'string', required => true },
			{ name => 'secret_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Secret',
		scopes      => [ 'admin:org' ],
		summary     => 'Get an organization secret',
		docs        => 'https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#get-an-organization-secret',
		},
	'codespaces/get-public-key-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/codespaces/secrets/public-key',
		parameters  => [],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Secret::PublicKey',
		scopes      => [ 'codespace' ],
		summary     => 'Get public key for the authenticated user',
		docs        => 'https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#get-public-key-for-the-authenticated-user',
		},
	'codespaces/get-repo-public-key' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/codespaces/secrets/public-key',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Secret::PublicKey',
		scopes      => [ 'repo' ],
		summary     => 'Get a repository public key',
		docs        => 'https://docs.github.com/rest/codespaces/repository-secrets?apiVersion=2026-03-10#get-a-repository-public-key',
		},
	'codespaces/get-repo-secret' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/codespaces/secrets/{secret_name}',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string', required => true },
			{ name => 'repo',        in => 'path', type => 'string', required => true },
			{ name => 'secret_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Secret',
		scopes      => [ 'repo' ],
		summary     => 'Get a repository secret',
		docs        => 'https://docs.github.com/rest/codespaces/repository-secrets?apiVersion=2026-03-10#get-a-repository-secret',
		},
	'codespaces/get-secret-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/codespaces/secrets/{secret_name}',
		parameters  => [
			{ name => 'secret_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Secret',
		scopes      => [ 'codespace' ],
		summary     => 'Get a secret for the authenticated user',
		docs        => 'https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#get-a-secret-for-the-authenticated-user',
		},
	'codespaces/list-devcontainers-in-repository-for-authenticated-user' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/codespaces/devcontainers',
		stub    => true,
		summary => 'List devcontainer configurations in a repository for the authenticated user',
		docs    => 'https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#list-devcontainer-configurations-in-a-repository-for-the-authenticated-user',
		},
	'codespaces/list-for-authenticated-user' => {
		method  => 'GET',
		path    => '/user/codespaces',
		stub    => true,
		summary => 'List codespaces for the authenticated user',
		docs    => 'https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#list-codespaces-for-the-authenticated-user',
		},
	'codespaces/list-in-organization' => {
		method  => 'GET',
		path    => '/orgs/{org}/codespaces',
		stub    => true,
		summary => 'List codespaces for the organization',
		docs    => 'https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#list-codespaces-for-the-organization',
		},
	'codespaces/list-in-repository-for-authenticated-user' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/codespaces',
		stub    => true,
		summary => 'List codespaces in a repository for the authenticated user',
		docs    => 'https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#list-codespaces-in-a-repository-for-the-authenticated-user',
		},
	'codespaces/list-org-secrets' => {
		method      => 'GET',
		path        => '/orgs/{org}/codespaces/secrets',
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'secrets',
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Secret',
		scopes      => [ 'admin:org' ],
		summary     => 'List organization secrets',
		docs        => 'https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#list-organization-secrets',
		},
	'codespaces/list-repo-secrets' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/codespaces/secrets',
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'secrets',
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Secret',
		scopes      => [ 'repo' ],
		summary     => 'List repository secrets',
		docs        => 'https://docs.github.com/rest/codespaces/repository-secrets?apiVersion=2026-03-10#list-repository-secrets',
		},
	'codespaces/list-repositories-for-secret-for-authenticated-user' => {
		method  => 'GET',
		path    => '/user/codespaces/secrets/{secret_name}/repositories',
		stub    => true,
		summary => 'List selected repositories for a user secret',
		docs    => 'https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#list-selected-repositories-for-a-user-secret',
		},
	'codespaces/list-secrets-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/codespaces/secrets',
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'secrets',
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Secret',
		scopes      => [ 'codespace' ],
		summary     => 'List secrets for the authenticated user',
		docs        => 'https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#list-secrets-for-the-authenticated-user',
		},
	'codespaces/list-selected-repos-for-org-secret' => {
		method  => 'GET',
		path    => '/orgs/{org}/codespaces/secrets/{secret_name}/repositories',
		stub    => true,
		summary => 'List selected repositories for an organization secret',
		docs    => 'https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#list-selected-repositories-for-an-organization-secret',
		},
	'codespaces/pre-flight-with-repo-for-authenticated-user' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/codespaces/new',
		stub    => true,
		summary => 'Get default attributes for a codespace',
		docs    => 'https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#get-default-attributes-for-a-codespace',
		},
	'codespaces/publish-for-authenticated-user' => {
		method  => 'POST',
		path    => '/user/codespaces/{codespace_name}/publish',
		stub    => true,
		summary => 'Create a repository from an unpublished codespace',
		docs    => 'https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#create-a-repository-from-an-unpublished-codespace',
		},
	'codespaces/remove-repository-for-secret-for-authenticated-user' => {
		method      => 'DELETE',
		path        => '/user/codespaces/secrets/{secret_name}/repositories/{repository_id}',
		parameters  => [
			{ name => 'secret_name',   in => 'path', type => 'string',  required => true },
			{ name => 'repository_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'codespace' ],
		summary     => 'Remove a selected repository from a user secret',
		docs        => 'https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#remove-a-selected-repository-from-a-user-secret',
		},
	'codespaces/remove-selected-repo-from-org-secret' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/codespaces/secrets/{secret_name}/repositories/{repository_id}',
		parameters  => [
			{ name => 'org',           in => 'path', type => 'string',  required => true },
			{ name => 'secret_name',   in => 'path', type => 'string',  required => true },
			{ name => 'repository_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Remove selected repository from an organization secret',
		docs        => 'https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#remove-selected-repository-from-an-organization-secret',
		},
	'codespaces/repo-machines-for-authenticated-user' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/codespaces/machines',
		stub    => true,
		summary => 'List available machine types for a repository',
		docs    => 'https://docs.github.com/rest/codespaces/machines?apiVersion=2026-03-10#list-available-machine-types-for-a-repository',
		},
	'codespaces/set-codespaces-access' => {
		method  => 'PUT',
		path    => '/orgs/{org}/codespaces/access',
		stub    => true,
		summary => 'Manage access control for organization codespaces',
		docs    => 'https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#manage-access-control-for-organization-codespaces',
		},
	'codespaces/set-codespaces-access-users' => {
		method  => 'POST',
		path    => '/orgs/{org}/codespaces/access/selected_users',
		stub    => true,
		summary => 'Add users to Codespaces access for an organization',
		docs    => 'https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#add-users-to-codespaces-access-for-an-organization',
		},
	'codespaces/set-repositories-for-secret-for-authenticated-user' => {
		method      => 'PUT',
		path        => '/user/codespaces/secrets/{secret_name}/repositories',
		parameters  => [
			{ name => 'secret_name',             in => 'path', type => 'string', required => true },
			{ name => 'selected_repository_ids', in => 'body', type => 'array',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'codespace' ],
		summary     => 'Set selected repositories for a user secret',
		docs        => 'https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#set-selected-repositories-for-a-user-secret',
		},
	'codespaces/set-selected-repos-for-org-secret' => {
		method      => 'PUT',
		path        => '/orgs/{org}/codespaces/secrets/{secret_name}/repositories',
		parameters  => [
			{ name => 'org',                     in => 'path', type => 'string', required => true },
			{ name => 'secret_name',             in => 'path', type => 'string', required => true },
			{ name => 'selected_repository_ids', in => 'body', type => 'array',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Set selected repositories for an organization secret',
		docs        => 'https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#set-selected-repositories-for-an-organization-secret',
		},
	'codespaces/start-for-authenticated-user' => {
		method  => 'POST',
		path    => '/user/codespaces/{codespace_name}/start',
		stub    => true,
		summary => 'Start a codespace for the authenticated user',
		docs    => 'https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#start-a-codespace-for-the-authenticated-user',
		},
	'codespaces/stop-for-authenticated-user' => {
		method  => 'POST',
		path    => '/user/codespaces/{codespace_name}/stop',
		stub    => true,
		summary => 'Stop a codespace for the authenticated user',
		docs    => 'https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#stop-a-codespace-for-the-authenticated-user',
		},
	'codespaces/stop-in-organization' => {
		method  => 'POST',
		path    => '/orgs/{org}/members/{username}/codespaces/{codespace_name}/stop',
		stub    => true,
		summary => 'Stop a codespace for an organization user',
		docs    => 'https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#stop-a-codespace-for-an-organization-user',
		},
	'codespaces/update-for-authenticated-user' => {
		method  => 'PATCH',
		path    => '/user/codespaces/{codespace_name}',
		stub    => true,
		summary => 'Update a codespace for the authenticated user',
		docs    => 'https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#update-a-codespace-for-the-authenticated-user',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Codespaces - the Codespaces operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Codespaces;

	my $endpoint = Ghojo::Plumbing::Codespaces->endpoints->{'codespaces/get-secret-for-authenticated-user'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /user/codespaces/secrets/{secret_name}

=head1 DESCRIPTION

This is the table of operations in GitHub's C<codespaces> category.
The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</user/codespaces/secrets>.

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

For a paged list that GitHub wraps in an object, the key that holds the
list. Otherwise C<undef>.

=item * media_types

An array reference of the media types the response can have.

=item * returns

The L<Ghojo::Type> class of a successful response, or C<undef> if a
successful response has nothing in it.

=item * scopes

An array reference of the classic token scopes the operation needs.

=item * stub

True if Ghojo doesn't implement the operation yet. A stub has only
C<method>, C<path>, C<summary>, and C<docs>, and calling it returns a
failure without sending anything.

=item * summary

GitHub's one-line summary of the operation.

=item * docs

The URL of GitHub's documentation for the operation.

=back

To create or update a secret, encrypt its value with the public key
from the matching C<get-*-public-key> operation, then pass the
encrypted value, Base64 encoded, as C<encrypted_value> and the key's
C<key_id> as C<key_id>. Ghojo does not encrypt the value for you.

The user secret operations accept a token with either the C<codespace>
or the C<codespace:secrets> scope; the table lists C<codespace>.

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

=item * codespaces/add-repository-for-secret-for-authenticated-user

C<PUT /user/codespaces/secrets/{secret_name}/repositories/{repository_id}>.
Add a selected repository to a user secret. It returns nothing.

L<https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#add-a-selected-repository-to-a-user-secret>

=item * codespaces/add-selected-repo-to-org-secret

C<PUT /orgs/{org}/codespaces/secrets/{secret_name}/repositories/{repository_id}>.
Add selected repository to an organization secret. It returns nothing.

L<https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#add-selected-repository-to-an-organization-secret>

=item * codespaces/check-permissions-for-devcontainer

C<GET /repos/{owner}/{repo}/codespaces/permissions_check>. Check if permissions defined by a devcontainer have been accepted by the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#check-if-permissions-defined-by-a-devcontainer-have-been-accepted-by-the-authenticated-user>

=item * codespaces/codespace-machines-for-authenticated-user

C<GET /user/codespaces/{codespace_name}/machines>. List machine types for a codespace. Not implemented yet.

L<https://docs.github.com/rest/codespaces/machines?apiVersion=2026-03-10#list-machine-types-for-a-codespace>

=item * codespaces/create-for-authenticated-user

C<POST /user/codespaces>. Create a codespace for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#create-a-codespace-for-the-authenticated-user>

=item * codespaces/create-or-update-org-secret

C<PUT /orgs/{org}/codespaces/secrets/{secret_name}>. Create or update an
organization secret. It returns nothing.

L<https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#create-or-update-an-organization-secret>

=item * codespaces/create-or-update-repo-secret

C<PUT /repos/{owner}/{repo}/codespaces/secrets/{secret_name}>. Create or
update a repository secret. It returns nothing.

L<https://docs.github.com/rest/codespaces/repository-secrets?apiVersion=2026-03-10#create-or-update-a-repository-secret>

=item * codespaces/create-or-update-secret-for-authenticated-user

C<PUT /user/codespaces/secrets/{secret_name}>. Create or update a secret
for the authenticated user. It returns nothing.

L<https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#create-or-update-a-secret-for-the-authenticated-user>

=item * codespaces/create-with-pr-for-authenticated-user

C<POST /repos/{owner}/{repo}/pulls/{pull_number}/codespaces>. Create a codespace from a pull request. Not implemented yet.

L<https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#create-a-codespace-from-a-pull-request>

=item * codespaces/create-with-repo-for-authenticated-user

C<POST /repos/{owner}/{repo}/codespaces>. Create a codespace in a repository. Not implemented yet.

L<https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#create-a-codespace-in-a-repository>

=item * codespaces/delete-codespaces-access-users

C<DELETE /orgs/{org}/codespaces/access/selected_users>. Remove users from Codespaces access for an organization. Not implemented yet.

L<https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#remove-users-from-codespaces-access-for-an-organization>

=item * codespaces/delete-for-authenticated-user

C<DELETE /user/codespaces/{codespace_name}>. Delete a codespace for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#delete-a-codespace-for-the-authenticated-user>

=item * codespaces/delete-from-organization

C<DELETE /orgs/{org}/members/{username}/codespaces/{codespace_name}>. Delete a codespace from the organization. Not implemented yet.

L<https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#delete-a-codespace-from-the-organization>

=item * codespaces/delete-org-secret

C<DELETE /orgs/{org}/codespaces/secrets/{secret_name}>. Delete an
organization secret. It returns nothing.

L<https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#delete-an-organization-secret>

=item * codespaces/delete-repo-secret

C<DELETE /repos/{owner}/{repo}/codespaces/secrets/{secret_name}>. Delete a
repository secret. It returns nothing.

L<https://docs.github.com/rest/codespaces/repository-secrets?apiVersion=2026-03-10#delete-a-repository-secret>

=item * codespaces/delete-secret-for-authenticated-user

C<DELETE /user/codespaces/secrets/{secret_name}>. Delete a secret for the
authenticated user. It returns nothing.

L<https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#delete-a-secret-for-the-authenticated-user>

=item * codespaces/export-for-authenticated-user

C<POST /user/codespaces/{codespace_name}/exports>. Export a codespace for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#export-a-codespace-for-the-authenticated-user>

=item * codespaces/get-codespaces-for-user-in-org

C<GET /orgs/{org}/members/{username}/codespaces>. List codespaces for a user in organization. Not implemented yet.

L<https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#list-codespaces-for-a-user-in-organization>

=item * codespaces/get-export-details-for-authenticated-user

C<GET /user/codespaces/{codespace_name}/exports/{export_id}>. Get details about a codespace export. Not implemented yet.

L<https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#get-details-about-a-codespace-export>

=item * codespaces/get-for-authenticated-user

C<GET /user/codespaces/{codespace_name}>. Get a codespace for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#get-a-codespace-for-the-authenticated-user>

=item * codespaces/get-org-public-key

C<GET /orgs/{org}/codespaces/secrets/public-key>. Get an organization
public key. It returns a L<Ghojo::Type::Secret::PublicKey>.

L<https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#get-an-organization-public-key>

=item * codespaces/get-org-secret

C<GET /orgs/{org}/codespaces/secrets/{secret_name}>. Get an organization
secret. It returns a L<Ghojo::Type::Secret>.

L<https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#get-an-organization-secret>

=item * codespaces/get-public-key-for-authenticated-user

C<GET /user/codespaces/secrets/public-key>. Get public key for the
authenticated user. It returns a L<Ghojo::Type::Secret::PublicKey>.

L<https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#get-public-key-for-the-authenticated-user>

=item * codespaces/get-repo-public-key

C<GET /repos/{owner}/{repo}/codespaces/secrets/public-key>. Get a
repository public key. It returns a L<Ghojo::Type::Secret::PublicKey>.

L<https://docs.github.com/rest/codespaces/repository-secrets?apiVersion=2026-03-10#get-a-repository-public-key>

=item * codespaces/get-repo-secret

C<GET /repos/{owner}/{repo}/codespaces/secrets/{secret_name}>. Get a
repository secret. It returns a L<Ghojo::Type::Secret>.

L<https://docs.github.com/rest/codespaces/repository-secrets?apiVersion=2026-03-10#get-a-repository-secret>

=item * codespaces/get-secret-for-authenticated-user

C<GET /user/codespaces/secrets/{secret_name}>. Get a secret for the
authenticated user. It returns a L<Ghojo::Type::Secret>.

L<https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#get-a-secret-for-the-authenticated-user>

=item * codespaces/list-devcontainers-in-repository-for-authenticated-user

C<GET /repos/{owner}/{repo}/codespaces/devcontainers>. List devcontainer configurations in a repository for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#list-devcontainer-configurations-in-a-repository-for-the-authenticated-user>

=item * codespaces/list-for-authenticated-user

C<GET /user/codespaces>. List codespaces for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#list-codespaces-for-the-authenticated-user>

=item * codespaces/list-in-organization

C<GET /orgs/{org}/codespaces>. List codespaces for the organization. Not implemented yet.

L<https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#list-codespaces-for-the-organization>

=item * codespaces/list-in-repository-for-authenticated-user

C<GET /repos/{owner}/{repo}/codespaces>. List codespaces in a repository for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#list-codespaces-in-a-repository-for-the-authenticated-user>

=item * codespaces/list-org-secrets

C<GET /orgs/{org}/codespaces/secrets>. List organization secrets. It
returns a paged list of L<Ghojo::Type::Secret>.

L<https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#list-organization-secrets>

=item * codespaces/list-repo-secrets

C<GET /repos/{owner}/{repo}/codespaces/secrets>. List repository secrets.
It returns a paged list of L<Ghojo::Type::Secret>.

L<https://docs.github.com/rest/codespaces/repository-secrets?apiVersion=2026-03-10#list-repository-secrets>

=item * codespaces/list-repositories-for-secret-for-authenticated-user

C<GET /user/codespaces/secrets/{secret_name}/repositories>. List selected repositories for a user secret. Not implemented yet.

L<https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#list-selected-repositories-for-a-user-secret>

=item * codespaces/list-secrets-for-authenticated-user

C<GET /user/codespaces/secrets>. List secrets for the authenticated user.
It returns a paged list of L<Ghojo::Type::Secret>.

L<https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#list-secrets-for-the-authenticated-user>

=item * codespaces/list-selected-repos-for-org-secret

C<GET /orgs/{org}/codespaces/secrets/{secret_name}/repositories>. List selected repositories for an organization secret. Not implemented yet.

L<https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#list-selected-repositories-for-an-organization-secret>

=item * codespaces/pre-flight-with-repo-for-authenticated-user

C<GET /repos/{owner}/{repo}/codespaces/new>. Get default attributes for a codespace. Not implemented yet.

L<https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#get-default-attributes-for-a-codespace>

=item * codespaces/publish-for-authenticated-user

C<POST /user/codespaces/{codespace_name}/publish>. Create a repository from an unpublished codespace. Not implemented yet.

L<https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#create-a-repository-from-an-unpublished-codespace>

=item * codespaces/remove-repository-for-secret-for-authenticated-user

C<DELETE /user/codespaces/secrets/{secret_name}/repositories/{repository_id}>.
Remove a selected repository from a user secret. It returns nothing.

L<https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#remove-a-selected-repository-from-a-user-secret>

=item * codespaces/remove-selected-repo-from-org-secret

C<DELETE /orgs/{org}/codespaces/secrets/{secret_name}/repositories/{repository_id}>.
Remove selected repository from an organization secret. It returns
nothing.

L<https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#remove-selected-repository-from-an-organization-secret>

=item * codespaces/repo-machines-for-authenticated-user

C<GET /repos/{owner}/{repo}/codespaces/machines>. List available machine types for a repository. Not implemented yet.

L<https://docs.github.com/rest/codespaces/machines?apiVersion=2026-03-10#list-available-machine-types-for-a-repository>

=item * codespaces/set-codespaces-access

C<PUT /orgs/{org}/codespaces/access>. Manage access control for organization codespaces. Not implemented yet.

L<https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#manage-access-control-for-organization-codespaces>

=item * codespaces/set-codespaces-access-users

C<POST /orgs/{org}/codespaces/access/selected_users>. Add users to Codespaces access for an organization. Not implemented yet.

L<https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#add-users-to-codespaces-access-for-an-organization>

=item * codespaces/set-repositories-for-secret-for-authenticated-user

C<PUT /user/codespaces/secrets/{secret_name}/repositories>. Set selected
repositories for a user secret. It returns nothing.

L<https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#set-selected-repositories-for-a-user-secret>

=item * codespaces/set-selected-repos-for-org-secret

C<PUT /orgs/{org}/codespaces/secrets/{secret_name}/repositories>. Set
selected repositories for an organization secret. It returns nothing.

L<https://docs.github.com/rest/codespaces/organization-secrets?apiVersion=2026-03-10#set-selected-repositories-for-an-organization-secret>

=item * codespaces/start-for-authenticated-user

C<POST /user/codespaces/{codespace_name}/start>. Start a codespace for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#start-a-codespace-for-the-authenticated-user>

=item * codespaces/stop-for-authenticated-user

C<POST /user/codespaces/{codespace_name}/stop>. Stop a codespace for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#stop-a-codespace-for-the-authenticated-user>

=item * codespaces/stop-in-organization

C<POST /orgs/{org}/members/{username}/codespaces/{codespace_name}/stop>. Stop a codespace for an organization user. Not implemented yet.

L<https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#stop-a-codespace-for-an-organization-user>

=item * codespaces/update-for-authenticated-user

C<PATCH /user/codespaces/{codespace_name}>. Update a codespace for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#update-a-codespace-for-the-authenticated-user>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<codespaces> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
