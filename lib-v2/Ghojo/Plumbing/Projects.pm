package Ghojo::Plumbing::Projects;
use v5.40;

my %Endpoints = (
	'projects/add-field-for-org' => {
		method      => 'POST',
		path        => '/orgs/{org}/projectsV2/{project_number}/fields',
		stub        => true,
		parameters  => [
			{ name => 'project_number',          in => 'path', type => 'integer', required => true  },
			{ name => 'org',                     in => 'path', type => 'string',  required => true  },
			{ name => 'issue_field_id',          in => 'body', type => 'integer', required => false },
			{ name => 'name',                    in => 'body', type => 'string',  required => false },
			{ name => 'data_type',               in => 'body', type => 'string',  required => false },
			{ name => 'single_select_options',   in => 'body', type => 'array',   required => false },
			{ name => 'iteration_configuration', in => 'body', type => 'object',  required => false },
			],
		success     => [ 201, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::Field',
		scopes      => [],
		summary     => 'Add a field to an organization-owned project.',
		docs        => 'https://docs.github.com/rest/projects/fields?apiVersion=2026-03-10#add-a-field-to-an-organization-owned-project',
		},
	'projects/add-field-for-user' => {
		method      => 'POST',
		path        => '/users/{username}/projectsV2/{project_number}/fields',
		stub        => true,
		parameters  => [
			{ name => 'username',                in => 'path', type => 'string',  required => true  },
			{ name => 'project_number',          in => 'path', type => 'integer', required => true  },
			{ name => 'name',                    in => 'body', type => 'string',  required => true  },
			{ name => 'data_type',               in => 'body', type => 'string',  required => true  },
			{ name => 'single_select_options',   in => 'body', type => 'array',   required => false },
			{ name => 'iteration_configuration', in => 'body', type => 'object',  required => false },
			],
		success     => [ 201, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::Field',
		scopes      => [],
		summary     => 'Add field to user owned project',
		docs        => 'https://docs.github.com/rest/projects/fields?apiVersion=2026-03-10#add-field-to-user-owned-project',
		},
	'projects/add-item-for-org' => {
		method      => 'POST',
		path        => '/orgs/{org}/projectsV2/{project_number}/items',
		stub        => true,
		parameters  => [
			{ name => 'org',            in => 'path', type => 'string',  required => true  },
			{ name => 'project_number', in => 'path', type => 'integer', required => true  },
			{ name => 'type',           in => 'body', type => 'string',  required => true  },
			{ name => 'id',             in => 'body', type => 'integer', required => false },
			{ name => 'owner',          in => 'body', type => 'string',  required => false },
			{ name => 'repo',           in => 'body', type => 'string',  required => false },
			{ name => 'number',         in => 'body', type => 'integer', required => false },
			],
		success     => [ 201, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::Item',
		scopes      => [],
		summary     => 'Add item to organization owned project',
		docs        => 'https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#add-item-to-organization-owned-project',
		},
	'projects/add-item-for-user' => {
		method      => 'POST',
		path        => '/users/{username}/projectsV2/{project_number}/items',
		stub        => true,
		parameters  => [
			{ name => 'username',       in => 'path', type => 'string',  required => true  },
			{ name => 'project_number', in => 'path', type => 'integer', required => true  },
			{ name => 'type',           in => 'body', type => 'string',  required => true  },
			{ name => 'id',             in => 'body', type => 'integer', required => false },
			{ name => 'owner',          in => 'body', type => 'string',  required => false },
			{ name => 'repo',           in => 'body', type => 'string',  required => false },
			{ name => 'number',         in => 'body', type => 'integer', required => false },
			],
		success     => [ 201, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::Item',
		scopes      => [],
		summary     => 'Add item to user owned project',
		docs        => 'https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#add-item-to-user-owned-project',
		},
	'projects/create-draft-item-for-authenticated-user' => {
		method      => 'POST',
		path        => '/user/{user_id}/projectsV2/{project_number}/drafts',
		stub        => true,
		parameters  => [
			{ name => 'user_id',        in => 'path', type => 'string',  required => true  },
			{ name => 'project_number', in => 'path', type => 'integer', required => true  },
			{ name => 'title',          in => 'body', type => 'string',  required => true  },
			{ name => 'body',           in => 'body', type => 'string',  required => false },
			],
		success     => [ 201, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::Item',
		scopes      => [],
		summary     => 'Create draft item for user owned project',
		docs        => 'https://docs.github.com/rest/projects/drafts?apiVersion=2026-03-10#create-draft-item-for-user-owned-project',
		},
	'projects/create-draft-item-for-org' => {
		method      => 'POST',
		path        => '/orgs/{org}/projectsV2/{project_number}/drafts',
		stub        => true,
		parameters  => [
			{ name => 'org',            in => 'path', type => 'string',  required => true  },
			{ name => 'project_number', in => 'path', type => 'integer', required => true  },
			{ name => 'title',          in => 'body', type => 'string',  required => true  },
			{ name => 'body',           in => 'body', type => 'string',  required => false },
			],
		success     => [ 201, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::Item',
		scopes      => [],
		summary     => 'Create draft item for organization owned project',
		docs        => 'https://docs.github.com/rest/projects/drafts?apiVersion=2026-03-10#create-draft-item-for-organization-owned-project',
		},
	'projects/create-view-for-org' => {
		method      => 'POST',
		path        => '/orgs/{org}/projectsV2/{project_number}/views',
		stub        => true,
		parameters  => [
			{ name => 'org',               in => 'path', type => 'string',  required => true  },
			{ name => 'project_number',    in => 'path', type => 'integer', required => true  },
			{ name => 'name',              in => 'body', type => 'string',  required => true  },
			{ name => 'layout',            in => 'body', type => 'string',  required => true  },
			{ name => 'filter',            in => 'body', type => 'string',  required => false },
			{ name => 'visible_fields',    in => 'body', type => 'array',   required => false },
			{ name => 'sort_by',           in => 'body', type => 'array',   required => false },
			{ name => 'group_by',          in => 'body', type => 'array',   required => false },
			{ name => 'vertical_group_by', in => 'body', type => 'array',   required => false },
			],
		success     => [ 201, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::View',
		scopes      => [],
		summary     => 'Create a view for an organization-owned project',
		docs        => 'https://docs.github.com/rest/projects/views?apiVersion=2026-03-10#create-a-view-for-an-organization-owned-project',
		},
	'projects/create-view-for-user' => {
		method      => 'POST',
		path        => '/users/{user_id}/projectsV2/{project_number}/views',
		stub        => true,
		parameters  => [
			{ name => 'user_id',           in => 'path', type => 'string',  required => true  },
			{ name => 'project_number',    in => 'path', type => 'integer', required => true  },
			{ name => 'name',              in => 'body', type => 'string',  required => true  },
			{ name => 'layout',            in => 'body', type => 'string',  required => true  },
			{ name => 'filter',            in => 'body', type => 'string',  required => false },
			{ name => 'visible_fields',    in => 'body', type => 'array',   required => false },
			{ name => 'sort_by',           in => 'body', type => 'array',   required => false },
			{ name => 'group_by',          in => 'body', type => 'array',   required => false },
			{ name => 'vertical_group_by', in => 'body', type => 'array',   required => false },
			],
		success     => [ 201, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::View',
		scopes      => [],
		summary     => 'Create a view for a user-owned project',
		docs        => 'https://docs.github.com/rest/projects/views?apiVersion=2026-03-10#create-a-view-for-a-user-owned-project',
		},
	'projects/delete-item-for-org' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/projectsV2/{project_number}/items/{item_id}',
		stub        => true,
		parameters  => [
			{ name => 'project_number', in => 'path', type => 'integer', required => true },
			{ name => 'org',            in => 'path', type => 'string',  required => true },
			{ name => 'item_id',        in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Delete project item for organization',
		docs        => 'https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#delete-project-item-for-organization',
		},
	'projects/delete-item-for-user' => {
		method      => 'DELETE',
		path        => '/users/{username}/projectsV2/{project_number}/items/{item_id}',
		stub        => true,
		parameters  => [
			{ name => 'project_number', in => 'path', type => 'integer', required => true },
			{ name => 'username',       in => 'path', type => 'string',  required => true },
			{ name => 'item_id',        in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Delete project item for user',
		docs        => 'https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#delete-project-item-for-user',
		},
	'projects/get-field-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/projectsV2/{project_number}/fields/{field_id}',
		stub        => true,
		parameters  => [
			{ name => 'project_number', in => 'path', type => 'integer', required => true },
			{ name => 'field_id',       in => 'path', type => 'integer', required => true },
			{ name => 'org',            in => 'path', type => 'string',  required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::Field',
		scopes      => [],
		summary     => 'Get project field for organization',
		docs        => 'https://docs.github.com/rest/projects/fields?apiVersion=2026-03-10#get-project-field-for-organization',
		},
	'projects/get-field-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/projectsV2/{project_number}/fields/{field_id}',
		stub        => true,
		parameters  => [
			{ name => 'project_number', in => 'path', type => 'integer', required => true },
			{ name => 'field_id',       in => 'path', type => 'integer', required => true },
			{ name => 'username',       in => 'path', type => 'string',  required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::Field',
		scopes      => [],
		summary     => 'Get project field for user',
		docs        => 'https://docs.github.com/rest/projects/fields?apiVersion=2026-03-10#get-project-field-for-user',
		},
	'projects/get-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/projectsV2/{project_number}',
		stub        => true,
		parameters  => [
			{ name => 'project_number', in => 'path', type => 'integer', required => true },
			{ name => 'org',            in => 'path', type => 'string',  required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project',
		scopes      => [],
		summary     => 'Get project for organization',
		docs        => 'https://docs.github.com/rest/projects/projects?apiVersion=2026-03-10#get-project-for-organization',
		},
	'projects/get-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/projectsV2/{project_number}',
		stub        => true,
		parameters  => [
			{ name => 'project_number', in => 'path', type => 'integer', required => true },
			{ name => 'username',       in => 'path', type => 'string',  required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project',
		scopes      => [],
		summary     => 'Get project for user',
		docs        => 'https://docs.github.com/rest/projects/projects?apiVersion=2026-03-10#get-project-for-user',
		},
	'projects/get-org-item' => {
		method      => 'GET',
		path        => '/orgs/{org}/projectsV2/{project_number}/items/{item_id}',
		stub        => true,
		parameters  => [
			{ name => 'project_number', in => 'path',  type => 'integer', required => true  },
			{ name => 'org',            in => 'path',  type => 'string',  required => true  },
			{ name => 'item_id',        in => 'path',  type => 'integer', required => true  },
			{ name => 'fields',         in => 'query', type => 'string',  required => false },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::Item',
		scopes      => [],
		summary     => 'Get an item for an organization owned project',
		docs        => 'https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#get-an-item-for-an-organization-owned-project',
		},
	'projects/get-user-item' => {
		method      => 'GET',
		path        => '/users/{username}/projectsV2/{project_number}/items/{item_id}',
		stub        => true,
		parameters  => [
			{ name => 'project_number', in => 'path',  type => 'integer', required => true  },
			{ name => 'username',       in => 'path',  type => 'string',  required => true  },
			{ name => 'item_id',        in => 'path',  type => 'integer', required => true  },
			{ name => 'fields',         in => 'query', type => 'string',  required => false },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::Item',
		scopes      => [],
		summary     => 'Get an item for a user owned project',
		docs        => 'https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#get-an-item-for-a-user-owned-project',
		},
	'projects/list-fields-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/projectsV2/{project_number}/fields',
		stub        => true,
		parameters  => [
			{ name => 'project_number', in => 'path',  type => 'integer', required => true  },
			{ name => 'org',            in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',       in => 'query', type => 'integer', required => false },
			{ name => 'before',         in => 'query', type => 'string',  required => false },
			{ name => 'after',          in => 'query', type => 'string',  required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::Field',
		scopes      => [],
		summary     => 'List project fields for organization',
		docs        => 'https://docs.github.com/rest/projects/fields?apiVersion=2026-03-10#list-project-fields-for-organization',
		},
	'projects/list-fields-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/projectsV2/{project_number}/fields',
		stub        => true,
		parameters  => [
			{ name => 'project_number', in => 'path',  type => 'integer', required => true  },
			{ name => 'username',       in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',       in => 'query', type => 'integer', required => false },
			{ name => 'before',         in => 'query', type => 'string',  required => false },
			{ name => 'after',          in => 'query', type => 'string',  required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::Field',
		scopes      => [],
		summary     => 'List project fields for user',
		docs        => 'https://docs.github.com/rest/projects/fields?apiVersion=2026-03-10#list-project-fields-for-user',
		},
	'projects/list-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/projectsV2',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'q',        in => 'query', type => 'string',  required => false },
			{ name => 'before',   in => 'query', type => 'string',  required => false },
			{ name => 'after',    in => 'query', type => 'string',  required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project',
		scopes      => [],
		summary     => 'List projects for organization',
		docs        => 'https://docs.github.com/rest/projects/projects?apiVersion=2026-03-10#list-projects-for-organization',
		},
	'projects/list-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/projectsV2',
		stub        => true,
		parameters  => [
			{ name => 'username', in => 'path',  type => 'string',  required => true  },
			{ name => 'q',        in => 'query', type => 'string',  required => false },
			{ name => 'before',   in => 'query', type => 'string',  required => false },
			{ name => 'after',    in => 'query', type => 'string',  required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project',
		scopes      => [],
		summary     => 'List projects for user',
		docs        => 'https://docs.github.com/rest/projects/projects?apiVersion=2026-03-10#list-projects-for-user',
		},
	'projects/list-items-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/projectsV2/{project_number}/items',
		stub        => true,
		parameters  => [
			{ name => 'project_number', in => 'path',  type => 'integer', required => true  },
			{ name => 'org',            in => 'path',  type => 'string',  required => true  },
			{ name => 'q',              in => 'query', type => 'string',  required => false },
			{ name => 'fields',         in => 'query', type => 'string',  required => false },
			{ name => 'before',         in => 'query', type => 'string',  required => false },
			{ name => 'after',          in => 'query', type => 'string',  required => false },
			{ name => 'per_page',       in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::Item',
		scopes      => [],
		summary     => 'List items for an organization owned project',
		docs        => 'https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#list-items-for-an-organization-owned-project',
		},
	'projects/list-items-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/projectsV2/{project_number}/items',
		stub        => true,
		parameters  => [
			{ name => 'project_number', in => 'path',  type => 'integer', required => true  },
			{ name => 'username',       in => 'path',  type => 'string',  required => true  },
			{ name => 'before',         in => 'query', type => 'string',  required => false },
			{ name => 'after',          in => 'query', type => 'string',  required => false },
			{ name => 'per_page',       in => 'query', type => 'integer', required => false },
			{ name => 'q',              in => 'query', type => 'string',  required => false },
			{ name => 'fields',         in => 'query', type => 'string',  required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::Item',
		scopes      => [],
		summary     => 'List items for a user owned project',
		docs        => 'https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#list-items-for-a-user-owned-project',
		},
	'projects/list-view-items-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/projectsV2/{project_number}/views/{view_number}/items',
		stub        => true,
		parameters  => [
			{ name => 'project_number', in => 'path',  type => 'integer', required => true  },
			{ name => 'org',            in => 'path',  type => 'string',  required => true  },
			{ name => 'view_number',    in => 'path',  type => 'integer', required => true  },
			{ name => 'fields',         in => 'query', type => 'string',  required => false },
			{ name => 'before',         in => 'query', type => 'string',  required => false },
			{ name => 'after',          in => 'query', type => 'string',  required => false },
			{ name => 'per_page',       in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::Item',
		scopes      => [],
		summary     => 'List items for an organization project view',
		docs        => 'https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#list-items-for-an-organization-project-view',
		},
	'projects/list-view-items-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/projectsV2/{project_number}/views/{view_number}/items',
		stub        => true,
		parameters  => [
			{ name => 'project_number', in => 'path',  type => 'integer', required => true  },
			{ name => 'username',       in => 'path',  type => 'string',  required => true  },
			{ name => 'view_number',    in => 'path',  type => 'integer', required => true  },
			{ name => 'fields',         in => 'query', type => 'string',  required => false },
			{ name => 'before',         in => 'query', type => 'string',  required => false },
			{ name => 'after',          in => 'query', type => 'string',  required => false },
			{ name => 'per_page',       in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::Item',
		scopes      => [],
		summary     => 'List items for a user project view',
		docs        => 'https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#list-items-for-a-user-project-view',
		},
	'projects/update-item-for-org' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/projectsV2/{project_number}/items/{item_id}',
		stub        => true,
		parameters  => [
			{ name => 'project_number', in => 'path', type => 'integer', required => true },
			{ name => 'org',            in => 'path', type => 'string',  required => true },
			{ name => 'item_id',        in => 'path', type => 'integer', required => true },
			{ name => 'fields',         in => 'body', type => 'array',   required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::Item',
		scopes      => [],
		summary     => 'Update project item for organization',
		docs        => 'https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#update-project-item-for-organization',
		},
	'projects/update-item-for-user' => {
		method      => 'PATCH',
		path        => '/users/{username}/projectsV2/{project_number}/items/{item_id}',
		stub        => true,
		parameters  => [
			{ name => 'project_number', in => 'path', type => 'integer', required => true },
			{ name => 'username',       in => 'path', type => 'string',  required => true },
			{ name => 'item_id',        in => 'path', type => 'integer', required => true },
			{ name => 'fields',         in => 'body', type => 'array',   required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Project::Item',
		scopes      => [],
		summary     => 'Update project item for user',
		docs        => 'https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#update-project-item-for-user',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Projects - the GitHub Projects operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Projects;

	my $endpoint = Ghojo::Plumbing::Projects->endpoints->{'projects/list-for-org'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /orgs/{org}/projectsV2

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<projects/>: the projects (GitHub Projects, the "projectsV2" API)
that an organization or a user owns, with their fields, their items
(issues, pull requests and draft issues) and their saved views. An
organization project is addressed by C<org> and C<project_number>; a
user project by C<username> (or, to create drafts and views,
C<user_id>) and C<project_number>.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</orgs/{org}/projectsV2/{project_number}/items>.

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

=item * projects/add-field-for-org

C<POST /orgs/{org}/projectsV2/{project_number}/fields>. Add a field to
an organization-owned project. It takes either C<issue_field_id>, to
add a field for an existing issue field, or a C<name> and a
C<data_type>: C<text>, C<number> or C<date>; C<single_select> with
C<single_select_options>; or C<iteration> with
C<iteration_configuration>. It returns the new
L<Ghojo::Type::Project::Field>. Not implemented yet.

L<https://docs.github.com/rest/projects/fields?apiVersion=2026-03-10#add-a-field-to-an-organization-owned-project>

=item * projects/add-field-for-user

C<POST /users/{username}/projectsV2/{project_number}/fields>. Add field
to user owned project. It takes a C<name> and a C<data_type>:
C<text>, C<number> or C<date>; C<single_select> with
C<single_select_options>; or C<iteration> with
C<iteration_configuration>. It returns the new
L<Ghojo::Type::Project::Field>. Not implemented yet.

L<https://docs.github.com/rest/projects/fields?apiVersion=2026-03-10#add-field-to-user-owned-project>

=item * projects/add-item-for-org

C<POST /orgs/{org}/projectsV2/{project_number}/items>. Add item to
organization owned project. It takes a C<type>, C<Issue> or
C<PullRequest>, and either the issue or pull request's C<id> or its
C<owner>, C<repo> and C<number>. It returns the new
L<Ghojo::Type::Project::Item>. Not implemented yet.

L<https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#add-item-to-organization-owned-project>

=item * projects/add-item-for-user

C<POST /users/{username}/projectsV2/{project_number}/items>. Add item
to user owned project. It takes a C<type>, C<Issue> or
C<PullRequest>, and either the issue or pull request's C<id> or its
C<owner>, C<repo> and C<number>. It returns the new
L<Ghojo::Type::Project::Item>. Not implemented yet.

L<https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#add-item-to-user-owned-project>

=item * projects/create-draft-item-for-authenticated-user

C<POST /user/{user_id}/projectsV2/{project_number}/drafts>. Create
draft item for user owned project: add a draft issue with a C<title>
and an optional C<body> to a project of the user with that numeric
C<user_id>. It returns the new L<Ghojo::Type::Project::Item>. Not
implemented yet.

L<https://docs.github.com/rest/projects/drafts?apiVersion=2026-03-10#create-draft-item-for-user-owned-project>

=item * projects/create-draft-item-for-org

C<POST /orgs/{org}/projectsV2/{project_number}/drafts>. Create draft
item for organization owned project: add a draft issue with a
C<title> and an optional C<body>. It returns the new
L<Ghojo::Type::Project::Item>. Not implemented yet.

L<https://docs.github.com/rest/projects/drafts?apiVersion=2026-03-10#create-draft-item-for-organization-owned-project>

=item * projects/create-view-for-org

C<POST /orgs/{org}/projectsV2/{project_number}/views>. Create a view
for an organization-owned project. It takes a C<name> and a C<layout>
(C<table>, C<board> or C<roadmap>), and optionally a C<filter>,
C<visible_fields>, C<sort_by> (pairs of a field ID and C<asc> or
C<desc>), C<group_by> and C<vertical_group_by>. It returns the new
L<Ghojo::Type::Project::View>. Not implemented yet.

L<https://docs.github.com/rest/projects/views?apiVersion=2026-03-10#create-a-view-for-an-organization-owned-project>

=item * projects/create-view-for-user

C<POST /users/{user_id}/projectsV2/{project_number}/views>. Create a
view for a user-owned project, for the user with that numeric
C<user_id>. It takes a C<name> and a C<layout> (C<table>, C<board> or
C<roadmap>), and optionally a C<filter>, C<visible_fields>,
C<sort_by>, C<group_by> and C<vertical_group_by>. It returns the new
L<Ghojo::Type::Project::View>. Not implemented yet.

L<https://docs.github.com/rest/projects/views?apiVersion=2026-03-10#create-a-view-for-a-user-owned-project>

=item * projects/delete-item-for-org

C<DELETE /orgs/{org}/projectsV2/{project_number}/items/{item_id}>.
Delete project item for organization. Its response has no body. Not
implemented yet.

L<https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#delete-project-item-for-organization>

=item * projects/delete-item-for-user

C<DELETE /users/{username}/projectsV2/{project_number}/items/{item_id}>.
Delete project item for user. Its response has no body. Not
implemented yet.

L<https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#delete-project-item-for-user>

=item * projects/get-field-for-org

C<GET /orgs/{org}/projectsV2/{project_number}/fields/{field_id}>. Get
project field for organization. It returns a
L<Ghojo::Type::Project::Field>. Not implemented yet.

L<https://docs.github.com/rest/projects/fields?apiVersion=2026-03-10#get-project-field-for-organization>

=item * projects/get-field-for-user

C<GET /users/{username}/projectsV2/{project_number}/fields/{field_id}>.
Get project field for user. It returns a
L<Ghojo::Type::Project::Field>. Not implemented yet.

L<https://docs.github.com/rest/projects/fields?apiVersion=2026-03-10#get-project-field-for-user>

=item * projects/get-for-org

C<GET /orgs/{org}/projectsV2/{project_number}>. Get project for
organization. It returns the L<Ghojo::Type::Project> with that
C<project_number>. Not implemented yet.

L<https://docs.github.com/rest/projects/projects?apiVersion=2026-03-10#get-project-for-organization>

=item * projects/get-for-user

C<GET /users/{username}/projectsV2/{project_number}>. Get project for
user. It returns the L<Ghojo::Type::Project> with that
C<project_number>. Not implemented yet.

L<https://docs.github.com/rest/projects/projects?apiVersion=2026-03-10#get-project-for-user>

=item * projects/get-org-item

C<GET /orgs/{org}/projectsV2/{project_number}/items/{item_id}>. Get an
item for an organization owned project. It takes an optional
C<fields>, the IDs of the fields to include (the title alone
otherwise), and returns a L<Ghojo::Type::Project::Item>. Not
implemented yet.

L<https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#get-an-item-for-an-organization-owned-project>

=item * projects/get-user-item

C<GET /users/{username}/projectsV2/{project_number}/items/{item_id}>.
Get an item for a user owned project. It takes an optional C<fields>,
the IDs of the fields to include (the title alone otherwise), and
returns a L<Ghojo::Type::Project::Item>. Not implemented yet.

L<https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#get-an-item-for-a-user-owned-project>

=item * projects/list-fields-for-org

C<GET /orgs/{org}/projectsV2/{project_number}/fields>. List project
fields for organization. It returns a paged list of
L<Ghojo::Type::Project::Field>. Not implemented yet.

L<https://docs.github.com/rest/projects/fields?apiVersion=2026-03-10#list-project-fields-for-organization>

=item * projects/list-fields-for-user

C<GET /users/{username}/projectsV2/{project_number}/fields>. List
project fields for user. It returns a paged list of
L<Ghojo::Type::Project::Field>. Not implemented yet.

L<https://docs.github.com/rest/projects/fields?apiVersion=2026-03-10#list-project-fields-for-user>

=item * projects/list-for-org

C<GET /orgs/{org}/projectsV2>. List projects for organization: the
projects an organization owns that the token user can see. It takes an
optional C<q> to limit the projects, and returns a paged list of
L<Ghojo::Type::Project>. Not implemented yet.

L<https://docs.github.com/rest/projects/projects?apiVersion=2026-03-10#list-projects-for-organization>

=item * projects/list-for-user

C<GET /users/{username}/projectsV2>. List projects for user: the
projects a user owns that the token user can see. It takes an optional
C<q> to limit the projects, and returns a paged list of
L<Ghojo::Type::Project>. Not implemented yet.

L<https://docs.github.com/rest/projects/projects?apiVersion=2026-03-10#list-projects-for-user>

=item * projects/list-items-for-org

C<GET /orgs/{org}/projectsV2/{project_number}/items>. List items for an
organization owned project that the token user can see. It takes an
optional C<q> filter and an optional C<fields>, the IDs of the fields
to include (the title alone otherwise), and returns a paged list of
L<Ghojo::Type::Project::Item>. Not implemented yet.

L<https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#list-items-for-an-organization-owned-project>

=item * projects/list-items-for-user

C<GET /users/{username}/projectsV2/{project_number}/items>. List items
for a user owned project that the token user can see. It takes an
optional C<q> filter and an optional C<fields>, the IDs of the fields
to include (the title alone otherwise), and returns a paged list of
L<Ghojo::Type::Project::Item>. Not implemented yet.

L<https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#list-items-for-a-user-owned-project>

=item * projects/list-view-items-for-org

C<GET /orgs/{org}/projectsV2/{project_number}/views/{view_number}/items>.
List items for an organization project view, with the view's saved
filter applied. It takes an optional C<fields>, the IDs of the fields
to include, and returns a paged list of
L<Ghojo::Type::Project::Item>. Not implemented yet.

L<https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#list-items-for-an-organization-project-view>

=item * projects/list-view-items-for-user

C<GET /users/{username}/projectsV2/{project_number}/views/{view_number}/items>.
List items for a user project view, with the view's saved filter
applied. It takes an optional C<fields>, the IDs of the fields to
include, and returns a paged list of L<Ghojo::Type::Project::Item>.
Not implemented yet.

L<https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#list-items-for-a-user-project-view>

=item * projects/update-item-for-org

C<PATCH /orgs/{org}/projectsV2/{project_number}/items/{item_id}>.
Update project item for organization. It takes C<fields>, an array of
hashes that each have a field's C<id> and its new C<value> (C<undef>
to clear it); only text, number, date, single select and iteration
fields can change. It returns the updated
L<Ghojo::Type::Project::Item>. Not implemented yet.

L<https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#update-project-item-for-organization>

=item * projects/update-item-for-user

C<PATCH /users/{username}/projectsV2/{project_number}/items/{item_id}>.
Update project item for user. It takes C<fields>, an array of hashes
that each have a field's C<id> and its new C<value> (C<undef> to clear
it); only text, number, date, single select and iteration fields can
change. It returns the updated L<Ghojo::Type::Project::Item>. Not
implemented yet.

L<https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#update-project-item-for-user>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<projects> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
