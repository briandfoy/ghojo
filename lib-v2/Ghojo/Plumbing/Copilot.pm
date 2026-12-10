package Ghojo::Plumbing::Copilot;
use v5.40;

my %Endpoints = (
	'copilot/add-copilot-seats-for-teams' => {
		method      => 'POST',
		path        => '/orgs/{org}/copilot/billing/selected_teams',
		parameters  => [
			{ name => 'org',            in => 'path', type => 'string', required => true },
			{ name => 'selected_teams', in => 'body', type => 'array',  required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Copilot::SeatsCreated',
		scopes      => [ 'manage_billing:copilot', 'admin:org' ],
		summary     => 'Add teams to the Copilot subscription for an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#add-teams-to-the-copilot-subscription-for-an-organization',
		},
	'copilot/add-copilot-seats-for-users' => {
		method      => 'POST',
		path        => '/orgs/{org}/copilot/billing/selected_users',
		parameters  => [
			{ name => 'org',                in => 'path', type => 'string', required => true },
			{ name => 'selected_usernames', in => 'body', type => 'array',  required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Copilot::SeatsCreated',
		scopes      => [ 'manage_billing:copilot', 'admin:org' ],
		summary     => 'Add users to the Copilot subscription for an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#add-users-to-the-copilot-subscription-for-an-organization',
		},
	'copilot/add-organizations-to-enterprise-coding-agent-policy' => {
		method      => 'POST',
		path        => '/enterprises/{enterprise}/copilot/policies/coding_agent/organizations',
		parameters  => [
			{ name => 'enterprise',        in => 'path', type => 'string', required => true  },
			{ name => 'organizations',     in => 'body', type => 'array',  required => false },
			{ name => 'custom_properties', in => 'body', type => 'array',  required => false },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'manage_billing:copilot', 'admin:enterprise' ],
		summary     => 'Add organizations to the enterprise coding agent policy',
		docs        => 'https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#add-organizations-to-the-enterprise-coding-agent-policy',
		},
	'copilot/cancel-copilot-seat-assignment-for-teams' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/copilot/billing/selected_teams',
		stub        => true,
		parameters  => [
			{ name => 'org',            in => 'path', type => 'string', required => true },
			{ name => 'selected_teams', in => 'body', type => 'array',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Copilot::SeatsCancelled',
		scopes      => [ 'manage_billing:copilot', 'admin:org' ],
		summary     => 'Remove teams from the Copilot subscription for an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#remove-teams-from-the-copilot-subscription-for-an-organization',
		},
	'copilot/cancel-copilot-seat-assignment-for-users' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/copilot/billing/selected_users',
		stub        => true,
		parameters  => [
			{ name => 'org',                in => 'path', type => 'string', required => true },
			{ name => 'selected_usernames', in => 'body', type => 'array',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Copilot::SeatsCancelled',
		scopes      => [ 'manage_billing:copilot', 'admin:org' ],
		summary     => 'Remove users from the Copilot subscription for an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#remove-users-from-the-copilot-subscription-for-an-organization',
		},
	'copilot/copilot-content-exclusion-for-organization' => {
		method      => 'GET',
		path        => '/orgs/{org}/copilot/content_exclusion',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		map         => true,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::CopilotContentExclusion',
		scopes      => [ 'copilot', 'read:org' ],
		summary     => 'Get Copilot content exclusion rules for an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-content-exclusion-management?apiVersion=2026-03-10#get-copilot-content-exclusion-rules-for-an-organization',
		},
	'copilot/copilot-enterprise-one-day-usage-metrics' => {
		method      => 'GET',
		path        => '/enterprises/{enterprise}/copilot/metrics/reports/enterprise-1-day',
		stub        => true,
		parameters  => [
			{ name => 'enterprise', in => 'path',  type => 'string', required => true },
			{ name => 'day',        in => 'query', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Copilot::UsageMetrics1DayReport',
		scopes      => [ 'manage_billing:copilot', 'read:enterprise' ],
		summary     => 'Get Copilot enterprise usage metrics for a specific day',
		docs        => 'https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-enterprise-usage-metrics-for-a-specific-day',
		},
	'copilot/copilot-enterprise-repos-one-day-report' => {
		method      => 'GET',
		path        => '/enterprises/{enterprise}/copilot/metrics/reports/repos-1-day',
		stub        => true,
		parameters  => [
			{ name => 'enterprise', in => 'path',  type => 'string', required => true },
			{ name => 'day',        in => 'query', type => 'string', required => true },
			],
		success     => [ 200, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 204 => [] },
		returns     => 'Ghojo::Type::Copilot::UsageMetrics1DayReport',
		scopes      => [ 'manage_billing:copilot', 'read:enterprise' ],
		summary     => 'Get Copilot enterprise repository report for a specific day',
		docs        => 'https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-enterprise-repository-report-for-a-specific-day',
		},
	'copilot/copilot-enterprise-usage-metrics' => {
		method      => 'GET',
		path        => '/enterprises/{enterprise}/copilot/metrics/reports/enterprise-28-day/latest',
		stub        => true,
		parameters  => [
			{ name => 'enterprise', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Copilot::UsageMetrics28DayReport',
		scopes      => [ 'manage_billing:copilot', 'read:enterprise' ],
		summary     => 'Get Copilot enterprise usage metrics',
		docs        => 'https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-enterprise-usage-metrics',
		},
	'copilot/copilot-enterprise-user-teams-one-day-report' => {
		method      => 'GET',
		path        => '/enterprises/{enterprise}/copilot/metrics/reports/user-teams-1-day',
		stub        => true,
		parameters  => [
			{ name => 'enterprise', in => 'path',  type => 'string', required => true },
			{ name => 'day',        in => 'query', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Copilot::UsageMetrics1DayReport',
		scopes      => [ 'manage_billing:copilot', 'read:enterprise' ],
		summary     => 'Get Copilot enterprise user-teams report for a specific day',
		docs        => 'https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-enterprise-user-teams-report-for-a-specific-day',
		},
	'copilot/copilot-organization-one-day-usage-metrics' => {
		method      => 'GET',
		path        => '/orgs/{org}/copilot/metrics/reports/organization-1-day',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path',  type => 'string', required => true },
			{ name => 'day', in => 'query', type => 'string', required => true },
			],
		success     => [ 200, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 204 => [] },
		returns     => 'Ghojo::Type::Copilot::UsageMetrics1DayReport',
		scopes      => [ 'read:org' ],
		summary     => 'Get Copilot organization usage metrics for a specific day',
		docs        => 'https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-organization-usage-metrics-for-a-specific-day',
		},
	'copilot/copilot-organization-repos-one-day-report' => {
		method      => 'GET',
		path        => '/orgs/{org}/copilot/metrics/reports/repos-1-day',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path',  type => 'string', required => true },
			{ name => 'day', in => 'query', type => 'string', required => true },
			],
		success     => [ 200, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 204 => [] },
		returns     => 'Ghojo::Type::Copilot::UsageMetrics1DayReport',
		scopes      => [ 'read:org' ],
		summary     => 'Get Copilot organization repository report for a specific day',
		docs        => 'https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-organization-repository-report-for-a-specific-day',
		},
	'copilot/copilot-organization-usage-metrics' => {
		method      => 'GET',
		path        => '/orgs/{org}/copilot/metrics/reports/organization-28-day/latest',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Copilot::UsageMetrics28DayReport',
		scopes      => [ 'read:org' ],
		summary     => 'Get Copilot organization usage metrics',
		docs        => 'https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-organization-usage-metrics',
		},
	'copilot/copilot-organization-user-teams-one-day-report' => {
		method      => 'GET',
		path        => '/orgs/{org}/copilot/metrics/reports/user-teams-1-day',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path',  type => 'string', required => true },
			{ name => 'day', in => 'query', type => 'string', required => true },
			],
		success     => [ 200, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 204 => [] },
		returns     => 'Ghojo::Type::Copilot::UsageMetrics1DayReport',
		scopes      => [ 'read:org' ],
		summary     => 'Get Copilot organization user-teams report for a specific day',
		docs        => 'https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-organization-user-teams-report-for-a-specific-day',
		},
	'copilot/copilot-organization-users-one-day-usage-metrics' => {
		method      => 'GET',
		path        => '/orgs/{org}/copilot/metrics/reports/users-1-day',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path',  type => 'string', required => true },
			{ name => 'day', in => 'query', type => 'string', required => true },
			],
		success     => [ 200, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 204 => [] },
		returns     => 'Ghojo::Type::Copilot::UsageMetrics1DayReport',
		scopes      => [ 'read:org' ],
		summary     => 'Get Copilot organization users usage metrics for a specific day',
		docs        => 'https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-organization-users-usage-metrics-for-a-specific-day',
		},
	'copilot/copilot-organization-users-usage-metrics' => {
		method      => 'GET',
		path        => '/orgs/{org}/copilot/metrics/reports/users-28-day/latest',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Copilot::UsageMetrics28DayReport',
		scopes      => [ 'read:org' ],
		summary     => 'Get Copilot organization users usage metrics',
		docs        => 'https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-organization-users-usage-metrics',
		},
	'copilot/copilot-users-one-day-usage-metrics' => {
		method      => 'GET',
		path        => '/enterprises/{enterprise}/copilot/metrics/reports/users-1-day',
		stub        => true,
		parameters  => [
			{ name => 'enterprise', in => 'path',  type => 'string', required => true },
			{ name => 'day',        in => 'query', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Copilot::UsageMetrics1DayReport',
		scopes      => [ 'manage_billing:copilot', 'read:enterprise' ],
		summary     => 'Get Copilot users usage metrics for a specific day',
		docs        => 'https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-users-usage-metrics-for-a-specific-day',
		},
	'copilot/copilot-users-usage-metrics' => {
		method      => 'GET',
		path        => '/enterprises/{enterprise}/copilot/metrics/reports/users-28-day/latest',
		stub        => true,
		parameters  => [
			{ name => 'enterprise', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Copilot::UsageMetrics28DayReport',
		scopes      => [ 'manage_billing:copilot', 'read:enterprise' ],
		summary     => 'Get Copilot users usage metrics',
		docs        => 'https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-users-usage-metrics',
		},
	'copilot/delete-copilot-team-customizations' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/teams/{team_slug}/copilot/customizations',
		stub        => true,
		parameters  => [
			{ name => 'org',       in => 'path', type => 'string', required => true },
			{ name => 'team_slug', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Delete Copilot customizations for a team',
		docs        => 'https://docs.github.com/rest/copilot/copilot-team-customizations?apiVersion=2026-03-10#delete-copilot-customizations-for-a-team',
		},
	'copilot/disable-copilot-coding-agent-for-repository-in-organization' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/copilot/coding-agent/permissions/repositories/{repository_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',           in => 'path', type => 'string',  required => true },
			{ name => 'repository_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Disable a repository for Copilot cloud agent in an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#disable-a-repository-for-copilot-cloud-agent-in-an-organization',
		},
	'copilot/enable-copilot-coding-agent-for-repository-in-organization' => {
		method      => 'PUT',
		path        => '/orgs/{org}/copilot/coding-agent/permissions/repositories/{repository_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',           in => 'path', type => 'string',  required => true },
			{ name => 'repository_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Enable a repository for Copilot cloud agent in an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#enable-a-repository-for-copilot-cloud-agent-in-an-organization',
		},
	'copilot/get-copilot-cloud-agent-configuration' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/copilot/cloud-agent/configuration',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CopilotCloudAgentConfiguration',
		scopes      => [ 'repo' ],
		summary     => 'Get Copilot cloud agent configuration for a repository',
		docs        => 'https://docs.github.com/rest/copilot/copilot-cloud-agent-management?apiVersion=2026-03-10#get-copilot-cloud-agent-configuration-for-a-repository',
		},
	'copilot/get-copilot-coding-agent-permissions-organization' => {
		method      => 'GET',
		path        => '/orgs/{org}/copilot/coding-agent/permissions',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::CopilotCodingAgentPermissions',
		scopes      => [ 'read:org' ],
		summary     => 'Get Copilot cloud agent permissions for an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#get-copilot-cloud-agent-permissions-for-an-organization',
		},
	'copilot/get-copilot-organization-details' => {
		method      => 'GET',
		path        => '/orgs/{org}/copilot/billing',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::CopilotDetails',
		scopes      => [ 'manage_billing:copilot', 'read:org' ],
		summary     => 'Get Copilot seat information and settings for an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#get-copilot-seat-information-and-settings-for-an-organization',
		},
	'copilot/get-copilot-seat-details-for-user' => {
		method      => 'GET',
		path        => '/orgs/{org}/members/{username}/copilot',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path', type => 'string', required => true },
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::CopilotSeat',
		scopes      => [ 'manage_billing:copilot', 'read:org' ],
		summary     => 'Get Copilot seat assignment details for a user',
		docs        => 'https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#get-copilot-seat-assignment-details-for-a-user',
		},
	'copilot/get-copilot-team-customizations' => {
		method      => 'GET',
		path        => '/orgs/{org}/teams/{team_slug}/copilot/customizations',
		stub        => true,
		parameters  => [
			{ name => 'org',       in => 'path', type => 'string', required => true },
			{ name => 'team_slug', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team::CopilotCustomizations',
		scopes      => [ 'admin:org', 'read:org' ],
		summary     => 'Get Copilot customizations for a team',
		docs        => 'https://docs.github.com/rest/copilot/copilot-team-customizations?apiVersion=2026-03-10#get-copilot-customizations-for-a-team',
		},
	'copilot/get-enterprise-code-review-policy' => {
		method      => 'GET',
		path        => '/enterprises/{enterprise}/copilot/policies/code-review',
		stub        => true,
		parameters  => [
			{ name => 'enterprise', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Enterprise::CopilotCodeReviewPolicy',
		scopes      => [ 'read:enterprise' ],
		summary     => 'Get the Copilot code review policy for an enterprise',
		docs        => 'https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-the-copilot-code-review-policy-for-an-enterprise',
		},
	'copilot/get-organization-code-review-policy' => {
		method      => 'GET',
		path        => '/orgs/{org}/copilot/policies/code-review',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::CopilotCodeReviewPolicy',
		scopes      => [ 'manage_billing:copilot', 'read:org' ],
		summary     => 'Get the Copilot code review policy for an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-the-copilot-code-review-policy-for-an-organization',
		},
	'copilot/get-organization-code-review-runner' => {
		method      => 'GET',
		path        => '/orgs/{org}/copilot/code-review/runner',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::CopilotCodeReviewRunner',
		scopes      => [ 'manage_billing:copilot', 'read:org' ],
		summary     => 'Get the Copilot code review runner configuration for an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-the-copilot-code-review-runner-configuration-for-an-organization',
		},
	'copilot/get-organization-code-review-settings' => {
		method      => 'GET',
		path        => '/orgs/{org}/copilot/code-review/settings',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::CopilotCodeReviewSettings',
		scopes      => [ 'manage_billing:copilot', 'read:org' ],
		summary     => 'Get Copilot code review settings for an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-copilot-code-review-settings-for-an-organization',
		},
	'copilot/get-repository-code-review-settings' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/copilot/code-review/settings',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CopilotCodeReviewSettings',
		scopes      => [ 'repo' ],
		summary     => 'Get Copilot code review settings for a repository',
		docs        => 'https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-copilot-code-review-settings-for-a-repository',
		},
	'copilot/list-copilot-coding-agent-selected-repositories-for-organization' => {
		method      => 'GET',
		path        => '/orgs/{org}/copilot/coding-agent/permissions/repositories',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'repositories',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [ 'read:org' ],
		summary     => 'List repositories enabled for Copilot cloud agent in an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#list-repositories-enabled-for-copilot-cloud-agent-in-an-organization',
		},
	'copilot/list-copilot-seats' => {
		method      => 'GET',
		path        => '/orgs/{org}/copilot/billing/seats',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'seats',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::CopilotSeat',
		scopes      => [ 'manage_billing:copilot', 'read:org' ],
		summary     => 'List all Copilot seat assignments for an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#list-all-copilot-seat-assignments-for-an-organization',
		},
	'copilot/remove-organizations-from-enterprise-coding-agent-policy' => {
		method      => 'DELETE',
		path        => '/enterprises/{enterprise}/copilot/policies/coding_agent/organizations',
		stub        => true,
		parameters  => [
			{ name => 'enterprise',        in => 'path', type => 'string', required => true  },
			{ name => 'organizations',     in => 'body', type => 'array',  required => false },
			{ name => 'custom_properties', in => 'body', type => 'array',  required => false },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'manage_billing:copilot', 'admin:enterprise' ],
		summary     => 'Remove organizations from the enterprise coding agent policy',
		docs        => 'https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#remove-organizations-from-the-enterprise-coding-agent-policy',
		},
	'copilot/set-copilot-coding-agent-permissions-organization' => {
		method      => 'PUT',
		path        => '/orgs/{org}/copilot/coding-agent/permissions',
		stub        => true,
		parameters  => [
			{ name => 'org',                  in => 'path', type => 'string', required => true },
			{ name => 'enabled_repositories', in => 'body', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Set Copilot cloud agent permissions for an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#set-copilot-cloud-agent-permissions-for-an-organization',
		},
	'copilot/set-copilot-coding-agent-selected-repositories-for-organization' => {
		method      => 'PUT',
		path        => '/orgs/{org}/copilot/coding-agent/permissions/repositories',
		stub        => true,
		parameters  => [
			{ name => 'org',                     in => 'path', type => 'string', required => true },
			{ name => 'selected_repository_ids', in => 'body', type => 'array',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Set selected repositories for Copilot cloud agent in an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#set-selected-repositories-for-copilot-cloud-agent-in-an-organization',
		},
	'copilot/set-copilot-content-exclusion-for-organization' => {
		method      => 'PUT',
		path        => '/orgs/{org}/copilot/content_exclusion',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Copilot::ContentExclusionMessage',
		scopes      => [ 'copilot' ],
		summary     => 'Set Copilot content exclusion rules for an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-content-exclusion-management?apiVersion=2026-03-10#set-copilot-content-exclusion-rules-for-an-organization',
		},
	'copilot/set-copilot-team-customizations' => {
		method      => 'PUT',
		path        => '/orgs/{org}/teams/{team_slug}/copilot/customizations',
		stub        => true,
		parameters  => [
			{ name => 'org',                    in => 'path', type => 'string', required => true  },
			{ name => 'team_slug',              in => 'path', type => 'string', required => true  },
			{ name => 'pluginAssignments',      in => 'body', type => 'object', required => false },
			{ name => 'extraKnownMarketplaces', in => 'body', type => 'object', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team::CopilotCustomizations',
		scopes      => [ 'admin:org' ],
		summary     => 'Set Copilot customizations for a team',
		docs        => 'https://docs.github.com/rest/copilot/copilot-team-customizations?apiVersion=2026-03-10#set-copilot-customizations-for-a-team',
		},
	'copilot/set-enterprise-code-review-policy' => {
		method      => 'PUT',
		path        => '/enterprises/{enterprise}/copilot/policies/code-review',
		stub        => true,
		parameters  => [
			{ name => 'enterprise',   in => 'path', type => 'string', required => true },
			{ name => 'policy_state', in => 'body', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'admin:enterprise' ],
		summary     => 'Set the Copilot code review policy for an enterprise',
		docs        => 'https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#set-the-copilot-code-review-policy-for-an-enterprise',
		},
	'copilot/set-enterprise-coding-agent-policy' => {
		method      => 'PUT',
		path        => '/enterprises/{enterprise}/copilot/policies/coding_agent',
		stub        => true,
		parameters  => [
			{ name => 'enterprise',   in => 'path', type => 'string', required => true },
			{ name => 'policy_state', in => 'body', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'manage_billing:copilot', 'admin:enterprise' ],
		summary     => 'Set the coding agent policy for an enterprise',
		docs        => 'https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#set-the-coding-agent-policy-for-an-enterprise',
		},
	'copilot/set-organization-code-review-policy' => {
		method      => 'PUT',
		path        => '/orgs/{org}/copilot/policies/code-review',
		stub        => true,
		parameters  => [
			{ name => 'org',   in => 'path', type => 'string', required => true },
			{ name => 'state', in => 'body', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'manage_billing:copilot', 'admin:org' ],
		summary     => 'Set the Copilot code review policy for an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#set-the-copilot-code-review-policy-for-an-organization',
		},
	'copilot/set-organization-code-review-runner' => {
		method      => 'PUT',
		path        => '/orgs/{org}/copilot/code-review/runner',
		stub        => true,
		parameters  => [
			{ name => 'org',                            in => 'path', type => 'string',  required => true  },
			{ name => 'runner_type',                    in => 'body', type => 'string',  required => true  },
			{ name => 'runner_labels',                  in => 'body', type => 'array',   required => false },
			{ name => 'runner_group_name',              in => 'body', type => 'string',  required => false },
			{ name => 'allow_repository_customization', in => 'body', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::CopilotCodeReviewRunner',
		scopes      => [ 'manage_billing:copilot', 'admin:org' ],
		summary     => 'Set the Copilot code review runner configuration for an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#set-the-copilot-code-review-runner-configuration-for-an-organization',
		},
	'copilot/update-organization-code-review-settings' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/copilot/code-review/settings',
		stub        => true,
		parameters  => [
			{ name => 'org',                   in => 'path', type => 'string', required => true  },
			{ name => 'default_review_effort', in => 'body', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::CopilotCodeReviewSettings',
		scopes      => [ 'manage_billing:copilot', 'admin:org' ],
		summary     => 'Update Copilot code review settings for an organization',
		docs        => 'https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#update-copilot-code-review-settings-for-an-organization',
		},
	'copilot/update-repository-code-review-settings' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/copilot/code-review/settings',
		stub        => true,
		parameters  => [
			{ name => 'owner',                       in => 'path', type => 'string',  required => true  },
			{ name => 'repo',                        in => 'path', type => 'string',  required => true  },
			{ name => 'review_effort',               in => 'body', type => 'string',  required => false },
			{ name => 'severity_filter',             in => 'body', type => 'string',  required => false },
			{ name => 'custom_instructions_enabled', in => 'body', type => 'boolean', required => false },
			{ name => 'mcp_enabled',                 in => 'body', type => 'boolean', required => false },
			{ name => 'cross_repo_context_enabled',  in => 'body', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CopilotCodeReviewSettings',
		scopes      => [ 'repo' ],
		summary     => 'Update Copilot code review settings for a repository',
		docs        => 'https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#update-copilot-code-review-settings-for-a-repository',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Copilot - the Copilot operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Copilot;

	my $endpoint = Ghojo::Plumbing::Copilot->endpoints->{'copilot/list-copilot-seats'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /orgs/{org}/copilot/billing/seats

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<copilot/>: the GitHub Copilot settings and data for enterprises,
organizations, teams and repositories. It covers Copilot seat
assignments and billing, usage metrics reports, content exclusions,
and the policies and settings for Copilot code review and the Copilot
cloud agent. GitHub says some of these operations are in public
preview and may change.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</orgs/{org}/copilot/billing/seats>.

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

=item * map

True if the response is an object that maps names to things, such as
repository names to the paths Copilot ignores. Each name and what it
maps to becomes one C<returns> object, made from C<key> and C<value>.
Only an entry with such a response has this key.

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

=item * copilot/add-copilot-seats-for-teams

C<POST /orgs/{org}/copilot/billing/selected_teams>. Buy a Copilot seat
for every member of some of an organization's teams. It requires the
C<org> and C<selected_teams>, an array reference of at least one team
name, and returns a L<Ghojo::Type::Copilot::SeatsCreated> with the
number of seats created or refreshed. The organization is billed for
each seat.

L<https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#add-teams-to-the-copilot-subscription-for-an-organization>

=item * copilot/add-copilot-seats-for-users

C<POST /orgs/{org}/copilot/billing/selected_users>. Buy a Copilot seat
for some of an organization's members. It requires the C<org> and
C<selected_usernames>, an array reference of at least one login, and
returns a L<Ghojo::Type::Copilot::SeatsCreated> with the number of
seats created or refreshed. The organization is billed for each seat.

L<https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#add-users-to-the-copilot-subscription-for-an-organization>

=item * copilot/add-organizations-to-enterprise-coding-agent-policy

C<POST /enterprises/{enterprise}/copilot/policies/coding_agent/organizations>.
Turn on the Copilot cloud agent for some of an enterprise's
organizations. The enterprise's policy must be
C<enabled_for_selected_orgs>. It requires the C<enterprise> slug, and
takes either or both of C<organizations>, an array reference of
organization logins, and C<custom_properties>, an array reference of
hash references with a C<property_name> and an array reference of
C<values> to match. This response returns no message body.

L<https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#add-organizations-to-the-enterprise-coding-agent-policy>

=item * copilot/cancel-copilot-seat-assignment-for-teams

C<DELETE /orgs/{org}/copilot/billing/selected_teams>. Mark the Copilot
seats of every member of some of an organization's teams for
cancellation at the end of the billing cycle. It takes the C<org> and
C<selected_teams>, an array reference of team names, and returns a
L<Ghojo::Type::Copilot::SeatsCancelled> with the number of seats
marked. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#remove-teams-from-the-copilot-subscription-for-an-organization>

=item * copilot/cancel-copilot-seat-assignment-for-users

C<DELETE /orgs/{org}/copilot/billing/selected_users>. Mark some of an
organization's members' Copilot seats for cancellation at the end of
the billing cycle. It takes the C<org> and C<selected_usernames>, an
array reference of logins, and returns a
L<Ghojo::Type::Copilot::SeatsCancelled> with the number of seats
marked. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#remove-users-from-the-copilot-subscription-for-an-organization>

=item * copilot/copilot-content-exclusion-for-organization

C<GET /orgs/{org}/copilot/content_exclusion>. Get an organization's
Copilot content exclusion rules. It takes the C<org> and returns a
list of L<Ghojo::Type::Organization::CopilotContentExclusion>, one for
each repository name, with the paths Copilot ignores. It leaves out any
comments in the rules, and of duplicate keys it keeps only the last.
Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-content-exclusion-management?apiVersion=2026-03-10#get-copilot-content-exclusion-rules-for-an-organization>

=item * copilot/copilot-enterprise-one-day-usage-metrics

C<GET /enterprises/{enterprise}/copilot/metrics/reports/enterprise-1-day>.
Get Copilot enterprise usage metrics for a specific day. It takes the
C<enterprise> slug and the C<day>, in C<YYYY-MM-DD> format, and returns
a L<Ghojo::Type::Copilot::UsageMetrics1DayReport> with the day and the
links to download that day's report. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-enterprise-usage-metrics-for-a-specific-day>

=item * copilot/copilot-enterprise-repos-one-day-report

C<GET /enterprises/{enterprise}/copilot/metrics/reports/repos-1-day>.
Get the Copilot enterprise repository report, the pull request metrics
for each repository, for a specific day. It takes the C<enterprise>
slug and the C<day>, in C<YYYY-MM-DD> format, and returns a
L<Ghojo::Type::Copilot::UsageMetrics1DayReport> with the links to
download the report. GitHub answers 204 when there is no report for
that day. This response returns no message body. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-enterprise-repository-report-for-a-specific-day>

=item * copilot/copilot-enterprise-usage-metrics

C<GET /enterprises/{enterprise}/copilot/metrics/reports/enterprise-28-day/latest>.
Get Copilot enterprise usage metrics for the latest 28 days. It takes
the C<enterprise> slug and returns a
L<Ghojo::Type::Copilot::UsageMetrics28DayReport> with the first and
last days of the report and the links to download it. Not implemented
yet.

L<https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-enterprise-usage-metrics>

=item * copilot/copilot-enterprise-user-teams-one-day-report

C<GET /enterprises/{enterprise}/copilot/metrics/reports/user-teams-1-day>.
Get the Copilot enterprise user-teams report, which pairs each user
with their teams, for a specific day. It takes the C<enterprise> slug
and the C<day>, in C<YYYY-MM-DD> format, and returns a
L<Ghojo::Type::Copilot::UsageMetrics1DayReport> with the links to
download the report. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-enterprise-user-teams-report-for-a-specific-day>

=item * copilot/copilot-organization-one-day-usage-metrics

C<GET /orgs/{org}/copilot/metrics/reports/organization-1-day>. Get
Copilot organization usage metrics for a specific day. It takes the
C<org> and the C<day>, in C<YYYY-MM-DD> format, and returns a
L<Ghojo::Type::Copilot::UsageMetrics1DayReport> with the links to
download the report. GitHub answers 204 when there is no report for
that day. This response returns no message body. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-organization-usage-metrics-for-a-specific-day>

=item * copilot/copilot-organization-repos-one-day-report

C<GET /orgs/{org}/copilot/metrics/reports/repos-1-day>. Get the
Copilot organization repository report, the pull request metrics for
each repository, for a specific day. It takes the C<org> and the
C<day>, in C<YYYY-MM-DD> format, and returns a
L<Ghojo::Type::Copilot::UsageMetrics1DayReport> with the links to
download the report. GitHub answers 204 when there is no report for
that day. This response returns no message body. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-organization-repository-report-for-a-specific-day>

=item * copilot/copilot-organization-usage-metrics

C<GET /orgs/{org}/copilot/metrics/reports/organization-28-day/latest>.
Get Copilot organization usage metrics for the latest 28 days. It
takes the C<org> and returns a
L<Ghojo::Type::Copilot::UsageMetrics28DayReport> with the first and
last days of the report and the links to download it. Not implemented
yet.

L<https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-organization-usage-metrics>

=item * copilot/copilot-organization-user-teams-one-day-report

C<GET /orgs/{org}/copilot/metrics/reports/user-teams-1-day>. Get the
Copilot organization user-teams report, which pairs each user with
their teams, for a specific day. It takes the C<org> and the C<day>,
in C<YYYY-MM-DD> format, and returns a
L<Ghojo::Type::Copilot::UsageMetrics1DayReport> with the links to
download the report. GitHub answers 204 when there is no report for
that day. This response returns no message body. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-organization-user-teams-report-for-a-specific-day>

=item * copilot/copilot-organization-users-one-day-usage-metrics

C<GET /orgs/{org}/copilot/metrics/reports/users-1-day>. Get the
organization's per-user Copilot usage metrics for a specific day. It
takes the C<org> and the C<day>, in C<YYYY-MM-DD> format, and returns
a L<Ghojo::Type::Copilot::UsageMetrics1DayReport> with the links to
download the report. GitHub answers 204 when there is no report for
that day. This response returns no message body. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-organization-users-usage-metrics-for-a-specific-day>

=item * copilot/copilot-organization-users-usage-metrics

C<GET /orgs/{org}/copilot/metrics/reports/users-28-day/latest>. Get
the organization's per-user Copilot usage metrics for the latest 28
days. It takes the C<org> and returns a
L<Ghojo::Type::Copilot::UsageMetrics28DayReport> with the links to
download the report. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-organization-users-usage-metrics>

=item * copilot/copilot-users-one-day-usage-metrics

C<GET /enterprises/{enterprise}/copilot/metrics/reports/users-1-day>.
Get the enterprise's per-user Copilot usage metrics for a specific
day. It takes the C<enterprise> slug and the C<day>, in C<YYYY-MM-DD>
format, and returns a L<Ghojo::Type::Copilot::UsageMetrics1DayReport>
with the links to download the report. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-users-usage-metrics-for-a-specific-day>

=item * copilot/copilot-users-usage-metrics

C<GET /enterprises/{enterprise}/copilot/metrics/reports/users-28-day/latest>.
Get the enterprise's per-user Copilot usage metrics for the latest 28
days. It takes the C<enterprise> slug and returns a
L<Ghojo::Type::Copilot::UsageMetrics28DayReport> with the links to
download the report. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-users-usage-metrics>

=item * copilot/delete-copilot-team-customizations

C<DELETE /orgs/{org}/teams/{team_slug}/copilot/customizations>. Delete
a team's Copilot customization document. It takes the C<org> and the
C<team_slug>, and succeeds even if the team had no document. This
response returns no message body. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-team-customizations?apiVersion=2026-03-10#delete-copilot-customizations-for-a-team>

=item * copilot/disable-copilot-coding-agent-for-repository-in-organization

C<DELETE /orgs/{org}/copilot/coding-agent/permissions/repositories/{repository_id}>.
Remove a repository from the ones that can use the Copilot cloud
agent, when the organization's policy is C<selected>. It takes the
C<org> and the C<repository_id>. This response returns no message
body. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#disable-a-repository-for-copilot-cloud-agent-in-an-organization>

=item * copilot/enable-copilot-coding-agent-for-repository-in-organization

C<PUT /orgs/{org}/copilot/coding-agent/permissions/repositories/{repository_id}>.
Add a repository to the ones that can use the Copilot cloud agent,
when the organization's policy is C<selected>. It takes the C<org> and
the C<repository_id>. This response returns no message body. Not
implemented yet.

L<https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#enable-a-repository-for-copilot-cloud-agent-in-an-organization>

=item * copilot/get-copilot-cloud-agent-configuration

C<GET /repos/{owner}/{repo}/copilot/cloud-agent/configuration>. Get a
repository's Copilot cloud agent configuration: its MCP servers, the
review tools it runs, whether its pull requests need Actions workflow
approval, its firewall settings, and its automation settings. It takes
the C<owner> and C<repo>, and returns a
L<Ghojo::Type::Repository::CopilotCloudAgentConfiguration>. Not
implemented yet.

L<https://docs.github.com/rest/copilot/copilot-cloud-agent-management?apiVersion=2026-03-10#get-copilot-cloud-agent-configuration-for-a-repository>

=item * copilot/get-copilot-coding-agent-permissions-organization

C<GET /orgs/{org}/copilot/coding-agent/permissions>. Get which of an
organization's repositories can use the Copilot cloud agent. It takes
the C<org> and returns a
L<Ghojo::Type::Organization::CopilotCodingAgentPermissions>, whose
C<enabled_repositories> is C<all>, C<selected> or C<none>. Not
implemented yet.

L<https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#get-copilot-cloud-agent-permissions-for-an-organization>

=item * copilot/get-copilot-organization-details

C<GET /orgs/{org}/copilot/billing>. Get an organization's Copilot
subscription: its seat counts and its Copilot policies. It takes the
C<org> and returns a L<Ghojo::Type::Organization::CopilotDetails>. Not
implemented yet.

L<https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#get-copilot-seat-information-and-settings-for-an-organization>

=item * copilot/get-copilot-seat-details-for-user

C<GET /orgs/{org}/members/{username}/copilot>. Get an organization
member's Copilot seat, with their latest Copilot activity. It takes
the C<org> and the C<username>, and returns a
L<Ghojo::Type::Organization::CopilotSeat>. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#get-copilot-seat-assignment-details-for-a-user>

=item * copilot/get-copilot-team-customizations

C<GET /orgs/{org}/teams/{team_slug}/copilot/customizations>. Get a
team's Copilot customization document: the plugins assigned to the
team and the extra plugin marketplaces it can use. It takes the C<org>
and the C<team_slug>, and returns a
L<Ghojo::Type::Organization::Team::CopilotCustomizations>. It fails
if the team has no customization document. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-team-customizations?apiVersion=2026-03-10#get-copilot-customizations-for-a-team>

=item * copilot/get-enterprise-code-review-policy

C<GET /enterprises/{enterprise}/copilot/policies/code-review>. Get the
Copilot code review policy an enterprise has set. It takes the
C<enterprise> slug and returns a
L<Ghojo::Type::Enterprise::CopilotCodeReviewPolicy>, whose
C<policy_state> is undefined if the enterprise hasn't set one. Not
implemented yet.

L<https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-the-copilot-code-review-policy-for-an-enterprise>

=item * copilot/get-organization-code-review-policy

C<GET /orgs/{org}/copilot/policies/code-review>. Get an organization's
Copilot code review policy. It takes the C<org> and returns a
L<Ghojo::Type::Organization::CopilotCodeReviewPolicy> with the
organization's own setting, the one that applies after the
enterprise's policy, whether the organization can change it, and
whether the enterprise or the organization manages it. Not
implemented yet.

L<https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-the-copilot-code-review-policy-for-an-organization>

=item * copilot/get-organization-code-review-runner

C<GET /orgs/{org}/copilot/code-review/runner>. Get the runner
configuration Copilot code review uses for an organization. It takes
the C<org> and returns a
L<Ghojo::Type::Organization::CopilotCodeReviewRunner>. Until the
organization sets one, this is the Copilot cloud agent's
configuration, and C<configured_by> is C<coding_agent>. Not
implemented yet.

L<https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-the-copilot-code-review-runner-configuration-for-an-organization>

=item * copilot/get-organization-code-review-settings

C<GET /orgs/{org}/copilot/code-review/settings>. Get an organization's
Copilot code review settings: the default review effort for its
repositories and the review efforts it can choose from. It takes the
C<org> and returns a
L<Ghojo::Type::Organization::CopilotCodeReviewSettings>. Not
implemented yet.

L<https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-copilot-code-review-settings-for-an-organization>

=item * copilot/get-repository-code-review-settings

C<GET /repos/{owner}/{repo}/copilot/code-review/settings>. Get a
repository's Copilot code review settings, which tune how Copilot
reviews its pull requests but don't turn reviews on. It takes the
C<owner> and C<repo>, and returns a
L<Ghojo::Type::Repository::CopilotCodeReviewSettings>. Not implemented
yet.

L<https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-copilot-code-review-settings-for-a-repository>

=item * copilot/list-copilot-coding-agent-selected-repositories-for-organization

C<GET /orgs/{org}/copilot/coding-agent/permissions/repositories>. List
the repositories selected to use the Copilot cloud agent, when the
organization's policy is C<selected>. It takes the C<org> and returns
a paged list of L<Ghojo::Type::Repository>. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#list-repositories-enabled-for-copilot-cloud-agent-in-an-organization>

=item * copilot/list-copilot-seats

C<GET /orgs/{org}/copilot/billing/seats>. List the Copilot seats an
organization is billed for. It takes the C<org> and returns a paged
list of L<Ghojo::Type::Organization::CopilotSeat>. A page holds up to
50 seats unless C<per_page> says otherwise. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#list-all-copilot-seat-assignments-for-an-organization>

=item * copilot/remove-organizations-from-enterprise-coding-agent-policy

C<DELETE /enterprises/{enterprise}/copilot/policies/coding_agent/organizations>.
Turn off the Copilot cloud agent for some of an enterprise's
organizations. The enterprise's policy must be
C<enabled_for_selected_orgs>. It takes the C<enterprise> slug and
either or both of C<organizations>, an array reference of organization
logins, and C<custom_properties>, an array reference of hash
references with a C<property_name> and an array reference of
C<values> to match. This response returns no message body. Not
implemented yet.

L<https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#remove-organizations-from-the-enterprise-coding-agent-policy>

=item * copilot/set-copilot-coding-agent-permissions-organization

C<PUT /orgs/{org}/copilot/coding-agent/permissions>. Set which of an
organization's repositories can use the Copilot cloud agent. It takes
the C<org> and C<enabled_repositories>: C<all>, C<selected> or
C<none>. This response returns no message body. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#set-copilot-cloud-agent-permissions-for-an-organization>

=item * copilot/set-copilot-coding-agent-selected-repositories-for-organization

C<PUT /orgs/{org}/copilot/coding-agent/permissions/repositories>.
Replace the list of repositories that can use the Copilot cloud agent,
when the organization's policy is C<selected>. It takes the C<org> and
C<selected_repository_ids>, an array reference of repository IDs. This
response returns no message body. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#set-selected-repositories-for-copilot-cloud-agent-in-an-organization>

=item * copilot/set-copilot-content-exclusion-for-organization

C<PUT /orgs/{org}/copilot/content_exclusion>. Set an organization's
Copilot content exclusion rules. It takes the C<org>, and the rules
as the whole request body: each key is a repository name and each
value an array reference of paths to exclude, or of hash references
with an C<ifAnyMatch> or C<ifNoneMatch> array reference of patterns.
It removes any comments in the existing rules, and of duplicate keys
it keeps only the last. It returns a
L<Ghojo::Type::Copilot::ContentExclusionMessage>. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-content-exclusion-management?apiVersion=2026-03-10#set-copilot-content-exclusion-rules-for-an-organization>

=item * copilot/set-copilot-team-customizations

C<PUT /orgs/{org}/teams/{team_slug}/copilot/customizations>. Replace a
team's whole Copilot customization document, creating it if there is
none. It takes the C<org>, the C<team_slug>, and optionally
C<pluginAssignments>, a hash reference keyed by C<PLUGIN@MARKETPLACE>,
and C<extraKnownMarketplaces>, a hash reference keyed by marketplace
name. Anything left out is removed. It returns the new
L<Ghojo::Type::Organization::Team::CopilotCustomizations>. Not
implemented yet.

L<https://docs.github.com/rest/copilot/copilot-team-customizations?apiVersion=2026-03-10#set-copilot-customizations-for-a-team>

=item * copilot/set-enterprise-code-review-policy

C<PUT /enterprises/{enterprise}/copilot/policies/code-review>. Set the
Copilot code review policy for an enterprise. It takes the
C<enterprise> slug and C<policy_state>: C<enabled_for_all_organizations>,
C<disabled_for_all_organizations> or
C<configured_by_organization_admins>. This response returns no
message body. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#set-the-copilot-code-review-policy-for-an-enterprise>

=item * copilot/set-enterprise-coding-agent-policy

C<PUT /enterprises/{enterprise}/copilot/policies/coding_agent>. Set the
Copilot cloud agent policy for an enterprise. It takes the
C<enterprise> slug and C<policy_state>: C<enabled_for_all_orgs>,
C<disabled_for_all_orgs>, C<enabled_for_selected_orgs> or
C<configured_by_org_admins>. This response returns no message body.
Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#set-the-coding-agent-policy-for-an-enterprise>

=item * copilot/set-organization-code-review-policy

C<PUT /orgs/{org}/copilot/policies/code-review>. Set an organization's
Copilot code review policy. It takes the C<org> and C<state>,
C<enabled> or C<disabled>. This response returns no message body. It
fails if the enterprise manages the policy. Not implemented yet.

L<https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#set-the-copilot-code-review-policy-for-an-organization>

=item * copilot/set-organization-code-review-runner

C<PUT /orgs/{org}/copilot/code-review/runner>. Set the runner
configuration Copilot code review uses for an organization. It takes
the C<org> and C<runner_type>, C<standard> or C<labeled>. A C<labeled>
runner also needs C<runner_labels>, an array reference of labels, or
C<runner_group_name>, or both; a C<standard> runner takes neither. It
can also take C<allow_repository_customization>, true to let
repositories use their own runner. It returns the new
L<Ghojo::Type::Organization::CopilotCodeReviewRunner>. Not implemented
yet.

L<https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#set-the-copilot-code-review-runner-configuration-for-an-organization>

=item * copilot/update-organization-code-review-settings

C<PATCH /orgs/{org}/copilot/code-review/settings>. Update an
organization's Copilot code review settings. It takes the C<org> and
an optional C<default_review_effort>, one of the efforts the settings
list as available, or C<inherit> to clear the organization's value.
It returns the updated
L<Ghojo::Type::Organization::CopilotCodeReviewSettings>. Not
implemented yet.

L<https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#update-copilot-code-review-settings-for-an-organization>

=item * copilot/update-repository-code-review-settings

C<PATCH /repos/{owner}/{repo}/copilot/code-review/settings>. Update a
repository's Copilot code review settings. It takes the C<owner> and
C<repo>, and any of: C<review_effort>, one of the efforts the settings
list as available, or C<inherit> to clear the repository's value;
C<severity_filter>, C<no_filter>, C<low> or C<low_and_medium>;
C<custom_instructions_enabled>; C<mcp_enabled>; and
C<cross_repo_context_enabled>. It returns the updated
L<Ghojo::Type::Repository::CopilotCodeReviewSettings>. Not implemented
yet.

L<https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#update-copilot-code-review-settings-for-a-repository>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<copilot> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
