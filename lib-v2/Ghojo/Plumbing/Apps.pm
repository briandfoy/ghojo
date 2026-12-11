package Ghojo::Plumbing::Apps;
use v5.40;

my %Endpoints = (
	'apps/add-repo-to-installation-for-authenticated-user' => {
		method      => 'PUT',
		path        => '/user/installations/{installation_id}/repositories/{repository_id}',
		parameters  => [
			{ name => 'installation_id', in => 'path', type => 'integer', required => true },
			{ name => 'repository_id',   in => 'path', type => 'integer', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Add a repository to an app installation',
		docs        => 'https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#add-a-repository-to-an-app-installation',
		},
	'apps/check-token' => {
		method      => 'POST',
		path        => '/applications/{client_id}/token',
		parameters  => [
			{ name => 'client_id',    in => 'path', type => 'string', required => true },
			{ name => 'access_token', in => 'body', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::App::Authorization',
		scopes      => [],
		summary     => 'Check a token',
		docs        => 'https://docs.github.com/rest/apps/oauth-applications?apiVersion=2026-03-10#check-a-token',
		},
	'apps/create-from-manifest' => {
		method      => 'POST',
		path        => '/app-manifests/{code}/conversions',
		parameters  => [
			{ name => 'code', in => 'path', type => 'string', required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::App::FromManifest',
		scopes      => [],
		summary     => 'Create a GitHub App from a manifest',
		docs        => 'https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#create-a-github-app-from-a-manifest',
		},
	'apps/create-installation-access-token' => {
		method      => 'POST',
		path        => '/app/installations/{installation_id}/access_tokens',
		parameters  => [
			{ name => 'installation_id', in => 'path', type => 'integer', required => true  },
			{ name => 'repositories',    in => 'body', type => 'array',   required => false },
			{ name => 'repository_ids',  in => 'body', type => 'array',   required => false },
			{ name => 'permissions',     in => 'body', type => 'object',  required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::App::Installation::Token',
		scopes      => [],
		summary     => 'Create an installation access token for an app',
		docs        => 'https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#create-an-installation-access-token-for-an-app',
		},
	'apps/delete-authorization' => {
		method      => 'DELETE',
		path        => '/applications/{client_id}/grant',
		parameters  => [
			{ name => 'client_id',    in => 'path', type => 'string', required => true },
			{ name => 'access_token', in => 'body', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete an app authorization',
		docs        => 'https://docs.github.com/rest/apps/oauth-applications?apiVersion=2026-03-10#delete-an-app-authorization',
		},
	'apps/delete-installation' => {
		method      => 'DELETE',
		path        => '/app/installations/{installation_id}',
		parameters  => [
			{ name => 'installation_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 202 ],
		pages       => false,
		list_key    => undef,
		media_types => { 202 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete an installation for the authenticated app',
		docs        => 'https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#delete-an-installation-for-the-authenticated-app',
		},
	'apps/delete-token' => {
		method      => 'DELETE',
		path        => '/applications/{client_id}/token',
		parameters  => [
			{ name => 'client_id',    in => 'path', type => 'string', required => true },
			{ name => 'access_token', in => 'body', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete an app token',
		docs        => 'https://docs.github.com/rest/apps/oauth-applications?apiVersion=2026-03-10#delete-an-app-token',
		},
	'apps/get-authenticated' => {
		method      => 'GET',
		path        => '/app',
		stub        => true,
		parameters  => [],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::App',
		scopes      => [],
		summary     => 'Get the authenticated app',
		docs        => 'https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-the-authenticated-app',
		},
	'apps/get-by-slug' => {
		method      => 'GET',
		path        => '/apps/{app_slug}',
		stub        => true,
		parameters  => [
			{ name => 'app_slug', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::App',
		scopes      => [],
		summary     => 'Get an app',
		docs        => 'https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-an-app',
		},
	'apps/get-installation' => {
		method      => 'GET',
		path        => '/app/installations/{installation_id}',
		stub        => true,
		parameters  => [
			{ name => 'installation_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::App::Installation',
		scopes      => [],
		summary     => 'Get an installation for the authenticated app',
		docs        => 'https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-an-installation-for-the-authenticated-app',
		},
	'apps/get-org-installation' => {
		method      => 'GET',
		path        => '/orgs/{org}/installation',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::App::Installation',
		scopes      => [],
		summary     => 'Get an organization installation for the authenticated app',
		docs        => 'https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-an-organization-installation-for-the-authenticated-app',
		},
	'apps/get-repo-installation' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/installation',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::App::Installation',
		scopes      => [],
		summary     => 'Get a repository installation for the authenticated app',
		docs        => 'https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-a-repository-installation-for-the-authenticated-app',
		},
	'apps/get-subscription-plan-for-account' => {
		method      => 'GET',
		path        => '/marketplace_listing/accounts/{account_id}',
		stub        => true,
		parameters  => [
			{ name => 'account_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::MarketplacePurchase',
		scopes      => [],
		summary     => 'Get a subscription plan for an account',
		docs        => 'https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#get-a-subscription-plan-for-an-account',
		},
	'apps/get-subscription-plan-for-account-stubbed' => {
		method      => 'GET',
		path        => '/marketplace_listing/stubbed/accounts/{account_id}',
		stub        => true,
		parameters  => [
			{ name => 'account_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::MarketplacePurchase',
		scopes      => [],
		summary     => 'Get a subscription plan for an account (stubbed)',
		docs        => 'https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#get-a-subscription-plan-for-an-account-stubbed',
		},
	'apps/get-user-installation' => {
		method      => 'GET',
		path        => '/users/{username}/installation',
		stub        => true,
		parameters  => [
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::App::Installation',
		scopes      => [],
		summary     => 'Get a user installation for the authenticated app',
		docs        => 'https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-a-user-installation-for-the-authenticated-app',
		},
	'apps/get-webhook-config-for-app' => {
		method      => 'GET',
		path        => '/app/hook/config',
		stub        => true,
		parameters  => [],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Hook::Config',
		scopes      => [],
		summary     => 'Get a webhook configuration for an app',
		docs        => 'https://docs.github.com/rest/apps/webhooks?apiVersion=2026-03-10#get-a-webhook-configuration-for-an-app',
		},
	'apps/get-webhook-delivery' => {
		method      => 'GET',
		path        => '/app/hook/deliveries/{delivery_id}',
		stub        => true,
		parameters  => [
			{ name => 'delivery_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Hook::Delivery',
		scopes      => [],
		summary     => 'Get a delivery for an app webhook',
		docs        => 'https://docs.github.com/rest/apps/webhooks?apiVersion=2026-03-10#get-a-delivery-for-an-app-webhook',
		},
	'apps/list-accounts-for-plan' => {
		method      => 'GET',
		path        => '/marketplace_listing/plans/{plan_id}/accounts',
		stub        => true,
		parameters  => [
			{ name => 'plan_id',   in => 'path',  type => 'integer', required => true  },
			{ name => 'sort',      in => 'query', type => 'string',  required => false },
			{ name => 'direction', in => 'query', type => 'string',  required => false },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::MarketplacePurchase',
		scopes      => [],
		summary     => 'List accounts for a plan',
		docs        => 'https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#list-accounts-for-a-plan',
		},
	'apps/list-accounts-for-plan-stubbed' => {
		method      => 'GET',
		path        => '/marketplace_listing/stubbed/plans/{plan_id}/accounts',
		stub        => true,
		parameters  => [
			{ name => 'plan_id',   in => 'path',  type => 'integer', required => true  },
			{ name => 'sort',      in => 'query', type => 'string',  required => false },
			{ name => 'direction', in => 'query', type => 'string',  required => false },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::MarketplacePurchase',
		scopes      => [],
		summary     => 'List accounts for a plan (stubbed)',
		docs        => 'https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#list-accounts-for-a-plan-stubbed',
		},
	'apps/list-installation-repos-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/installations/{installation_id}/repositories',
		stub        => true,
		parameters  => [
			{ name => 'installation_id', in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page',        in => 'query', type => 'integer', required => false },
			{ name => 'page',            in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => 'repositories',
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'List repositories accessible to the user access token',
		docs        => 'https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#list-repositories-accessible-to-the-user-access-token',
		},
	'apps/list-installation-requests-for-authenticated-app' => {
		method      => 'GET',
		path        => '/app/installation-requests',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::App::InstallationRequest',
		scopes      => [],
		summary     => 'List installation requests for the authenticated app',
		docs        => 'https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#list-installation-requests-for-the-authenticated-app',
		},
	'apps/list-installations' => {
		method      => 'GET',
		path        => '/app/installations',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			{ name => 'since',    in => 'query', type => 'string',  required => false },
			{ name => 'outdated', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::App::Installation',
		scopes      => [],
		summary     => 'List installations for the authenticated app',
		docs        => 'https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#list-installations-for-the-authenticated-app',
		},
	'apps/list-installations-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/installations',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => 'installations',
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::App::Installation',
		scopes      => [],
		summary     => 'List app installations accessible to the user access token',
		docs        => 'https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#list-app-installations-accessible-to-the-user-access-token',
		},
	'apps/list-plans' => {
		method      => 'GET',
		path        => '/marketplace_listing/plans',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::App::MarketplaceListingPlan',
		scopes      => [],
		summary     => 'List plans',
		docs        => 'https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#list-plans',
		},
	'apps/list-plans-stubbed' => {
		method      => 'GET',
		path        => '/marketplace_listing/stubbed/plans',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::App::MarketplaceListingPlan',
		scopes      => [],
		summary     => 'List plans (stubbed)',
		docs        => 'https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#list-plans-stubbed',
		},
	'apps/list-repos-accessible-to-installation' => {
		method      => 'GET',
		path        => '/installation/repositories',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => 'repositories',
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'List repositories accessible to the app installation',
		docs        => 'https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#list-repositories-accessible-to-the-app-installation',
		},
	'apps/list-subscriptions-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/marketplace_purchases',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::MarketplacePurchase',
		scopes      => [],
		summary     => 'List subscriptions for the authenticated user',
		docs        => 'https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#list-subscriptions-for-the-authenticated-user',
		},
	'apps/list-subscriptions-for-authenticated-user-stubbed' => {
		method      => 'GET',
		path        => '/user/marketplace_purchases/stubbed',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::MarketplacePurchase',
		scopes      => [],
		summary     => 'List subscriptions for the authenticated user (stubbed)',
		docs        => 'https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#list-subscriptions-for-the-authenticated-user-stubbed',
		},
	'apps/list-webhook-deliveries' => {
		method      => 'GET',
		path        => '/app/hook/deliveries',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'cursor',   in => 'query', type => 'string',  required => false },
			{ name => 'status',   in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Hook::Delivery',
		scopes      => [],
		summary     => 'List deliveries for an app webhook',
		docs        => 'https://docs.github.com/rest/apps/webhooks?apiVersion=2026-03-10#list-deliveries-for-an-app-webhook',
		},
	'apps/redeliver-webhook-delivery' => {
		method      => 'POST',
		path        => '/app/hook/deliveries/{delivery_id}/attempts',
		parameters  => [
			{ name => 'delivery_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 202 ],
		pages       => false,
		list_key    => undef,
		media_types => { 202 => [ 'application/json' ] },
		returns     => 'empty_object',
		scopes      => [],
		summary     => 'Redeliver a delivery for an app webhook',
		docs        => 'https://docs.github.com/rest/apps/webhooks?apiVersion=2026-03-10#redeliver-a-delivery-for-an-app-webhook',
		},
	'apps/remove-repo-from-installation-for-authenticated-user' => {
		method      => 'DELETE',
		path        => '/user/installations/{installation_id}/repositories/{repository_id}',
		parameters  => [
			{ name => 'installation_id', in => 'path', type => 'integer', required => true },
			{ name => 'repository_id',   in => 'path', type => 'integer', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Remove a repository from an app installation',
		docs        => 'https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#remove-a-repository-from-an-app-installation',
		},
	'apps/reset-token' => {
		method      => 'PATCH',
		path        => '/applications/{client_id}/token',
		parameters  => [
			{ name => 'client_id',    in => 'path', type => 'string', required => true },
			{ name => 'access_token', in => 'body', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::App::Authorization',
		scopes      => [],
		summary     => 'Reset a token',
		docs        => 'https://docs.github.com/rest/apps/oauth-applications?apiVersion=2026-03-10#reset-a-token',
		},
	'apps/revoke-installation-access-token' => {
		method      => 'DELETE',
		path        => '/installation/token',
		parameters  => [],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Revoke an installation access token',
		docs        => 'https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#revoke-an-installation-access-token',
		},
	'apps/scope-token' => {
		method      => 'POST',
		path        => '/applications/{client_id}/token/scoped',
		parameters  => [
			{ name => 'client_id',      in => 'path', type => 'string',  required => true  },
			{ name => 'access_token',   in => 'body', type => 'string',  required => true  },
			{ name => 'target',         in => 'body', type => 'string',  required => false },
			{ name => 'target_id',      in => 'body', type => 'integer', required => false },
			{ name => 'repositories',   in => 'body', type => 'array',   required => false },
			{ name => 'repository_ids', in => 'body', type => 'array',   required => false },
			{ name => 'permissions',    in => 'body', type => 'object',  required => false },
			],
		any_of      => [ [ 'target' ], [ 'target_id' ] ],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::App::Authorization',
		scopes      => [],
		summary     => 'Create a scoped access token',
		docs        => 'https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#create-a-scoped-access-token',
		},
	'apps/suspend-installation' => {
		method      => 'PUT',
		path        => '/app/installations/{installation_id}/suspended',
		parameters  => [
			{ name => 'installation_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Suspend an app installation',
		docs        => 'https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#suspend-an-app-installation',
		},
	'apps/unsuspend-installation' => {
		method      => 'DELETE',
		path        => '/app/installations/{installation_id}/suspended',
		parameters  => [
			{ name => 'installation_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Unsuspend an app installation',
		docs        => 'https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#unsuspend-an-app-installation',
		},
	'apps/update-webhook-config-for-app' => {
		method      => 'PATCH',
		path        => '/app/hook/config',
		parameters  => [
			{ name => 'url',          in => 'body', type => 'string', required => false },
			{ name => 'content_type', in => 'body', type => 'string', required => false },
			{ name => 'secret',       in => 'body', type => 'string', required => false },
			{ name => 'insecure_ssl', in => 'body', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Hook::Config',
		scopes      => [],
		summary     => 'Update a webhook configuration for an app',
		docs        => 'https://docs.github.com/rest/apps/webhooks?apiVersion=2026-03-10#update-a-webhook-configuration-for-an-app',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Apps - the GitHub App operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Apps;

	my $endpoint = Ghojo::Plumbing::Apps->endpoints->{'apps/get-by-slug'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /apps/{app_slug}

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<apps/>: GitHub Apps and their installations, installation access
tokens, an app's webhook and its deliveries, the tokens and grants of
OAuth apps, and GitHub Marketplace plans and subscriptions.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</app/installations/{installation_id}>.

=item * parameters

An array reference of the operation's parameters. Each is a hash
reference with the parameter's C<name>, where it goes (C<in>), its
C<type>, and whether it is C<required>.

=item * any_of

An array reference of field sets. Each set is an array reference of
the body parameters that go together. The call must give every
parameter of at least one set, such as at least one of C<target> or
C<target_id>. Only an entry whose body needs at least one of several
sets has this key.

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

=item * apps/add-repo-to-installation-for-authenticated-user

C<PUT /user/installations/{installation_id}/repositories/{repository_id}>.
Add a repository to an installation. Both C<installation_id> and
C<repository_id> are required. The token user must have admin access
to the repository. This response returns no message body. A success
can also be a 304, which holds nothing either.

L<https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#add-a-repository-to-an-app-installation>

=item * apps/check-token

C<POST /applications/{client_id}/token>. Check that the required
C<access_token> is valid for the application. A success holds a
L<Ghojo::Type::App::Authorization>. An invalid token is a not-found
failure. GitHub wants the application's client ID and secret as basic
authentication, which Ghojo doesn't send.

L<https://docs.github.com/rest/apps/oauth-applications?apiVersion=2026-03-10#check-a-token>

=item * apps/create-from-manifest

C<POST /app-manifests/{code}/conversions>. Create a GitHub App from a
manifest, finishing the manifest flow with the required temporary
C<code> GitHub gave. A success holds a
L<Ghojo::Type::App::FromManifest>: the app, with its
C<client_id>, C<client_secret>, C<webhook_secret> and private key
(C<pem>). A code that GitHub doesn't know is a not-found failure.

L<https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#create-a-github-app-from-a-manifest>

=item * apps/create-installation-access-token

C<POST /app/installations/{installation_id}/access_tokens>. Create an
access token for one of the app's installations; it expires in an
hour. It takes the optional C<repositories>, an array reference of
repository names, or C<repository_ids>, an array reference of
repository IDs, to limit the repositories the token can reach, and
C<permissions>, a hash reference, to limit what it can do. Only
C<installation_id> is required. A success holds a
L<Ghojo::Type::App::Installation::Token>. It needs the app's JWT,
which Ghojo doesn't make.

L<https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#create-an-installation-access-token-for-an-app>

=item * apps/delete-authorization

C<DELETE /applications/{client_id}/grant>. Delete the grant that the
owner of the required C<access_token> gave the application, along
with all of that user's tokens for it. C<client_id> is also required.
This response returns no message body. GitHub wants the application's
client ID and secret as basic authentication, which Ghojo doesn't
send.

L<https://docs.github.com/rest/apps/oauth-applications?apiVersion=2026-03-10#delete-an-app-authorization>

=item * apps/delete-installation

C<DELETE /app/installations/{installation_id}>. Uninstall the app from
a user, organization or enterprise account, given the required
C<installation_id>. GitHub accepts the request and uninstalls the app
later, so a success means only that GitHub will do it; it holds
nothing. This response returns no message body. It needs the app's
JWT, which Ghojo doesn't make.

L<https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#delete-an-installation-for-the-authenticated-app>

=item * apps/delete-token

C<DELETE /applications/{client_id}/token>. Revoke the required
C<access_token> for the application. C<client_id> is also required.
This response returns no message body. GitHub wants the application's
client ID and secret as basic authentication, which Ghojo doesn't
send.

L<https://docs.github.com/rest/apps/oauth-applications?apiVersion=2026-03-10#delete-an-app-token>

=item * apps/get-authenticated

C<GET /app>. Get the GitHub App that the credentials belong to. It
returns a L<Ghojo::Type::App>, whose C<installations_count> says how
many installations the app has. It needs the app's JWT. Not
implemented yet.

L<https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-the-authenticated-app>

=item * apps/get-by-slug

C<GET /apps/{app_slug}>. Get an app by its slug, the URL-friendly
name in its settings page address. It returns a L<Ghojo::Type::App>.
Not implemented yet.

L<https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-an-app>

=item * apps/get-installation

C<GET /app/installations/{installation_id}>. Get one of the app's
installations. It returns a L<Ghojo::Type::App::Installation>. It
needs the app's JWT. Not implemented yet.

L<https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-an-installation-for-the-authenticated-app>

=item * apps/get-org-installation

C<GET /orgs/{org}/installation>. Get the app's installation on an
organization. It returns a L<Ghojo::Type::App::Installation>. It needs
the app's JWT. Not implemented yet.

L<https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-an-organization-installation-for-the-authenticated-app>

=item * apps/get-repo-installation

C<GET /repos/{owner}/{repo}/installation>. Get the app's installation
that covers a repository, on the user or organization that owns it.
It returns a L<Ghojo::Type::App::Installation>. It needs the app's
JWT. Not implemented yet.

L<https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-a-repository-installation-for-the-authenticated-app>

=item * apps/get-subscription-plan-for-account

C<GET /marketplace_listing/accounts/{account_id}>. Get the
Marketplace plan a user or organization account subscribes to,
including any change that waits for the end of the billing cycle. It
returns a L<Ghojo::Type::MarketplacePurchase>. An account that hasn't
bought the listing is a not-found failure. Not implemented yet.

L<https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#get-a-subscription-plan-for-an-account>

=item * apps/get-subscription-plan-for-account-stubbed

C<GET /marketplace_listing/stubbed/accounts/{account_id}>. The
stubbed version of C<apps/get-subscription-plan-for-account>. It
returns a L<Ghojo::Type::MarketplacePurchase>. Not implemented yet.

L<https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#get-a-subscription-plan-for-an-account-stubbed>

=item * apps/get-user-installation

C<GET /users/{username}/installation>. Get the app's installation on a
user's account. It returns a L<Ghojo::Type::App::Installation>. It
needs the app's JWT. Not implemented yet.

L<https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-a-user-installation-for-the-authenticated-app>

=item * apps/get-webhook-config-for-app

C<GET /app/hook/config>. Get the webhook configuration for the app.
It returns a L<Ghojo::Type::Hook::Config>. It needs the app's
JWT. Not implemented yet.

L<https://docs.github.com/rest/apps/webhooks?apiVersion=2026-03-10#get-a-webhook-configuration-for-an-app>

=item * apps/get-webhook-delivery

C<GET /app/hook/deliveries/{delivery_id}>. Get a delivery for the
app's webhook. It returns a L<Ghojo::Type::Hook::Delivery>. It needs
the app's JWT. Not implemented yet.

L<https://docs.github.com/rest/apps/webhooks?apiVersion=2026-03-10#get-a-delivery-for-an-app-webhook>

=item * apps/list-accounts-for-plan

C<GET /marketplace_listing/plans/{plan_id}/accounts>. List the user
and organization accounts on a Marketplace plan, free plans included.
It takes the optional C<sort> (C<created> or C<updated>),
C<direction> (C<asc> or C<desc>, used only with C<sort>), C<per_page>
and C<page>, and returns a list of
L<Ghojo::Type::MarketplacePurchase>, in pages. Not implemented yet.

L<https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#list-accounts-for-a-plan>

=item * apps/list-accounts-for-plan-stubbed

C<GET /marketplace_listing/stubbed/plans/{plan_id}/accounts>. The
stubbed version of C<apps/list-accounts-for-plan>. It takes the
optional C<sort>, C<direction>, C<per_page> and C<page>, and returns a
list of L<Ghojo::Type::MarketplacePurchase>, in pages. Not implemented
yet.

L<https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#list-accounts-for-a-plan-stubbed>

=item * apps/list-installation-repos-for-authenticated-user

C<GET /user/installations/{installation_id}/repositories>. List the
repositories in an installation that the token user has explicit
permission to reach. It takes the optional C<per_page> and C<page>,
and returns a list of L<Ghojo::Type::Repository>, in pages. Not
implemented yet.

L<https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#list-repositories-accessible-to-the-user-access-token>

=item * apps/list-installation-requests-for-authenticated-app

C<GET /app/installation-requests>. List the pending installation
requests for the app. It takes the optional C<per_page> and C<page>,
and returns a list of
L<Ghojo::Type::App::InstallationRequest>, in pages. Not
implemented yet.

L<https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#list-installation-requests-for-the-authenticated-app>

=item * apps/list-installations

C<GET /app/installations>. List the app's installations. It takes the
optional C<since>, a timestamp to list only installations updated
after it, C<outdated>, C<per_page> and C<page>, and returns a list of
L<Ghojo::Type::App::Installation>, in pages. It needs the app's JWT.
Not implemented yet.

L<https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#list-installations-for-the-authenticated-app>

=item * apps/list-installations-for-authenticated-user

C<GET /user/installations>. List the app's installations that the
token user has explicit permission to reach. It takes the optional
C<per_page> and C<page>, and returns a list of
L<Ghojo::Type::App::Installation>, in pages. Not implemented yet.

L<https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#list-app-installations-accessible-to-the-user-access-token>

=item * apps/list-plans

C<GET /marketplace_listing/plans>. List the plans in the app's
Marketplace listing. It takes the optional C<per_page> and C<page>,
and returns a list of L<Ghojo::Type::App::MarketplaceListingPlan>,
in pages. Not implemented yet.

L<https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#list-plans>

=item * apps/list-plans-stubbed

C<GET /marketplace_listing/stubbed/plans>. The stubbed version of
C<apps/list-plans>. It takes the optional C<per_page> and C<page>, and
returns a list of L<Ghojo::Type::App::MarketplaceListingPlan>, in
pages. Not implemented yet.

L<https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#list-plans-stubbed>

=item * apps/list-repos-accessible-to-installation

C<GET /installation/repositories>. List the repositories the
installation can reach. It takes the optional C<per_page> and
C<page>, and returns a list of L<Ghojo::Type::Repository>, in pages.
It needs an installation token. Not implemented yet.

L<https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#list-repositories-accessible-to-the-app-installation>

=item * apps/list-subscriptions-for-authenticated-user

C<GET /user/marketplace_purchases>. List the token user's active
Marketplace subscriptions. It takes the optional C<per_page> and
C<page>, and returns a list of L<Ghojo::Type::MarketplacePurchase>,
in pages. Not implemented yet.

L<https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#list-subscriptions-for-the-authenticated-user>

=item * apps/list-subscriptions-for-authenticated-user-stubbed

C<GET /user/marketplace_purchases/stubbed>. The stubbed version of
C<apps/list-subscriptions-for-authenticated-user>. It takes the
optional C<per_page> and C<page>, and returns a list of
L<Ghojo::Type::MarketplacePurchase>, in pages. Not implemented yet.

L<https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#list-subscriptions-for-the-authenticated-user-stubbed>

=item * apps/list-webhook-deliveries

C<GET /app/hook/deliveries>. List deliveries for the app's webhook. It
takes the optional C<status> (C<success> or C<failure>), C<per_page>
and C<cursor>, and returns a list of L<Ghojo::Type::Hook::Delivery>,
in pages. It needs the app's JWT. Not implemented yet.

L<https://docs.github.com/rest/apps/webhooks?apiVersion=2026-03-10#list-deliveries-for-an-app-webhook>

=item * apps/redeliver-webhook-delivery

C<POST /app/hook/deliveries/{delivery_id}/attempts>. Ask GitHub to
redeliver the delivery C<delivery_id>, which is required, for the
app's webhook. GitHub accepts the request and redelivers it later, so
a success means only that GitHub will try; it holds nothing. It needs
the app's JWT, which Ghojo doesn't make.

L<https://docs.github.com/rest/apps/webhooks?apiVersion=2026-03-10#redeliver-a-delivery-for-an-app-webhook>

=item * apps/remove-repo-from-installation-for-authenticated-user

C<DELETE /user/installations/{installation_id}/repositories/{repository_id}>.
Remove a repository from an installation that has selected
repositories. Both C<installation_id> and C<repository_id> are
required. The token user must have admin access to the repository.
This response returns no message body. A success can also be a 304,
which holds nothing either. A classic token needs the C<repo> scope.

L<https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#remove-a-repository-from-an-app-installation>

=item * apps/reset-token

C<PATCH /applications/{client_id}/token>. Replace the required
C<access_token> with a new one at once. C<client_id> is also
required. A success holds a L<Ghojo::Type::App::Authorization> with
the new C<token>, which the caller must save, since the old one stops
working right away. An invalid token is a not-found failure. GitHub
wants the application's client ID and secret as basic authentication,
which Ghojo doesn't send.

L<https://docs.github.com/rest/apps/oauth-applications?apiVersion=2026-03-10#reset-a-token>

=item * apps/revoke-installation-access-token

C<DELETE /installation/token>. Revoke the installation token used to
make the request; it can't be used again. It takes no arguments. This
response returns no message body. It needs an installation token.

L<https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#revoke-an-installation-access-token>

=item * apps/scope-token

C<POST /applications/{client_id}/token/scoped>. Create a user access
token limited to some repositories or permissions from the required
C<access_token>. It needs C<target>, the login of a user or
organization, or C<target_id>, its ID. It takes the optional
C<repositories>, an array reference of names, or C<repository_ids>, an
array reference of IDs, but not both, and the optional
C<permissions>, a hash reference. A success holds a
L<Ghojo::Type::App::Authorization>. An invalid token is a not-found
failure. GitHub wants the application's client ID and secret as basic
authentication, which Ghojo doesn't send.

L<https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#create-a-scoped-access-token>

=item * apps/suspend-installation

C<PUT /app/installations/{installation_id}/suspended>. Suspend one of
the app's installations, given the required C<installation_id>, which
blocks the app from that account's resources and webhook events. This
response returns no message body. It needs the app's JWT, which Ghojo
doesn't make.

L<https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#suspend-an-app-installation>

=item * apps/unsuspend-installation

C<DELETE /app/installations/{installation_id}/suspended>. Lift the
suspension of one of the app's installations, given the required
C<installation_id>. This response returns no message body. It needs
the app's JWT, which Ghojo doesn't make.

L<https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#unsuspend-an-app-installation>

=item * apps/update-webhook-config-for-app

C<PATCH /app/hook/config>. Update the webhook configuration for the
app. It takes the optional C<url>, C<content_type>, C<secret> and
C<insecure_ssl>; none is required, and a call with none sends an
empty body. A success holds the updated
L<Ghojo::Type::Hook::Config>. It needs the app's JWT, which Ghojo
doesn't make.

L<https://docs.github.com/rest/apps/webhooks?apiVersion=2026-03-10#update-a-webhook-configuration-for-an-app>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<apps> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
