package Ghojo::Plumbing::CopilotSpaces;
use v5.40;

my %Endpoints = (
	'copilot-spaces/add-collaborator-for-org' => {
		method      => 'POST',
		path        => '/orgs/{org}/copilot-spaces/{space_number}/collaborators',
		parameters  => [
			{ name => 'org',              in => 'path', type => 'string',  required => true },
			{ name => 'space_number',     in => 'path', type => 'integer', required => true },
			{ name => 'actor_type',       in => 'body', type => 'string',  required => true },
			{ name => 'actor_identifier', in => 'body', type => 'string',  required => true },
			{ name => 'role',             in => 'body', type => 'string',  required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace::Collaborator',
		scopes      => [ 'write:org' ],
		summary     => 'Add a collaborator to an organization Copilot Space',
		docs        => 'https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#add-a-collaborator-to-an-organization-copilot-space',
		},
	'copilot-spaces/add-collaborator-for-user' => {
		method      => 'POST',
		path        => '/users/{username}/copilot-spaces/{space_number}/collaborators',
		parameters  => [
			{ name => 'username',         in => 'path', type => 'string',  required => true },
			{ name => 'space_number',     in => 'path', type => 'integer', required => true },
			{ name => 'actor_type',       in => 'body', type => 'string',  required => true },
			{ name => 'actor_identifier', in => 'body', type => 'string',  required => true },
			{ name => 'role',             in => 'body', type => 'string',  required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace::Collaborator',
		scopes      => [ 'user' ],
		summary     => 'Add a collaborator to a Copilot Space for a user',
		docs        => 'https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#add-a-collaborator-to-a-copilot-space-for-a-user',
		},
	'copilot-spaces/create-for-org' => {
		method      => 'POST',
		path        => '/orgs/{org}/copilot-spaces',
		parameters  => [
			{ name => 'org',                  in => 'path', type => 'string', required => true  },
			{ name => 'name',                 in => 'body', type => 'string', required => true  },
			{ name => 'description',          in => 'body', type => 'string', required => false },
			{ name => 'general_instructions', in => 'body', type => 'string', required => false },
			{ name => 'base_role',            in => 'body', type => 'string', required => false },
			{ name => 'resources_attributes', in => 'body', type => 'array',  required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace',
		scopes      => [ 'read:org' ],
		summary     => 'Create an organization Copilot Space',
		docs        => 'https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#create-an-organization-copilot-space',
		},
	'copilot-spaces/create-for-user' => {
		method      => 'POST',
		path        => '/users/{username}/copilot-spaces',
		parameters  => [
			{ name => 'username',             in => 'path', type => 'string', required => true  },
			{ name => 'name',                 in => 'body', type => 'string', required => true  },
			{ name => 'description',          in => 'body', type => 'string', required => false },
			{ name => 'general_instructions', in => 'body', type => 'string', required => false },
			{ name => 'base_role',            in => 'body', type => 'string', required => false },
			{ name => 'resources_attributes', in => 'body', type => 'array',  required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace',
		scopes      => [ 'read:user' ],
		summary     => 'Create a Copilot Space for a user',
		docs        => 'https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#create-a-copilot-space-for-a-user',
		},
	'copilot-spaces/create-resource-for-org' => {
		method      => 'POST',
		path        => '/orgs/{org}/copilot-spaces/{space_number}/resources',
		parameters  => [
			{ name => 'org',           in => 'path', type => 'string',  required => true },
			{ name => 'space_number',  in => 'path', type => 'integer', required => true },
			{ name => 'resource_type', in => 'body', type => 'string',  required => true },
			{ name => 'metadata',      in => 'body', type => 'object',  required => true },
			],
		success     => [ 200, 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace::Resource',
		scopes      => [ 'write:org' ],
		summary     => 'Create a resource for an organization Copilot Space',
		docs        => 'https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#create-a-resource-for-an-organization-copilot-space',
		},
	'copilot-spaces/create-resource-for-user' => {
		method      => 'POST',
		path        => '/users/{username}/copilot-spaces/{space_number}/resources',
		parameters  => [
			{ name => 'username',      in => 'path', type => 'string',  required => true },
			{ name => 'space_number',  in => 'path', type => 'integer', required => true },
			{ name => 'resource_type', in => 'body', type => 'string',  required => true },
			{ name => 'metadata',      in => 'body', type => 'object',  required => true },
			],
		success     => [ 200, 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace::Resource',
		scopes      => [ 'write:user' ],
		summary     => 'Create a resource for a Copilot Space for a user',
		docs        => 'https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#create-a-resource-for-a-copilot-space-for-a-user',
		},
	'copilot-spaces/delete-for-org' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/copilot-spaces/{space_number}',
		parameters  => [
			{ name => 'org',          in => 'path', type => 'string',  required => true },
			{ name => 'space_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'read:org', 'repo' ],
		summary     => 'Delete an organization Copilot Space',
		docs        => 'https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#delete-an-organization-copilot-space',
		},
	'copilot-spaces/delete-for-user' => {
		method      => 'DELETE',
		path        => '/users/{username}/copilot-spaces/{space_number}',
		parameters  => [
			{ name => 'username',     in => 'path', type => 'string',  required => true },
			{ name => 'space_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'user' ],
		summary     => 'Delete a Copilot Space for a user',
		docs        => 'https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#delete-a-copilot-space-for-a-user',
		},
	'copilot-spaces/delete-resource-for-org' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}',
		parameters  => [
			{ name => 'org',               in => 'path', type => 'string',  required => true },
			{ name => 'space_number',      in => 'path', type => 'integer', required => true },
			{ name => 'space_resource_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'write:org' ],
		summary     => 'Delete a resource from an organization Copilot Space',
		docs        => 'https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#delete-a-resource-from-an-organization-copilot-space',
		},
	'copilot-spaces/delete-resource-for-user' => {
		method      => 'DELETE',
		path        => '/users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}',
		parameters  => [
			{ name => 'username',          in => 'path', type => 'string',  required => true },
			{ name => 'space_number',      in => 'path', type => 'integer', required => true },
			{ name => 'space_resource_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'write:user' ],
		summary     => 'Delete a resource from a Copilot Space for a user',
		docs        => 'https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#delete-a-resource-from-a-copilot-space-for-a-user',
		},
	'copilot-spaces/get-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/copilot-spaces/{space_number}',
		stub        => true,
		parameters  => [
			{ name => 'org',          in => 'path', type => 'string',  required => true },
			{ name => 'space_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace',
		scopes      => [ 'read:org' ],
		summary     => 'Get an organization Copilot Space',
		docs        => 'https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#get-an-organization-copilot-space',
		},
	'copilot-spaces/get-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/copilot-spaces/{space_number}',
		stub        => true,
		parameters  => [
			{ name => 'username',     in => 'path', type => 'string',  required => true },
			{ name => 'space_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace',
		scopes      => [ 'repo' ],
		summary     => 'Get a Copilot Space for a user',
		docs        => 'https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#get-a-copilot-space-for-a-user',
		},
	'copilot-spaces/get-resource-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',               in => 'path', type => 'string',  required => true },
			{ name => 'space_number',      in => 'path', type => 'integer', required => true },
			{ name => 'space_resource_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace::Resource',
		scopes      => [ 'read:org' ],
		summary     => 'Get a resource for an organization Copilot Space',
		docs        => 'https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#get-a-resource-for-an-organization-copilot-space',
		},
	'copilot-spaces/get-resource-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}',
		stub        => true,
		parameters  => [
			{ name => 'username',          in => 'path', type => 'string',  required => true },
			{ name => 'space_number',      in => 'path', type => 'integer', required => true },
			{ name => 'space_resource_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace::Resource',
		scopes      => [ 'read:user' ],
		summary     => 'Get a resource for a Copilot Space for a user',
		docs        => 'https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#get-a-resource-for-a-copilot-space-for-a-user',
		},
	'copilot-spaces/list-collaborators-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/copilot-spaces/{space_number}/collaborators',
		stub        => true,
		parameters  => [
			{ name => 'org',          in => 'path', type => 'string',  required => true },
			{ name => 'space_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => 'collaborators',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace::Collaborator',
		scopes      => [ 'read:org' ],
		summary     => 'List collaborators for an organization Copilot Space',
		docs        => 'https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#list-collaborators-for-an-organization-copilot-space',
		},
	'copilot-spaces/list-collaborators-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/copilot-spaces/{space_number}/collaborators',
		stub        => true,
		parameters  => [
			{ name => 'username',     in => 'path', type => 'string',  required => true },
			{ name => 'space_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => 'collaborators',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace::Collaborator',
		scopes      => [ 'user' ],
		summary     => 'List collaborators for a Copilot Space for a user',
		docs        => 'https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#list-collaborators-for-a-copilot-space-for-a-user',
		},
	'copilot-spaces/list-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/copilot-spaces',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'before',   in => 'query', type => 'string',  required => false },
			{ name => 'after',    in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'spaces',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace',
		scopes      => [ 'read:org' ],
		summary     => 'List organization Copilot Spaces',
		docs        => 'https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#list-organization-copilot-spaces',
		},
	'copilot-spaces/list-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/copilot-spaces',
		stub        => true,
		parameters  => [
			{ name => 'username', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'before',   in => 'query', type => 'string',  required => false },
			{ name => 'after',    in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'spaces',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace',
		scopes      => [ 'read:user' ],
		summary     => 'List Copilot Spaces for a user',
		docs        => 'https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#list-copilot-spaces-for-a-user',
		},
	'copilot-spaces/list-resources-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/copilot-spaces/{space_number}/resources',
		stub        => true,
		parameters  => [
			{ name => 'org',          in => 'path', type => 'string',  required => true },
			{ name => 'space_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => 'resources',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace::Resource',
		scopes      => [ 'read:org' ],
		summary     => 'List resources for an organization Copilot Space',
		docs        => 'https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#list-resources-for-an-organization-copilot-space',
		},
	'copilot-spaces/list-resources-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/copilot-spaces/{space_number}/resources',
		stub        => true,
		parameters  => [
			{ name => 'username',     in => 'path', type => 'string',  required => true },
			{ name => 'space_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => 'resources',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace::Resource',
		scopes      => [ 'read:user' ],
		summary     => 'List resources for a Copilot Space for a user',
		docs        => 'https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#list-resources-for-a-copilot-space-for-a-user',
		},
	'copilot-spaces/remove-collaborator-for-org' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}',
		parameters  => [
			{ name => 'org',              in => 'path', type => 'string',  required => true },
			{ name => 'space_number',     in => 'path', type => 'integer', required => true },
			{ name => 'actor_type',       in => 'path', type => 'string',  required => true },
			{ name => 'actor_identifier', in => 'path', type => 'string',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'write:org' ],
		summary     => 'Remove a collaborator from an organization Copilot Space',
		docs        => 'https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#remove-a-collaborator-from-an-organization-copilot-space',
		},
	'copilot-spaces/remove-collaborator-for-user' => {
		method      => 'DELETE',
		path        => '/users/{username}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}',
		parameters  => [
			{ name => 'username',         in => 'path', type => 'string',  required => true },
			{ name => 'space_number',     in => 'path', type => 'integer', required => true },
			{ name => 'actor_type',       in => 'path', type => 'string',  required => true },
			{ name => 'actor_identifier', in => 'path', type => 'string',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'user' ],
		summary     => 'Remove a collaborator from a Copilot Space for a user',
		docs        => 'https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#remove-a-collaborator-from-a-copilot-space-for-a-user',
		},
	'copilot-spaces/update-collaborator-for-org' => {
		method      => 'PUT',
		path        => '/orgs/{org}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}',
		parameters  => [
			{ name => 'org',              in => 'path', type => 'string',  required => true },
			{ name => 'space_number',     in => 'path', type => 'integer', required => true },
			{ name => 'actor_type',       in => 'path', type => 'string',  required => true },
			{ name => 'actor_identifier', in => 'path', type => 'string',  required => true },
			{ name => 'role',             in => 'body', type => 'string',  required => true },
			],
		success     => [ 200, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 204 => [] },
		returns     => 'Ghojo::Type::CopilotSpace::Collaborator',
		scopes      => [ 'write:org' ],
		summary     => 'Set a collaborator role for an organization Copilot Space',
		docs        => 'https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#set-a-collaborator-role-for-an-organization-copilot-space',
		},
	'copilot-spaces/update-collaborator-for-user' => {
		method      => 'PUT',
		path        => '/users/{username}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}',
		parameters  => [
			{ name => 'username',         in => 'path', type => 'string',  required => true },
			{ name => 'space_number',     in => 'path', type => 'integer', required => true },
			{ name => 'actor_type',       in => 'path', type => 'string',  required => true },
			{ name => 'actor_identifier', in => 'path', type => 'string',  required => true },
			{ name => 'role',             in => 'body', type => 'string',  required => true },
			],
		success     => [ 200, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 204 => [] },
		returns     => 'Ghojo::Type::CopilotSpace::Collaborator',
		scopes      => [ 'user' ],
		summary     => 'Set a collaborator role for a Copilot Space for a user',
		docs        => 'https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#set-a-collaborator-role-for-a-copilot-space-for-a-user',
		},
	'copilot-spaces/update-for-org' => {
		method      => 'PUT',
		path        => '/orgs/{org}/copilot-spaces/{space_number}',
		parameters  => [
			{ name => 'org',                  in => 'path', type => 'string',  required => true  },
			{ name => 'space_number',         in => 'path', type => 'integer', required => true  },
			{ name => 'name',                 in => 'body', type => 'string',  required => false },
			{ name => 'description',          in => 'body', type => 'string',  required => false },
			{ name => 'general_instructions', in => 'body', type => 'string',  required => false },
			{ name => 'base_role',            in => 'body', type => 'string',  required => false },
			{ name => 'resources_attributes', in => 'body', type => 'array',   required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace',
		scopes      => [ 'read:org' ],
		summary     => 'Set an organization Copilot Space',
		docs        => 'https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#set-an-organization-copilot-space',
		},
	'copilot-spaces/update-for-user' => {
		method      => 'PUT',
		path        => '/users/{username}/copilot-spaces/{space_number}',
		parameters  => [
			{ name => 'username',             in => 'path', type => 'string',  required => true  },
			{ name => 'space_number',         in => 'path', type => 'integer', required => true  },
			{ name => 'name',                 in => 'body', type => 'string',  required => false },
			{ name => 'description',          in => 'body', type => 'string',  required => false },
			{ name => 'general_instructions', in => 'body', type => 'string',  required => false },
			{ name => 'base_role',            in => 'body', type => 'string',  required => false },
			{ name => 'resources_attributes', in => 'body', type => 'array',   required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace',
		scopes      => [ 'read:user' ],
		summary     => 'Set a Copilot Space for a user',
		docs        => 'https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#set-a-copilot-space-for-a-user',
		},
	'copilot-spaces/update-resource-for-org' => {
		method      => 'PUT',
		path        => '/orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}',
		parameters  => [
			{ name => 'org',               in => 'path', type => 'string',  required => true  },
			{ name => 'space_number',      in => 'path', type => 'integer', required => true  },
			{ name => 'space_resource_id', in => 'path', type => 'integer', required => true  },
			{ name => 'metadata',          in => 'body', type => 'object',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace::Resource',
		scopes      => [ 'write:org' ],
		summary     => 'Set a resource for an organization Copilot Space',
		docs        => 'https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#set-a-resource-for-an-organization-copilot-space',
		},
	'copilot-spaces/update-resource-for-user' => {
		method      => 'PUT',
		path        => '/users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}',
		parameters  => [
			{ name => 'username',          in => 'path', type => 'string',  required => true  },
			{ name => 'space_number',      in => 'path', type => 'integer', required => true  },
			{ name => 'space_resource_id', in => 'path', type => 'integer', required => true  },
			{ name => 'metadata',          in => 'body', type => 'object',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CopilotSpace::Resource',
		scopes      => [ 'write:user' ],
		summary     => 'Set a resource for a Copilot Space for a user',
		docs        => 'https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#set-a-resource-for-a-copilot-space-for-a-user',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::CopilotSpaces - the Copilot Spaces operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::CopilotSpaces;

	my $endpoint = Ghojo::Plumbing::CopilotSpaces->endpoints->{'copilot-spaces/list-for-org'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /orgs/{org}/copilot-spaces

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<copilot-spaces/>: Copilot Spaces, the workspaces where people ask
Copilot questions with a set of attached context. An organization or a
user can own a space. The operations create, read, change and delete
spaces, the users and teams who collaborate on them, and the resources
(repositories, files, issues, pull requests and text) attached to them.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</orgs/{org}/copilot-spaces/{space_number}>.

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

=item * copilot-spaces/add-collaborator-for-org

C<POST /orgs/{org}/copilot-spaces/{space_number}/collaborators>. Add a
user or team to an organization Copilot Space. It requires the
C<actor_type> (C<User> or C<Team>), the C<actor_identifier> (a login,
a team slug, or either's numeric ID), and the C<role> (C<reader>,
C<writer> or C<admin>). A user must already be a member of the
organization, and a team must belong to it. It returns the new
L<Ghojo::Type::CopilotSpace::Collaborator>.

L<https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#add-a-collaborator-to-an-organization-copilot-space>

=item * copilot-spaces/add-collaborator-for-user

C<POST /users/{username}/copilot-spaces/{space_number}/collaborators>.
Add a user to a user's Copilot Space. It requires the C<actor_type>,
which must be C<User>, the C<actor_identifier> (a login or a numeric
user ID), and the C<role> (C<reader>, C<writer> or C<admin>). It
returns the new L<Ghojo::Type::CopilotSpace::Collaborator>.

L<https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#add-a-collaborator-to-a-copilot-space-for-a-user>

=item * copilot-spaces/create-for-org

C<POST /orgs/{org}/copilot-spaces>. Create a Copilot Space owned by the
organization. It requires a C<name>, and optionally takes a
C<description>, C<general_instructions>, a C<base_role> for the
organization's members (C<no_access>, C<reader>, C<writer> or
C<admin>), and C<resources_attributes>, the resources to attach. It
returns the new L<Ghojo::Type::CopilotSpace>.

L<https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#create-an-organization-copilot-space>

=item * copilot-spaces/create-for-user

C<POST /users/{username}/copilot-spaces>. Create a Copilot Space owned
by the token user, who must be C<username>. It requires a C<name>, and
optionally takes a C<description>, C<general_instructions>, a
C<base_role> (C<no_access>, or C<reader> to make the space public),
and C<resources_attributes>, the resources to attach. It returns the
new L<Ghojo::Type::CopilotSpace>.

L<https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#create-a-copilot-space-for-a-user>

=item * copilot-spaces/create-resource-for-org

C<POST /orgs/{org}/copilot-spaces/{space_number}/resources>. Attach a
resource to an organization Copilot Space. It requires the
C<resource_type> (C<repository>, C<github_file>, C<free_text>,
C<github_issue> or C<github_pull_request>) and a C<metadata> hash
reference whose keys depend on that type. It returns the
L<Ghojo::Type::CopilotSpace::Resource>; for a C<github_file> the space
already has, at the same path and SHA, that is the existing resource.

L<https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#create-a-resource-for-an-organization-copilot-space>

=item * copilot-spaces/create-resource-for-user

C<POST /users/{username}/copilot-spaces/{space_number}/resources>.
Attach a resource to a user's Copilot Space. It requires the
C<resource_type> (C<repository>, C<github_file>, C<free_text>,
C<github_issue> or C<github_pull_request>) and a C<metadata> hash
reference whose keys depend on that type. It returns the
L<Ghojo::Type::CopilotSpace::Resource>; for a C<github_file> the space
already has, at the same path and SHA, that is the existing resource.

L<https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#create-a-resource-for-a-copilot-space-for-a-user>

=item * copilot-spaces/delete-for-org

C<DELETE /orgs/{org}/copilot-spaces/{space_number}>. Delete one of the
organization's Copilot Spaces and everything attached to it, for good.
It requires the C<org> and the C<space_number>. This response returns
no message body.

L<https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#delete-an-organization-copilot-space>

=item * copilot-spaces/delete-for-user

C<DELETE /users/{username}/copilot-spaces/{space_number}>. Delete one
of the token user's Copilot Spaces and everything attached to it, for
good. It requires the C<username>, which must be the token user, and
the C<space_number>. This response returns no message body.

L<https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#delete-a-copilot-space-for-a-user>

=item * copilot-spaces/delete-resource-for-org

C<DELETE /orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}>.
Remove a resource from an organization Copilot Space. It requires the
C<org>, the C<space_number> and the C<space_resource_id>. This
response returns no message body.

L<https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#delete-a-resource-from-an-organization-copilot-space>

=item * copilot-spaces/delete-resource-for-user

C<DELETE /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}>.
Remove a resource from a user's Copilot Space. It requires the
C<username>, the C<space_number> and the C<space_resource_id>. This
response returns no message body.

L<https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#delete-a-resource-from-a-copilot-space-for-a-user>

=item * copilot-spaces/get-for-org

C<GET /orgs/{org}/copilot-spaces/{space_number}>. Get one of the
organization's Copilot Spaces. It returns a
L<Ghojo::Type::CopilotSpace>. Not implemented yet.

L<https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#get-an-organization-copilot-space>

=item * copilot-spaces/get-for-user

C<GET /users/{username}/copilot-spaces/{space_number}>. Get one of the
user's Copilot Spaces. A private space is visible only to its owner. It
returns a L<Ghojo::Type::CopilotSpace>. Not implemented yet.

L<https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#get-a-copilot-space-for-a-user>

=item * copilot-spaces/get-resource-for-org

C<GET /orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}>.
Get a resource attached to an organization Copilot Space. It returns a
L<Ghojo::Type::CopilotSpace::Resource>. Not implemented yet.

L<https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#get-a-resource-for-an-organization-copilot-space>

=item * copilot-spaces/get-resource-for-user

C<GET /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}>.
Get a resource attached to a user's Copilot Space. It returns a
L<Ghojo::Type::CopilotSpace::Resource>. Not implemented yet.

L<https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#get-a-resource-for-a-copilot-space-for-a-user>

=item * copilot-spaces/list-collaborators-for-org

C<GET /orgs/{org}/copilot-spaces/{space_number}/collaborators>. List
the users and teams who collaborate on an organization Copilot Space,
not counting the organization itself. It returns a list of
L<Ghojo::Type::CopilotSpace::Collaborator>. Not implemented yet.

L<https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#list-collaborators-for-an-organization-copilot-space>

=item * copilot-spaces/list-collaborators-for-user

C<GET /users/{username}/copilot-spaces/{space_number}/collaborators>.
List the users who collaborate on a user's Copilot Space, not counting
its owner. It returns a list of
L<Ghojo::Type::CopilotSpace::Collaborator>. Not implemented yet.

L<https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#list-collaborators-for-a-copilot-space-for-a-user>

=item * copilot-spaces/list-for-org

C<GET /orgs/{org}/copilot-spaces>. List the organization's Copilot
Spaces that the token user can read. It takes the optional C<per_page>
and the C<before> or C<after> cursor, and returns a paged list of
L<Ghojo::Type::CopilotSpace>. Not implemented yet.

L<https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#list-organization-copilot-spaces>

=item * copilot-spaces/list-for-user

C<GET /users/{username}/copilot-spaces>. List the user's Copilot
Spaces that the token user can read: all of them for the token user's
own account, and only the public ones for anyone else. It takes the
optional C<per_page> and the C<before> or C<after> cursor, and returns
a paged list of L<Ghojo::Type::CopilotSpace>. Not implemented yet.

L<https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#list-copilot-spaces-for-a-user>

=item * copilot-spaces/list-resources-for-org

C<GET /orgs/{org}/copilot-spaces/{space_number}/resources>. List the
resources attached to an organization Copilot Space. It returns a list
of L<Ghojo::Type::CopilotSpace::Resource>. Not implemented yet.

L<https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#list-resources-for-an-organization-copilot-space>

=item * copilot-spaces/list-resources-for-user

C<GET /users/{username}/copilot-spaces/{space_number}/resources>. List
the resources attached to a user's Copilot Space. It returns a list of
L<Ghojo::Type::CopilotSpace::Resource>. Not implemented yet.

L<https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#list-resources-for-a-copilot-space-for-a-user>

=item * copilot-spaces/remove-collaborator-for-org

C<DELETE /orgs/{org}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}>.
Remove a user or team from an organization Copilot Space. It requires
the C<org>, the C<space_number>, the C<actor_type> (C<User> or
C<Team>), and the C<actor_identifier> (a login, a team slug, or
either's numeric ID). This response returns no message body.

L<https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#remove-a-collaborator-from-an-organization-copilot-space>

=item * copilot-spaces/remove-collaborator-for-user

C<DELETE /users/{username}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}>.
Remove a user from a user's Copilot Space. It requires the
C<username>, the C<space_number>, the C<actor_type>, which must be
C<User>, and the C<actor_identifier> (a login or a numeric user ID).
This response returns no message body.

L<https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#remove-a-collaborator-from-a-copilot-space-for-a-user>

=item * copilot-spaces/update-collaborator-for-org

C<PUT /orgs/{org}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}>.
Change a collaborator's role on an organization Copilot Space. It
requires the C<org>, the C<space_number>, the C<actor_type> (C<User>
or C<Team>), the C<actor_identifier> (a login, a team slug, or
either's numeric ID), and the C<role> (C<reader>, C<writer> or
C<admin>). It returns the updated
L<Ghojo::Type::CopilotSpace::Collaborator>. A C<role> of C<no_access>
removes the collaborator instead, and GitHub answers 204. This
response returns no message body.

L<https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#set-a-collaborator-role-for-an-organization-copilot-space>

=item * copilot-spaces/update-collaborator-for-user

C<PUT /users/{username}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}>.
Change a collaborator's role on a user's Copilot Space. It requires
the C<username>, the C<space_number>, the C<actor_type>, which must be
C<User>, the C<actor_identifier> (a login or a numeric user ID), and
the C<role> (C<reader>, C<writer> or C<admin>). It returns the updated
L<Ghojo::Type::CopilotSpace::Collaborator>. A C<role> of C<no_access>
removes the collaborator instead, and GitHub answers 204. This
response returns no message body.

L<https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#set-a-collaborator-role-for-a-copilot-space-for-a-user>

=item * copilot-spaces/update-for-org

C<PUT /orgs/{org}/copilot-spaces/{space_number}>. Change an
organization Copilot Space. It requires the C<org> and the
C<space_number>, and optionally takes any of C<name>, C<description>,
C<general_instructions>, C<base_role> (C<no_access>, C<reader>,
C<writer> or C<admin>) and C<resources_attributes>. Changing
C<base_role> needs admin permission on the space. It returns the
updated L<Ghojo::Type::CopilotSpace>.

L<https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#set-an-organization-copilot-space>

=item * copilot-spaces/update-for-user

C<PUT /users/{username}/copilot-spaces/{space_number}>. Change one of
the token user's Copilot Spaces. It requires the C<username>, which
must be the token user, and the C<space_number>, and optionally takes
any of C<name>, C<description>, C<general_instructions>, C<base_role>
(C<no_access>, or C<reader> to make the space public) and
C<resources_attributes>. It returns the updated
L<Ghojo::Type::CopilotSpace>.

L<https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#set-a-copilot-space-for-a-user>

=item * copilot-spaces/update-resource-for-org

C<PUT /orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}>.
Replace the metadata of a resource attached to an organization
Copilot Space. It requires the C<org>, the C<space_number> and the
C<space_resource_id>, and optionally takes C<metadata>, a hash
reference whose keys depend on the resource's type. It returns the
updated L<Ghojo::Type::CopilotSpace::Resource>.

L<https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#set-a-resource-for-an-organization-copilot-space>

=item * copilot-spaces/update-resource-for-user

C<PUT /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}>.
Replace the metadata of a resource attached to a user's Copilot Space.
It requires the C<username>, the C<space_number> and the
C<space_resource_id>, and optionally takes C<metadata>, a hash
reference whose keys depend on the resource's type. It returns the
updated L<Ghojo::Type::CopilotSpace::Resource>.

L<https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#set-a-resource-for-a-copilot-space-for-a-user>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<copilot-spaces> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
