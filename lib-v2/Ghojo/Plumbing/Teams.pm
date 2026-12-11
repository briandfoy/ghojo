package Ghojo::Plumbing::Teams;
use v5.40;

my %Endpoints = (
	'teams/add-member-legacy' => {
		method      => 'PUT',
		path        => '/teams/{team_id}/members/{username}',
		parameters  => [
			{ name => 'team_id',  in => 'path', type => 'integer', required => true },
			{ name => 'username', in => 'path', type => 'string',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Add team member (Legacy)',
		docs        => 'https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#add-team-member-legacy',
		},
	'teams/add-or-update-membership-for-user-in-org' => {
		method      => 'PUT',
		path        => '/orgs/{org}/teams/{team_slug}/memberships/{username}',
		parameters  => [
			{ name => 'org',       in => 'path', type => 'string', required => true  },
			{ name => 'team_slug', in => 'path', type => 'string', required => true  },
			{ name => 'username',  in => 'path', type => 'string', required => true  },
			{ name => 'role',      in => 'body', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team::Membership',
		scopes      => [],
		summary     => 'Add or update team membership for a user',
		docs        => 'https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#add-or-update-team-membership-for-a-user',
		},
	'teams/add-or-update-membership-for-user-legacy' => {
		method      => 'PUT',
		path        => '/teams/{team_id}/memberships/{username}',
		parameters  => [
			{ name => 'team_id',  in => 'path', type => 'integer', required => true  },
			{ name => 'username', in => 'path', type => 'string',  required => true  },
			{ name => 'role',     in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team::Membership',
		scopes      => [],
		summary     => 'Add or update team membership for a user (Legacy)',
		docs        => 'https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#add-or-update-team-membership-for-a-user-legacy',
		},
	'teams/add-or-update-repo-permissions-in-org' => {
		method      => 'PUT',
		path        => '/orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}',
		parameters  => [
			{ name => 'org',        in => 'path', type => 'string', required => true  },
			{ name => 'team_slug',  in => 'path', type => 'string', required => true  },
			{ name => 'owner',      in => 'path', type => 'string', required => true  },
			{ name => 'repo',       in => 'path', type => 'string', required => true  },
			{ name => 'permission', in => 'body', type => 'string', required => false },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Add or update team repository permissions',
		docs        => 'https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#add-or-update-team-repository-permissions',
		},
	'teams/add-or-update-repo-permissions-legacy' => {
		method      => 'PUT',
		path        => '/teams/{team_id}/repos/{owner}/{repo}',
		parameters  => [
			{ name => 'team_id',    in => 'path', type => 'integer', required => true  },
			{ name => 'owner',      in => 'path', type => 'string',  required => true  },
			{ name => 'repo',       in => 'path', type => 'string',  required => true  },
			{ name => 'permission', in => 'body', type => 'string',  required => false },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Add or update team repository permissions (Legacy)',
		docs        => 'https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#add-or-update-team-repository-permissions-legacy',
		},
	'teams/check-permissions-for-repo-in-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}',
		stub        => true,
		parameters  => [
			{ name => 'org',       in => 'path', type => 'string', required => true },
			{ name => 'team_slug', in => 'path', type => 'string', required => true },
			{ name => 'owner',     in => 'path', type => 'string', required => true },
			{ name => 'repo',      in => 'path', type => 'string', required => true },
			],
		success     => [ 200, 204, 404 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 204 => [], 404 => [] },
		returns     => 'boolean',
		scopes      => [],
		private_scopes => [ 'repo', 'admin:org' ],
		accept      => [ 'application/vnd.github.v3.repository+json' ],
		summary     => 'Check team permissions for a repository',
		docs        => 'https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#check-team-permissions-for-a-repository',
		},
	'teams/check-permissions-for-repo-legacy' => {
		method      => 'GET',
		path        => '/teams/{team_id}/repos/{owner}/{repo}',
		stub        => true,
		parameters  => [
			{ name => 'team_id', in => 'path', type => 'integer', required => true },
			{ name => 'owner',   in => 'path', type => 'string',  required => true },
			{ name => 'repo',    in => 'path', type => 'string',  required => true },
			],
		success     => [ 200, 204, 404 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 204 => [], 404 => [] },
		returns     => 'boolean',
		scopes      => [],
		summary     => 'Check team permissions for a repository (Legacy)',
		docs        => 'https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#check-team-permissions-for-a-repository-legacy',
		},
	'teams/create' => {
		method      => 'POST',
		path        => '/orgs/{org}/teams',
		parameters  => [
			{ name => 'org',                  in => 'path', type => 'string',  required => true  },
			{ name => 'name',                 in => 'body', type => 'string',  required => true  },
			{ name => 'description',          in => 'body', type => 'string',  required => false },
			{ name => 'maintainers',          in => 'body', type => 'array',   required => false },
			{ name => 'repo_names',           in => 'body', type => 'array',   required => false },
			{ name => 'privacy',              in => 'body', type => 'string',  required => false },
			{ name => 'notification_setting', in => 'body', type => 'string',  required => false },
			{ name => 'parent_team_id',       in => 'body', type => 'integer', required => false },
			{ name => 'parent_team_slug',     in => 'body', type => 'string',  required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team',
		scopes      => [],
		summary     => 'Create a team',
		docs        => 'https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#create-a-team',
		},
	'teams/delete-in-org' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/teams/{team_slug}',
		parameters  => [
			{ name => 'org',       in => 'path', type => 'string', required => true },
			{ name => 'team_slug', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a team',
		docs        => 'https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#delete-a-team',
		},
	'teams/delete-legacy' => {
		method      => 'DELETE',
		path        => '/teams/{team_id}',
		parameters  => [
			{ name => 'team_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a team (Legacy)',
		docs        => 'https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#delete-a-team-legacy',
		},
	'teams/get-by-name' => {
		method      => 'GET',
		path        => '/orgs/{org}/teams/{team_slug}',
		stub        => true,
		parameters  => [
			{ name => 'org',       in => 'path', type => 'string', required => true },
			{ name => 'team_slug', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team',
		scopes      => [],
		summary     => 'Get a team by name',
		docs        => 'https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#get-a-team-by-name',
		},
	'teams/get-legacy' => {
		method      => 'GET',
		path        => '/teams/{team_id}',
		stub        => true,
		parameters  => [
			{ name => 'team_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team',
		scopes      => [],
		summary     => 'Get a team (Legacy)',
		docs        => 'https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#get-a-team-legacy',
		},
	'teams/get-member-legacy' => {
		method      => 'GET',
		path        => '/teams/{team_id}/members/{username}',
		stub        => true,
		parameters  => [
			{ name => 'team_id',  in => 'path', type => 'integer', required => true },
			{ name => 'username', in => 'path', type => 'string',  required => true },
			],
		success     => [ 204, 404 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 404 => [] },
		returns     => 'boolean',
		scopes      => [],
		summary     => 'Get team member (Legacy)',
		docs        => 'https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#get-team-member-legacy',
		},
	'teams/get-membership-for-user-in-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/teams/{team_slug}/memberships/{username}',
		stub        => true,
		parameters  => [
			{ name => 'org',       in => 'path', type => 'string', required => true },
			{ name => 'team_slug', in => 'path', type => 'string', required => true },
			{ name => 'username',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team::Membership',
		scopes      => [],
		summary     => 'Get team membership for a user',
		docs        => 'https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#get-team-membership-for-a-user',
		},
	'teams/get-membership-for-user-legacy' => {
		method      => 'GET',
		path        => '/teams/{team_id}/memberships/{username}',
		stub        => true,
		parameters  => [
			{ name => 'team_id',  in => 'path', type => 'integer', required => true },
			{ name => 'username', in => 'path', type => 'string',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team::Membership',
		scopes      => [],
		summary     => 'Get team membership for a user (Legacy)',
		docs        => 'https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#get-team-membership-for-a-user-legacy',
		},
	'teams/list' => {
		method      => 'GET',
		path        => '/orgs/{org}/teams',
		stub        => true,
		parameters  => [
			{ name => 'org',       in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			{ name => 'team_type', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team',
		scopes      => [],
		summary     => 'List teams',
		docs        => 'https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#list-teams',
		},
	'teams/list-child-in-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/teams/{team_slug}/teams',
		stub        => true,
		parameters  => [
			{ name => 'org',       in => 'path',  type => 'string',  required => true  },
			{ name => 'team_slug', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team',
		scopes      => [],
		summary     => 'List child teams',
		docs        => 'https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#list-child-teams',
		},
	'teams/list-child-legacy' => {
		method      => 'GET',
		path        => '/teams/{team_id}/teams',
		stub        => true,
		parameters  => [
			{ name => 'team_id',  in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team',
		scopes      => [],
		summary     => 'List child teams (Legacy)',
		docs        => 'https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#list-child-teams-legacy',
		},
	'teams/list-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/teams',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Organization::Team',
		scopes      => [ 'user', 'repo', 'read:org' ],
		summary     => 'List teams for the authenticated user',
		docs        => 'https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#list-teams-for-the-authenticated-user',
		},
	'teams/list-members-in-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/teams/{team_slug}/members',
		stub        => true,
		parameters  => [
			{ name => 'org',       in => 'path',  type => 'string',  required => true  },
			{ name => 'team_slug', in => 'path',  type => 'string',  required => true  },
			{ name => 'role',      in => 'query', type => 'string',  required => false },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team::Member',
		scopes      => [],
		summary     => 'List team members',
		docs        => 'https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#list-team-members',
		},
	'teams/list-members-legacy' => {
		method      => 'GET',
		path        => '/teams/{team_id}/members',
		stub        => true,
		parameters  => [
			{ name => 'team_id',  in => 'path',  type => 'integer', required => true  },
			{ name => 'role',     in => 'query', type => 'string',  required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team::Member',
		scopes      => [],
		summary     => 'List team members (Legacy)',
		docs        => 'https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#list-team-members-legacy',
		},
	'teams/list-pending-invitations-in-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/teams/{team_slug}/invitations',
		stub        => true,
		parameters  => [
			{ name => 'org',       in => 'path',  type => 'string',  required => true  },
			{ name => 'team_slug', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Invitation',
		scopes      => [],
		summary     => 'List pending team invitations',
		docs        => 'https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#list-pending-team-invitations',
		},
	'teams/list-pending-invitations-legacy' => {
		method      => 'GET',
		path        => '/teams/{team_id}/invitations',
		stub        => true,
		parameters  => [
			{ name => 'team_id',  in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Invitation',
		scopes      => [],
		summary     => 'List pending team invitations (Legacy)',
		docs        => 'https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#list-pending-team-invitations-legacy',
		},
	'teams/list-repos-in-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/teams/{team_slug}/repos',
		stub        => true,
		parameters  => [
			{ name => 'org',       in => 'path',  type => 'string',  required => true  },
			{ name => 'team_slug', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [ 'read:org', 'repo' ],
		summary     => 'List team repositories',
		docs        => 'https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#list-team-repositories',
		},
	'teams/list-repos-legacy' => {
		method      => 'GET',
		path        => '/teams/{team_id}/repos',
		stub        => true,
		parameters  => [
			{ name => 'team_id',  in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'List team repositories (Legacy)',
		docs        => 'https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#list-team-repositories-legacy',
		},
	'teams/remove-member-legacy' => {
		method      => 'DELETE',
		path        => '/teams/{team_id}/members/{username}',
		parameters  => [
			{ name => 'team_id',  in => 'path', type => 'integer', required => true },
			{ name => 'username', in => 'path', type => 'string',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Remove team member (Legacy)',
		docs        => 'https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#remove-team-member-legacy',
		},
	'teams/remove-membership-for-user-in-org' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/teams/{team_slug}/memberships/{username}',
		parameters  => [
			{ name => 'org',       in => 'path', type => 'string', required => true },
			{ name => 'team_slug', in => 'path', type => 'string', required => true },
			{ name => 'username',  in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Remove team membership for a user',
		docs        => 'https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#remove-team-membership-for-a-user',
		},
	'teams/remove-membership-for-user-legacy' => {
		method      => 'DELETE',
		path        => '/teams/{team_id}/memberships/{username}',
		parameters  => [
			{ name => 'team_id',  in => 'path', type => 'integer', required => true },
			{ name => 'username', in => 'path', type => 'string',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Remove team membership for a user (Legacy)',
		docs        => 'https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#remove-team-membership-for-a-user-legacy',
		},
	'teams/remove-repo-in-org' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}',
		parameters  => [
			{ name => 'org',       in => 'path', type => 'string', required => true },
			{ name => 'team_slug', in => 'path', type => 'string', required => true },
			{ name => 'owner',     in => 'path', type => 'string', required => true },
			{ name => 'repo',      in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Remove a repository from a team',
		docs        => 'https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#remove-a-repository-from-a-team',
		},
	'teams/remove-repo-legacy' => {
		method      => 'DELETE',
		path        => '/teams/{team_id}/repos/{owner}/{repo}',
		parameters  => [
			{ name => 'team_id', in => 'path', type => 'integer', required => true },
			{ name => 'owner',   in => 'path', type => 'string',  required => true },
			{ name => 'repo',    in => 'path', type => 'string',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Remove a repository from a team (Legacy)',
		docs        => 'https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#remove-a-repository-from-a-team-legacy',
		},
	'teams/update-in-org' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/teams/{team_slug}',
		parameters  => [
			{ name => 'org',                  in => 'path', type => 'string',  required => true  },
			{ name => 'team_slug',            in => 'path', type => 'string',  required => true  },
			{ name => 'name',                 in => 'body', type => 'string',  required => false },
			{ name => 'description',          in => 'body', type => 'string',  required => false },
			{ name => 'privacy',              in => 'body', type => 'string',  required => false },
			{ name => 'notification_setting', in => 'body', type => 'string',  required => false },
			{ name => 'permission',           in => 'body', type => 'string',  required => false },
			{ name => 'parent_team_id',       in => 'body', type => 'integer', required => false },
			{ name => 'parent_team_slug',     in => 'body', type => 'string',  required => false },
			],
		success     => [ 200, 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team',
		scopes      => [],
		summary     => 'Update a team',
		docs        => 'https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#update-a-team',
		},
	'teams/update-legacy' => {
		method      => 'PATCH',
		path        => '/teams/{team_id}',
		parameters  => [
			{ name => 'team_id',              in => 'path', type => 'integer', required => true  },
			{ name => 'name',                 in => 'body', type => 'string',  required => true  },
			{ name => 'description',          in => 'body', type => 'string',  required => false },
			{ name => 'privacy',              in => 'body', type => 'string',  required => false },
			{ name => 'notification_setting', in => 'body', type => 'string',  required => false },
			{ name => 'permission',           in => 'body', type => 'string',  required => false },
			{ name => 'parent_team_id',       in => 'body', type => 'integer', required => false },
			{ name => 'parent_team_slug',     in => 'body', type => 'string',  required => false },
			],
		success     => [ 200, 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team',
		scopes      => [],
		summary     => 'Update a team (Legacy)',
		docs        => 'https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#update-a-team-legacy',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Teams - the team operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Teams;

	my $endpoint = Ghojo::Plumbing::Teams->endpoints->{'teams/list'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /orgs/{org}/teams

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<teams/>: an organization's teams, their members and membership
invitations, the repositories each team can reach, and nested child
teams. It also has the older C</teams/{team_id}> routes that GitHub is
closing down, and the list of the token user's teams.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</orgs/{org}/teams>.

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

=item * private_scopes

An array reference of the classic token scopes a call needs as well
when the repository is private. Only the entries that need more for a
private repository have it.

=item * accept

An array reference of the media types a request can name in its
C<Accept> header to change what GitHub sends back. Only the entries
that have such media types have it. Ghojo doesn't send them yet.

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

=item * teams/add-member-legacy

C<PUT /teams/{team_id}/members/{username}>. Add an organization member
to a team. It requires the C<team_id> and the C<username>. GitHub is
closing this route down; C<teams/add-or-update-membership-for-user-in-org>
replaces it. This response returns no message body.

L<https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#add-team-member-legacy>

=item * teams/add-or-update-membership-for-user-in-org

C<PUT /orgs/{org}/teams/{team_slug}/memberships/{username}>. Add a user
to a team, or change their C<role> (C<member> or C<maintainer>) if they
are already on it. It requires the C<org>, the C<team_slug> and the
C<username>, and optionally takes the C<role>. A user outside the
organization gets an invitation, and the membership is pending until
they accept. A success holds the membership as a
L<Ghojo::Type::Organization::Team::Membership>.

L<https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#add-or-update-team-membership-for-a-user>

=item * teams/add-or-update-membership-for-user-legacy

C<PUT /teams/{team_id}/memberships/{username}>. Add a user to a team by
the team's C<team_id>, or change their C<role> (C<member> or
C<maintainer>). It requires the C<team_id> and the C<username>, and
optionally takes the C<role>. GitHub is closing this route down;
C<teams/add-or-update-membership-for-user-in-org> replaces it. A
success holds the membership as a
L<Ghojo::Type::Organization::Team::Membership>.

L<https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#add-or-update-team-membership-for-a-user-legacy>

=item * teams/add-or-update-repo-permissions-in-org

C<PUT /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}>. Give a team
access to a repository, or change its access. It requires the C<org>,
the C<team_slug>, and the repository's C<owner> and C<repo>, and
optionally takes a C<permission> (C<pull>, C<triage>, C<moderate>,
C<push>, C<maintain>, C<admin>, or a custom role's name); without one,
the team gets its own default permission. This response returns no
message body.

L<https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#add-or-update-team-repository-permissions>

=item * teams/add-or-update-repo-permissions-legacy

C<PUT /teams/{team_id}/repos/{owner}/{repo}>. Give a team, by its
C<team_id>, access to a repository. It requires the C<team_id>, and the
repository's C<owner> and C<repo>, and optionally takes a
C<permission> (C<pull>, C<moderate>, C<push> or C<admin>). GitHub is
closing this route down; C<teams/add-or-update-repo-permissions-in-org>
replaces it. This response returns no message body.

L<https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#add-or-update-team-repository-permissions-legacy>

=item * teams/check-permissions-for-repo-in-org

C<GET /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}>. Check
whether a team has any permission on a repository, including through a
parent team. It returns true if it does and false if it doesn't.
This response returns no message body. A request that accepts
C<application/vnd.github.v3.repository+json> gets the repository
instead, with the permissions the team has on it. Not implemented yet.

L<https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#check-team-permissions-for-a-repository>

=item * teams/check-permissions-for-repo-legacy

C<GET /teams/{team_id}/repos/{owner}/{repo}>. Check whether a team, by
its C<team_id>, has any permission on a repository. GitHub is closing
this route down; C<teams/check-permissions-for-repo-in-org> replaces
it. It returns true if it does and false if it doesn't.
This response returns no message body. Not implemented yet.

L<https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#check-team-permissions-for-a-repository-legacy>

=item * teams/create

C<POST /orgs/{org}/teams>. Create a team in the organization. It
requires the C<org> and the team's C<name>, and optionally takes its
C<description>, C<maintainers>, C<repo_names>, C<privacy> (C<secret> or
C<closed>), C<notification_setting>, and a parent team as
C<parent_team_id> or C<parent_team_slug>. The token user becomes a
maintainer of the new team. A success holds the new team as a
L<Ghojo::Type::Organization::Team>.

L<https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#create-a-team>

=item * teams/delete-in-org

C<DELETE /orgs/{org}/teams/{team_slug}>. Delete a team, and its child
teams too when the token user is an organization owner. It requires
the C<org> and the C<team_slug>. This response returns no message
body.

L<https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#delete-a-team>

=item * teams/delete-legacy

C<DELETE /teams/{team_id}>. Delete a team by its C<team_id>, which it
requires. GitHub is closing this route down; C<teams/delete-in-org>
replaces it. This response returns no message body.

L<https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#delete-a-team-legacy>

=item * teams/get-by-name

C<GET /orgs/{org}/teams/{team_slug}>. Get a team by its slug. It
returns a L<Ghojo::Type::Organization::Team>. Not implemented yet.

L<https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#get-a-team-by-name>

=item * teams/get-legacy

C<GET /teams/{team_id}>. Get a team by its C<team_id>. GitHub is
closing this route down; C<teams/get-by-name> replaces it. It returns
a L<Ghojo::Type::Organization::Team>. Not implemented yet.

L<https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#get-a-team-legacy>

=item * teams/get-member-legacy

C<GET /teams/{team_id}/members/{username}>. Check whether a user is a
member of a team. GitHub is closing this route down;
C<teams/get-membership-for-user-in-org> replaces it. It returns true
if the user is a member and false if not.
This response returns no message body. Not implemented yet.

L<https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#get-team-member-legacy>

=item * teams/get-membership-for-user-in-org

C<GET /orgs/{org}/teams/{team_slug}/memberships/{username}>. Get a
user's membership in a team. It returns a
L<Ghojo::Type::Organization::Team::Membership> with the membership's
state and the user's role. Not implemented yet.

L<https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#get-team-membership-for-a-user>

=item * teams/get-membership-for-user-legacy

C<GET /teams/{team_id}/memberships/{username}>. Get a user's membership
in a team by the team's C<team_id>. GitHub is closing this route down;
C<teams/get-membership-for-user-in-org> replaces it. It returns a
L<Ghojo::Type::Organization::Team::Membership>. Not implemented yet.

L<https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#get-team-membership-for-a-user-legacy>

=item * teams/list

C<GET /orgs/{org}/teams>. List the organization's teams that the token
user can see, optionally only those of a C<team_type> (C<all>,
C<enterprise> or C<organization>). It returns a paged list of
L<Ghojo::Type::Organization::Team>. Not implemented yet.

L<https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#list-teams>

=item * teams/list-child-in-org

C<GET /orgs/{org}/teams/{team_slug}/teams>. List a team's child teams.
It returns a paged list of L<Ghojo::Type::Organization::Team>. Not
implemented yet.

L<https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#list-child-teams>

=item * teams/list-child-legacy

C<GET /teams/{team_id}/teams>. List a team's child teams by its
C<team_id>. GitHub is closing this route down;
C<teams/list-child-in-org> replaces it. It returns a paged list of
L<Ghojo::Type::Organization::Team>. Not implemented yet.

L<https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#list-child-teams-legacy>

=item * teams/list-for-authenticated-user

C<GET /user/teams>. List the token user's teams across all of their
organizations. It returns a paged list of
L<Ghojo::Type::Organization::Team>. Not implemented yet.

L<https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#list-teams-for-the-authenticated-user>

=item * teams/list-members-in-org

C<GET /orgs/{org}/teams/{team_slug}/members>. List a team's members,
including the members of its child teams, optionally only those with a
C<role> (C<member>, C<maintainer> or C<all>). It returns a paged list
of L<Ghojo::Type::Organization::Team::Member>. Not implemented yet.

L<https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#list-team-members>

=item * teams/list-members-legacy

C<GET /teams/{team_id}/members>. List a team's members by its
C<team_id>, optionally only those with a C<role>. GitHub is closing
this route down; C<teams/list-members-in-org> replaces it. It returns a
paged list of L<Ghojo::Type::Organization::Team::Member>. Not
implemented yet.

L<https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#list-team-members-legacy>

=item * teams/list-pending-invitations-in-org

C<GET /orgs/{org}/teams/{team_slug}/invitations>. List a team's pending
invitations. It returns a paged list of
L<Ghojo::Type::Organization::Invitation>. Not implemented yet.

L<https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#list-pending-team-invitations>

=item * teams/list-pending-invitations-legacy

C<GET /teams/{team_id}/invitations>. List a team's pending invitations
by its C<team_id>. GitHub is closing this route down;
C<teams/list-pending-invitations-in-org> replaces it. It returns a
paged list of L<Ghojo::Type::Organization::Invitation>. Not implemented
yet.

L<https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#list-pending-team-invitations-legacy>

=item * teams/list-repos-in-org

C<GET /orgs/{org}/teams/{team_slug}/repos>. List the team's
repositories that the token user can see. It returns a paged list of
L<Ghojo::Type::Repository>. Not implemented yet.

L<https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#list-team-repositories>

=item * teams/list-repos-legacy

C<GET /teams/{team_id}/repos>. List a team's repositories by its
C<team_id>. GitHub is closing this route down;
C<teams/list-repos-in-org> replaces it. It returns a paged list of
L<Ghojo::Type::Repository>. Not implemented yet.

L<https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#list-team-repositories-legacy>

=item * teams/remove-member-legacy

C<DELETE /teams/{team_id}/members/{username}>. Remove a user from a
team. It requires the C<team_id> and the C<username>. GitHub is
closing this route down; C<teams/remove-membership-for-user-in-org>
replaces it. This response returns no message body.

L<https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#remove-team-member-legacy>

=item * teams/remove-membership-for-user-in-org

C<DELETE /orgs/{org}/teams/{team_slug}/memberships/{username}>. Remove
a user from a team, whether their membership is active or pending. It
requires the C<org>, the C<team_slug> and the C<username>. This
response returns no message body.

L<https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#remove-team-membership-for-a-user>

=item * teams/remove-membership-for-user-legacy

C<DELETE /teams/{team_id}/memberships/{username}>. Remove a user from a
team by the team's C<team_id>. It requires the C<team_id> and the
C<username>. GitHub is closing this route down;
C<teams/remove-membership-for-user-in-org> replaces it. This response
returns no message body.

L<https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#remove-team-membership-for-a-user-legacy>

=item * teams/remove-repo-in-org

C<DELETE /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}>. Remove a
repository from a team; the repository itself stays. It requires the
C<org>, the C<team_slug>, and the repository's C<owner> and C<repo>.
This response returns no message body.

L<https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#remove-a-repository-from-a-team>

=item * teams/remove-repo-legacy

C<DELETE /teams/{team_id}/repos/{owner}/{repo}>. Remove a repository
from a team by the team's C<team_id>; the repository itself stays. It
requires the C<team_id>, and the repository's C<owner> and C<repo>.
GitHub is closing this route down; C<teams/remove-repo-in-org>
replaces it. This response returns no message body.

L<https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#remove-a-repository-from-a-team-legacy>

=item * teams/update-in-org

C<PATCH /orgs/{org}/teams/{team_slug}>. Update any of a team's C<name>,
C<description>, C<privacy>, C<notification_setting>, C<permission>,
and parent team (C<parent_team_id> or C<parent_team_slug>). It
requires the C<org> and the C<team_slug>; every other value is
optional, and a value left out stays as it is. It returns the updated
L<Ghojo::Type::Organization::Team>.

L<https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#update-a-team>

=item * teams/update-legacy

C<PATCH /teams/{team_id}>. Update a team by its C<team_id>. It
requires the C<team_id> and the team's C<name>, and optionally takes
its C<description>, C<privacy>,
C<notification_setting>, C<permission>, and parent team
(C<parent_team_id> or C<parent_team_slug>). GitHub is closing this
route down; C<teams/update-in-org> replaces it. It returns the updated
L<Ghojo::Type::Organization::Team>.

L<https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#update-a-team-legacy>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<teams> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
