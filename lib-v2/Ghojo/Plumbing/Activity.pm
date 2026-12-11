package Ghojo::Plumbing::Activity;
use v5.40;

my %Endpoints = (
	'activity/check-repo-is-starred-by-authenticated-user' => {
		method      => 'GET',
		path        => '/user/starred/{owner}/{repo}',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 204, 304, 404 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [], 404 => [ 'application/json' ] },
		returns     => 'boolean',
		scopes      => [],
		summary     => 'Check if a repository is starred by the authenticated user',
		docs        => 'https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#check-if-a-repository-is-starred-by-the-authenticated-user',
		},
	'activity/delete-repo-subscription' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/subscription',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a repository subscription',
		docs        => 'https://docs.github.com/rest/activity/watching?apiVersion=2026-03-10#delete-a-repository-subscription',
		},
	'activity/delete-thread-subscription' => {
		method      => 'DELETE',
		path        => '/notifications/threads/{thread_id}/subscription',
		parameters  => [
			{ name => 'thread_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a thread subscription',
		docs        => 'https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#delete-a-thread-subscription',
		},
	'activity/get-feeds' => {
		method      => 'GET',
		path        => '/feeds',
		stub        => true,
		parameters  => [],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Feed',
		scopes      => [],
		summary     => 'Get feeds',
		docs        => 'https://docs.github.com/rest/activity/feeds?apiVersion=2026-03-10#get-feeds',
		},
	'activity/get-repo-subscription' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/subscription',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Subscription',
		scopes      => [],
		summary     => 'Get a repository subscription',
		docs        => 'https://docs.github.com/rest/activity/watching?apiVersion=2026-03-10#get-a-repository-subscription',
		},
	'activity/get-stargazer-count-for-repo' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/stargazers/count',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::StargazerCount',
		scopes      => [],
		summary     => 'Get stargazer count',
		docs        => 'https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#get-stargazer-count',
		},
	'activity/get-stargazer-history-for-repo' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/stargazers/history',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::StargazerHistory',
		scopes      => [],
		summary     => 'Get repository star history',
		docs        => 'https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#get-repository-star-history',
		},
	'activity/get-thread' => {
		method      => 'GET',
		path        => '/notifications/threads/{thread_id}',
		stub        => true,
		parameters  => [
			{ name => 'thread_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User::Notification',
		scopes      => [],
		summary     => 'Get a thread',
		docs        => 'https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#get-a-thread',
		},
	'activity/get-thread-subscription-for-authenticated-user' => {
		method      => 'GET',
		path        => '/notifications/threads/{thread_id}/subscription',
		stub        => true,
		parameters  => [
			{ name => 'thread_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User::Notification::Subscription',
		scopes      => [],
		summary     => 'Get a thread subscription for the authenticated user',
		docs        => 'https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#get-a-thread-subscription-for-the-authenticated-user',
		},
	'activity/list-events-for-authenticated-user' => {
		method      => 'GET',
		path        => '/users/{username}/events',
		stub        => true,
		parameters  => [
			{ name => 'username', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Event',
		scopes      => [],
		summary     => 'List events for the authenticated user',
		docs        => 'https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-events-for-the-authenticated-user',
		},
	'activity/list-notifications-for-authenticated-user' => {
		method      => 'GET',
		path        => '/notifications',
		stub        => true,
		parameters  => [
			{ name => 'all',           in => 'query', type => 'boolean', required => false },
			{ name => 'is_done',       in => 'query', type => 'boolean', required => false },
			{ name => 'participating', in => 'query', type => 'boolean', required => false },
			{ name => 'since',         in => 'query', type => 'string',  required => false },
			{ name => 'before',        in => 'query', type => 'string',  required => false },
			{ name => 'page',          in => 'query', type => 'integer', required => false },
			{ name => 'per_page',      in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User::Notification',
		scopes      => [],
		summary     => 'List notifications for the authenticated user',
		docs        => 'https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#list-notifications-for-the-authenticated-user',
		},
	'activity/list-org-events-for-authenticated-user' => {
		method      => 'GET',
		path        => '/users/{username}/events/orgs/{org}',
		stub        => true,
		parameters  => [
			{ name => 'username', in => 'path',  type => 'string',  required => true  },
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Event',
		scopes      => [],
		summary     => 'List organization events for the authenticated user',
		docs        => 'https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-organization-events-for-the-authenticated-user',
		},
	'activity/list-public-events' => {
		method      => 'GET',
		path        => '/events',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Event',
		scopes      => [],
		summary     => 'List public events',
		docs        => 'https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-public-events',
		},
	'activity/list-public-events-for-repo-network' => {
		method      => 'GET',
		path        => '/networks/{owner}/{repo}/events',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Event',
		scopes      => [],
		summary     => 'List public events for a network of repositories',
		docs        => 'https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-public-events-for-a-network-of-repositories',
		},
	'activity/list-public-events-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/events/public',
		stub        => true,
		parameters  => [
			{ name => 'username', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Event',
		scopes      => [],
		summary     => 'List public events for a user',
		docs        => 'https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-public-events-for-a-user',
		},
	'activity/list-public-org-events' => {
		method      => 'GET',
		path        => '/orgs/{org}/events',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Event',
		scopes      => [],
		summary     => 'List public organization events',
		docs        => 'https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-public-organization-events',
		},
	'activity/list-received-events-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/received_events',
		stub        => true,
		parameters  => [
			{ name => 'username', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Event',
		scopes      => [],
		summary     => 'List events received by the authenticated user',
		docs        => 'https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-events-received-by-the-authenticated-user',
		},
	'activity/list-received-public-events-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/received_events/public',
		stub        => true,
		parameters  => [
			{ name => 'username', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Event',
		scopes      => [],
		summary     => 'List public events received by a user',
		docs        => 'https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-public-events-received-by-a-user',
		},
	'activity/list-repo-events' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/events',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Event',
		scopes      => [],
		summary     => 'List repository events',
		docs        => 'https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-repository-events',
		},
	'activity/list-repo-notifications-for-authenticated-user' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/notifications',
		stub        => true,
		parameters  => [
			{ name => 'owner',         in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',          in => 'path',  type => 'string',  required => true  },
			{ name => 'all',           in => 'query', type => 'boolean', required => false },
			{ name => 'is_done',       in => 'query', type => 'boolean', required => false },
			{ name => 'participating', in => 'query', type => 'boolean', required => false },
			{ name => 'since',         in => 'query', type => 'string',  required => false },
			{ name => 'before',        in => 'query', type => 'string',  required => false },
			{ name => 'per_page',      in => 'query', type => 'integer', required => false },
			{ name => 'page',          in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User::Notification',
		scopes      => [],
		summary     => 'List repository notifications for the authenticated user',
		docs        => 'https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#list-repository-notifications-for-the-authenticated-user',
		},
	'activity/list-repos-starred-by-authenticated-user' => {
		method      => 'GET',
		path        => '/user/starred',
		stub        => true,
		parameters  => [
			{ name => 'sort',      in => 'query', type => 'string',  required => false },
			{ name => 'direction', in => 'query', type => 'string',  required => false },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => {
			200 => [ 'application/json', 'application/vnd.github.v3.star+json' ],
			304 => [],
			},
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		accept      => [ 'application/vnd.github.v3.star+json' ],
		summary     => 'List repositories starred by the authenticated user',
		docs        => 'https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#list-repositories-starred-by-the-authenticated-user',
		},
	'activity/list-repos-starred-by-user' => {
		method      => 'GET',
		path        => '/users/{username}/starred',
		stub        => true,
		parameters  => [
			{ name => 'username',  in => 'path',  type => 'string',  required => true  },
			{ name => 'sort',      in => 'query', type => 'string',  required => false },
			{ name => 'direction', in => 'query', type => 'string',  required => false },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'List repositories starred by a user',
		docs        => 'https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#list-repositories-starred-by-a-user',
		},
	'activity/list-repos-watched-by-user' => {
		method      => 'GET',
		path        => '/users/{username}/subscriptions',
		stub        => true,
		parameters  => [
			{ name => 'username', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'List repositories watched by a user',
		docs        => 'https://docs.github.com/rest/activity/watching?apiVersion=2026-03-10#list-repositories-watched-by-a-user',
		},
	'activity/list-stargazers-for-repo' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/stargazers',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'List stargazers',
		docs        => 'https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#list-stargazers',
		},
	'activity/list-watched-repos-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/subscriptions',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'List repositories watched by the authenticated user',
		docs        => 'https://docs.github.com/rest/activity/watching?apiVersion=2026-03-10#list-repositories-watched-by-the-authenticated-user',
		},
	'activity/list-watchers-for-repo' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/subscribers',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'List watchers',
		docs        => 'https://docs.github.com/rest/activity/watching?apiVersion=2026-03-10#list-watchers',
		},
	'activity/mark-notifications-as-read' => {
		method      => 'PUT',
		path        => '/notifications',
		parameters  => [
			{ name => 'last_read_at', in => 'body', type => 'string',  required => false },
			{ name => 'read',         in => 'body', type => 'boolean', required => false },
			],
		success     => [ 202, 205, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 202 => [ 'application/json' ], 205 => [], 304 => [] },
		returns     => 'Ghojo::Type::User::Notification::MarkAsReadResult',
		scopes      => [],
		summary     => 'Mark notifications as read',
		docs        => 'https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#mark-notifications-as-read',
		},
	'activity/mark-repo-notifications-as-read' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/notifications',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string', required => true  },
			{ name => 'repo',         in => 'path', type => 'string', required => true  },
			{ name => 'last_read_at', in => 'body', type => 'string', required => false },
			],
		success     => [ 202, 205 ],
		pages       => false,
		list_key    => undef,
		media_types => { 202 => [ 'application/json' ], 205 => [] },
		returns     => 'Ghojo::Type::User::Notification::MarkAsReadResult',
		scopes      => [],
		summary     => 'Mark repository notifications as read',
		docs        => 'https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#mark-repository-notifications-as-read',
		},
	'activity/mark-thread-as-done' => {
		method      => 'DELETE',
		path        => '/notifications/threads/{thread_id}',
		parameters  => [
			{ name => 'thread_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Mark a thread as done',
		docs        => 'https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#mark-a-thread-as-done',
		},
	'activity/mark-thread-as-read' => {
		method      => 'PATCH',
		path        => '/notifications/threads/{thread_id}',
		stub        => true,
		parameters  => [
			{ name => 'thread_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 205, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 205 => [], 304 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Mark a thread as read',
		docs        => 'https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#mark-a-thread-as-read',
		},
	'activity/set-repo-subscription' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/subscription',
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true  },
			{ name => 'repo',       in => 'path', type => 'string',  required => true  },
			{ name => 'subscribed', in => 'body', type => 'boolean', required => false },
			{ name => 'ignored',    in => 'body', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Subscription',
		scopes      => [],
		summary     => 'Set a repository subscription',
		docs        => 'https://docs.github.com/rest/activity/watching?apiVersion=2026-03-10#set-a-repository-subscription',
		},
	'activity/set-thread-subscription' => {
		method      => 'PUT',
		path        => '/notifications/threads/{thread_id}/subscription',
		parameters  => [
			{ name => 'thread_id', in => 'path', type => 'integer', required => true  },
			{ name => 'ignored',   in => 'body', type => 'boolean', required => false },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User::Notification::Subscription',
		scopes      => [],
		summary     => 'Set a thread subscription',
		docs        => 'https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#set-a-thread-subscription',
		},
	'activity/star-repo-for-authenticated-user' => {
		method      => 'PUT',
		path        => '/user/starred/{owner}/{repo}',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Star a repository for the authenticated user',
		docs        => 'https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#star-a-repository-for-the-authenticated-user',
		},
	'activity/unstar-repo-for-authenticated-user' => {
		method      => 'DELETE',
		path        => '/user/starred/{owner}/{repo}',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Unstar a repository for the authenticated user',
		docs        => 'https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#unstar-a-repository-for-the-authenticated-user',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Activity - the activity operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Activity;

	my $endpoint = Ghojo::Plumbing::Activity->endpoints->{'activity/list-public-events'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /events

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<activity/>: the event streams for the public, repositories, networks,
organizations, and users; the token user's notification threads and
their subscriptions; starring; and watching repositories.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</repos/{owner}/{repo}/events>.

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
operation needs. The token needs every listed scope, not just one of
them. It is empty when GitHub names none.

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

=item * activity/check-repo-is-starred-by-authenticated-user

C<GET /user/starred/{owner}/{repo}>. Check if a repository is starred
by the token user. It takes the C<owner> and C<repo>. A success holds
true if the token user starred the repository, and false if not. This
response returns no message body. Not implemented yet.

L<https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#check-if-a-repository-is-starred-by-the-authenticated-user>

=item * activity/delete-repo-subscription

C<DELETE /repos/{owner}/{repo}/subscription>. Stop watching a
repository. It requires the C<owner> and C<repo>. This response
returns no message body.

L<https://docs.github.com/rest/activity/watching?apiVersion=2026-03-10#delete-a-repository-subscription>

=item * activity/delete-thread-subscription

C<DELETE /notifications/threads/{thread_id}/subscription>. Delete the
token user's subscription to a notification thread, which mutes it
until the token user comments or is mentioned. It requires the
C<thread_id>. This response returns no message body. A success may
also be a C<304 Not Modified>, with no body.

L<https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#delete-a-thread-subscription>

=item * activity/get-feeds

C<GET /feeds>. Get feeds: the URLs of the timelines the token user can
see, such as the global public timeline, the token user's own
timelines, and security advisories. It takes no arguments and returns
a L<Ghojo::Type::Feed>. Not implemented yet.

L<https://docs.github.com/rest/activity/feeds?apiVersion=2026-03-10#get-feeds>

=item * activity/get-repo-subscription

C<GET /repos/{owner}/{repo}/subscription>. Get the token user's
subscription to a repository. It takes the C<owner> and C<repo>, and
returns a L<Ghojo::Type::Repository::Subscription>. GitHub answers
Not Found when the token user isn't subscribed. Not implemented yet.

L<https://docs.github.com/rest/activity/watching?apiVersion=2026-03-10#get-a-repository-subscription>

=item * activity/get-stargazer-count-for-repo

C<GET /repos/{owner}/{repo}/stargazers/count>. Get the number of users
who star a repository now. It takes the C<owner> and C<repo>, and
returns a L<Ghojo::Type::Repository::StargazerCount>. Not implemented
yet.

L<https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#get-stargazer-count>

=item * activity/get-stargazer-history-for-repo

C<GET /repos/{owner}/{repo}/stargazers/history>. Get a repository's
stars by week, newest week first, with the stars for each day of the
week. It takes the C<owner> and C<repo>, and the optional C<per_page>
(at most 30) and C<page> (at most 100). It returns a paged list of
L<Ghojo::Type::Repository::StargazerHistory>. Not implemented yet.

L<https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#get-repository-star-history>

=item * activity/get-thread

C<GET /notifications/threads/{thread_id}>. Get a notification thread.
It takes the C<thread_id>, and returns a
L<Ghojo::Type::User::Notification>. Not implemented yet.

L<https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#get-a-thread>

=item * activity/get-thread-subscription-for-authenticated-user

C<GET /notifications/threads/{thread_id}/subscription>. Get the token
user's subscription to a notification thread. It takes the
C<thread_id>, and returns a
L<Ghojo::Type::User::Notification::Subscription>. Not implemented yet.

L<https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#get-a-thread-subscription-for-the-authenticated-user>

=item * activity/list-events-for-authenticated-user

C<GET /users/{username}/events>. List a user's events. When
C<username> is the token user, this includes private events;
otherwise only public ones. It returns a paged list of
L<Ghojo::Type::Event>. Not implemented yet.

L<https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-events-for-the-authenticated-user>

=item * activity/list-notifications-for-authenticated-user

C<GET /notifications>. List notifications for the token user, most
recently updated first. It takes these optional arguments: C<all>, to
include notifications already read; C<is_done>, to get only done
notifications (true) or leave them out (false); C<participating>, to
get only those where the token user takes part or is mentioned; and
C<since> and C<before>, ISO 8601 timestamps that bound when they were
last updated. It returns a paged list of
L<Ghojo::Type::User::Notification>. Not implemented yet.

L<https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#list-notifications-for-the-authenticated-user>

=item * activity/list-org-events-for-authenticated-user

C<GET /users/{username}/events/orgs/{org}>. List the events on the
token user's dashboard for an organization. It takes the C<username>,
which must be the token user, and the C<org>, and returns a paged list
of L<Ghojo::Type::Event>. Not implemented yet.

L<https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-organization-events-for-the-authenticated-user>

=item * activity/list-public-events

C<GET /events>. List public events. It takes the optional C<per_page>
and C<page>, and returns a paged list of L<Ghojo::Type::Event>. Not
implemented yet.

L<https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-public-events>

=item * activity/list-public-events-for-repo-network

C<GET /networks/{owner}/{repo}/events>. List public events for a
network of repositories: the repository and its forks. It takes the
C<owner> and C<repo>, and returns a paged list of
L<Ghojo::Type::Event>. Not implemented yet.

L<https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-public-events-for-a-network-of-repositories>

=item * activity/list-public-events-for-user

C<GET /users/{username}/events/public>. List public events for a user.
It takes the C<username>, and returns a paged list of
L<Ghojo::Type::Event>. Not implemented yet.

L<https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-public-events-for-a-user>

=item * activity/list-public-org-events

C<GET /orgs/{org}/events>. List public organization events. It takes
the C<org>, and returns a paged list of L<Ghojo::Type::Event>. Not
implemented yet.

L<https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-public-organization-events>

=item * activity/list-received-events-for-user

C<GET /users/{username}/received_events>. List the events a user
received by watching repositories and following users. When
C<username> is the token user, this includes private events;
otherwise only public ones. It returns a paged list of
L<Ghojo::Type::Event>. Not implemented yet.

L<https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-events-received-by-the-authenticated-user>

=item * activity/list-received-public-events-for-user

C<GET /users/{username}/received_events/public>. List public events
received by a user. It takes the C<username>, and returns a paged list
of L<Ghojo::Type::Event>. Not implemented yet.

L<https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-public-events-received-by-a-user>

=item * activity/list-repo-events

C<GET /repos/{owner}/{repo}/events>. List repository events. It takes
the C<owner> and C<repo>, and returns a paged list of
L<Ghojo::Type::Event>. Not implemented yet.

L<https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-repository-events>

=item * activity/list-repo-notifications-for-authenticated-user

C<GET /repos/{owner}/{repo}/notifications>. List the token user's
notifications in a repository. It takes the C<owner> and C<repo>, and
the same optional C<all>, C<is_done>, C<participating>, C<since> and
C<before> as C<activity/list-notifications-for-authenticated-user>. It
returns a paged list of L<Ghojo::Type::User::Notification>. Not
implemented yet.

L<https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#list-repository-notifications-for-the-authenticated-user>

=item * activity/list-repos-starred-by-authenticated-user

C<GET /user/starred>. List the repositories the token user starred. It
takes the optional C<sort> (C<created> or C<updated>) and C<direction>
(C<asc> or C<desc>), and returns a paged list of
L<Ghojo::Type::Repository>. A request that accepts
C<application/vnd.github.v3.star+json> gets each repository with the
time it was starred. Not implemented yet.

L<https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#list-repositories-starred-by-the-authenticated-user>

=item * activity/list-repos-starred-by-user

C<GET /users/{username}/starred>. List the repositories a user
starred. It takes the C<username>, and the optional C<sort>
(C<created> or C<updated>) and C<direction> (C<asc> or C<desc>). It
returns a paged list of L<Ghojo::Type::Repository>. Not implemented
yet.

L<https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#list-repositories-starred-by-a-user>

=item * activity/list-repos-watched-by-user

C<GET /users/{username}/subscriptions>. List the repositories a user
watches. It takes the C<username>, and returns a paged list of
L<Ghojo::Type::Repository>. Not implemented yet.

L<https://docs.github.com/rest/activity/watching?apiVersion=2026-03-10#list-repositories-watched-by-a-user>

=item * activity/list-stargazers-for-repo

C<GET /repos/{owner}/{repo}/stargazers>. List the users who starred a
repository. It takes the C<owner> and C<repo>, and returns a paged
list of L<Ghojo::Type::User>. Not implemented yet.

L<https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#list-stargazers>

=item * activity/list-watched-repos-for-authenticated-user

C<GET /user/subscriptions>. List the repositories the token user
watches. It returns a paged list of L<Ghojo::Type::Repository>. Not
implemented yet.

L<https://docs.github.com/rest/activity/watching?apiVersion=2026-03-10#list-repositories-watched-by-the-authenticated-user>

=item * activity/list-watchers-for-repo

C<GET /repos/{owner}/{repo}/subscribers>. List the users watching a
repository. It takes the C<owner> and C<repo>, and returns a paged
list of L<Ghojo::Type::User>. Not implemented yet.

L<https://docs.github.com/rest/activity/watching?apiVersion=2026-03-10#list-watchers>

=item * activity/mark-notifications-as-read

C<PUT /notifications>. Mark the token user's notifications as read,
leaving any updated after the optional C<last_read_at> timestamp. The
optional C<read> says whether to mark them read or unread. Every
argument is optional. When GitHub marks them all at once, the success
holds nothing. When there are too many to mark at once, GitHub marks
them later, and the success holds one
L<Ghojo::Type::User::Notification::MarkAsReadResult> saying so.

L<https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#mark-notifications-as-read>

=item * activity/mark-repo-notifications-as-read

C<PUT /repos/{owner}/{repo}/notifications>. Mark the token user's
notifications in a repository as read, leaving any updated after the
optional C<last_read_at> timestamp. It requires the C<owner> and
C<repo>. When GitHub marks them all at once, the success holds
nothing. When there are too many to mark at once, GitHub marks them
later, and the success holds one
L<Ghojo::Type::User::Notification::MarkAsReadResult> saying so.

L<https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#mark-repository-notifications-as-read>

=item * activity/mark-thread-as-done

C<DELETE /notifications/threads/{thread_id}>. Mark a notification
thread as done. It requires the C<thread_id>. This response returns
no message body.

L<https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#mark-a-thread-as-done>

=item * activity/mark-thread-as-read

C<PATCH /notifications/threads/{thread_id}>. Mark a notification thread
as read. It takes the C<thread_id>. This response returns no message
body. Not implemented yet.

L<https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#mark-a-thread-as-read>

=item * activity/set-repo-subscription

C<PUT /repos/{owner}/{repo}/subscription>. Watch a repository, with
C<subscribed> true, or ignore its notifications, with C<ignored> true.
It requires the C<owner> and C<repo>, and takes the optional
C<subscribed> and C<ignored>. A success holds the token user's new
L<Ghojo::Type::Repository::Subscription>.

L<https://docs.github.com/rest/activity/watching?apiVersion=2026-03-10#set-a-repository-subscription>

=item * activity/set-thread-subscription

C<PUT /notifications/threads/{thread_id}/subscription>. Subscribe the
token user to a notification thread, or, with C<ignored> true, ignore
it until the token user comments or is mentioned. It requires the
C<thread_id>, and takes the optional C<ignored>. A success holds the
token user's new L<Ghojo::Type::User::Notification::Subscription>. A
success may also be a C<304 Not Modified>, with no body.

L<https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#set-a-thread-subscription>

=item * activity/star-repo-for-authenticated-user

C<PUT /user/starred/{owner}/{repo}>. Star a repository for the token
user. It requires the C<owner> and C<repo>. This response returns no
message body. A success may also be a C<304 Not Modified>, with no
body.

L<https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#star-a-repository-for-the-authenticated-user>

=item * activity/unstar-repo-for-authenticated-user

C<DELETE /user/starred/{owner}/{repo}>. Unstar a repository for the
token user. It requires the C<owner> and C<repo>. This response
returns no message body. A success may also be a
C<304 Not Modified>, with no body.

L<https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#unstar-a-repository-for-the-authenticated-user>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<activity> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
