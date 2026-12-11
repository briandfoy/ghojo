package Ghojo::Plumbing::Repos;
use v5.40;

my %Endpoints = (
	'repos/accept-invitation-for-authenticated-user' => {
		method      => 'PATCH',
		path        => '/user/repository_invitations/{invitation_id}',
		parameters  => [
			{ name => 'invitation_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Accept a repository invitation',
		docs        => 'https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#accept-a-repository-invitation',
		},
	'repos/add-app-access-restrictions' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			{ name => 'apps',   in => 'body', type => 'array',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::App',
		scopes      => [],
		summary     => 'Add app access restrictions',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#add-app-access-restrictions',
		},
	'repos/add-collaborator' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/collaborators/{username}',
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string', required => true  },
			{ name => 'repo',       in => 'path', type => 'string', required => true  },
			{ name => 'username',   in => 'path', type => 'string', required => true  },
			{ name => 'permission', in => 'body', type => 'string', required => false },
			],
		success     => [ 201, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ], 204 => [] },
		returns     => 'Ghojo::Type::Repository::Invitation',
		scopes      => [],
		summary     => 'Add a repository collaborator',
		docs        => 'https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#add-a-repository-collaborator',
		},
	'repos/add-status-check-contexts' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts',
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string', required => true },
			{ name => 'repo',     in => 'path', type => 'string', required => true },
			{ name => 'branch',   in => 'path', type => 'string', required => true },
			{ name => 'contexts', in => 'body', type => 'array',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		list        => true,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Value::String',
		scopes      => [],
		summary     => 'Add status check contexts',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#add-status-check-contexts',
		},
	'repos/add-team-access-restrictions' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			{ name => 'teams',  in => 'body', type => 'array',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team',
		scopes      => [],
		summary     => 'Add team access restrictions',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#add-team-access-restrictions',
		},
	'repos/add-user-access-restrictions' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			{ name => 'users',  in => 'body', type => 'array',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'Add user access restrictions',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#add-user-access-restrictions',
		},
	'repos/cancel-pages-deployment' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}/cancel',
		parameters  => [
			{ name => 'owner',               in => 'path', type => 'string', required => true },
			{ name => 'repo',                in => 'path', type => 'string', required => true },
			{ name => 'pages_deployment_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Cancel a GitHub Pages deployment',
		docs        => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#cancel-a-github-pages-deployment',
		},
	'repos/check-automated-security-fixes' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/automated-security-fixes',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::AutomatedSecurityFixes',
		scopes      => [],
		summary     => 'Check if Dependabot security updates are enabled for a repository',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-dependabot-security-updates-are-enabled-for-a-repository',
		},
	'repos/check-collaborator' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/collaborators/{username}',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string', required => true },
			{ name => 'repo',     in => 'path', type => 'string', required => true },
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 204, 404 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 404 => [] },
		returns     => 'boolean',
		scopes      => [ 'read:org', 'repo' ],
		summary     => 'Check if a user is a repository collaborator',
		docs        => 'https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#check-if-a-user-is-a-repository-collaborator',
		},
	'repos/check-immutable-releases' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/immutable-releases',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::ImmutableReleases',
		scopes      => [],
		summary     => 'Check if immutable releases are enabled for a repository',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-immutable-releases-are-enabled-for-a-repository',
		},
	'repos/check-private-vulnerability-reporting' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/private-vulnerability-reporting',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PrivateVulnerabilityReporting',
		scopes      => [],
		summary     => 'Check if private vulnerability reporting is enabled for a repository',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-private-vulnerability-reporting-is-enabled-for-a-repository',
		},
	'repos/check-vulnerability-alerts' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/vulnerability-alerts',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 204, 404 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 404 => [] },
		returns     => 'boolean',
		scopes      => [],
		summary     => 'Check if vulnerability alerts are enabled for a repository',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-vulnerability-alerts-are-enabled-for-a-repository',
		},
	'repos/codeowners-errors' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/codeowners/errors',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path',  type => 'string', required => true  },
			{ name => 'repo',  in => 'path',  type => 'string', required => true  },
			{ name => 'ref',   in => 'query', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CodeownersErrors',
		scopes      => [],
		summary     => 'List CODEOWNERS errors',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-codeowners-errors',
		},
	'repos/compare-commits' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/compare/{basehead}',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'basehead', in => 'path',  type => 'string',  required => true  },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => {
			200 => [ 'application/json', 'application/vnd.github.diff', 'application/vnd.github.patch' ],
			},
		returns     => 'Ghojo::Type::Repository::Comparison',
		scopes      => [],
		summary     => 'Compare two commits',
		docs        => 'https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#compare-two-commits',
		},
	'repos/create-attestation' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/attestations',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'bundle', in => 'body', type => 'object', required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Attestation::CreateResult',
		scopes      => [],
		summary     => 'Create an attestation',
		docs        => 'https://docs.github.com/rest/repos/attestations?apiVersion=2026-03-10#create-an-attestation',
		},
	'repos/create-autolink' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/autolinks',
		parameters  => [
			{ name => 'owner',           in => 'path', type => 'string',  required => true  },
			{ name => 'repo',            in => 'path', type => 'string',  required => true  },
			{ name => 'key_prefix',      in => 'body', type => 'string',  required => true  },
			{ name => 'url_template',    in => 'body', type => 'string',  required => true  },
			{ name => 'is_alphanumeric', in => 'body', type => 'boolean', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Autolink',
		scopes      => [],
		summary     => 'Create an autolink reference for a repository',
		docs        => 'https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#create-an-autolink-reference-for-a-repository',
		},
	'repos/create-commit-comment' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/commits/{commit_sha}/comments',
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true  },
			{ name => 'repo',       in => 'path', type => 'string',  required => true  },
			{ name => 'commit_sha', in => 'path', type => 'string',  required => true  },
			{ name => 'body',       in => 'body', type => 'string',  required => true  },
			{ name => 'path',       in => 'body', type => 'string',  required => false },
			{ name => 'position',   in => 'body', type => 'integer', required => false },
			{ name => 'line',       in => 'body', type => 'integer', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Commit::Comment',
		scopes      => [],
		summary     => 'Create a commit comment',
		docs        => 'https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#create-a-commit-comment',
		},
	'repos/create-commit-signature-protection' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/required_signatures',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Branch::Protection::AdminEnforced',
		scopes      => [],
		summary     => 'Create commit signature protection',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#create-commit-signature-protection',
		},
	'repos/create-commit-status' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/statuses/{sha}',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string', required => true  },
			{ name => 'repo',        in => 'path', type => 'string', required => true  },
			{ name => 'sha',         in => 'path', type => 'string', required => true  },
			{ name => 'state',       in => 'body', type => 'string', required => true  },
			{ name => 'target_url',  in => 'body', type => 'string', required => false },
			{ name => 'description', in => 'body', type => 'string', required => false },
			{ name => 'context',     in => 'body', type => 'string', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Commit::Status',
		scopes      => [],
		summary     => 'Create a commit status',
		docs        => 'https://docs.github.com/rest/commits/statuses?apiVersion=2026-03-10#create-a-commit-status',
		},
	'repos/create-deploy-key' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/keys',
		parameters  => [
			{ name => 'owner',     in => 'path', type => 'string',  required => true  },
			{ name => 'repo',      in => 'path', type => 'string',  required => true  },
			{ name => 'title',     in => 'body', type => 'string',  required => false },
			{ name => 'key',       in => 'body', type => 'string',  required => true  },
			{ name => 'read_only', in => 'body', type => 'boolean', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::DeployKey',
		scopes      => [],
		summary     => 'Create a deploy key',
		docs        => 'https://docs.github.com/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10#create-a-deploy-key',
		},
	'repos/create-deployment' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/deployments',
		parameters  => [
			{ name => 'owner',                  in => 'path', type => 'string',  required => true  },
			{ name => 'repo',                   in => 'path', type => 'string',  required => true  },
			{ name => 'ref',                    in => 'body', type => 'string',  required => true  },
			{ name => 'task',                   in => 'body', type => 'string',  required => false },
			{ name => 'auto_merge',             in => 'body', type => 'boolean', required => false },
			{ name => 'required_contexts',      in => 'body', type => 'array',   required => false },
			{ name => 'payload',                in => 'body', type => 'object',  required => false },
			{ name => 'environment',            in => 'body', type => 'string',  required => false },
			{ name => 'description',            in => 'body', type => 'string',  required => false },
			{ name => 'transient_environment',  in => 'body', type => 'boolean', required => false },
			{ name => 'production_environment', in => 'body', type => 'boolean', required => false },
			],
		success     => [ 201, 202 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ], 202 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Deployment',
		scopes      => [ 'repo_deployment' ],
		summary     => 'Create a deployment',
		docs        => 'https://docs.github.com/rest/deployments/deployments?apiVersion=2026-03-10#create-a-deployment',
		},
	'repos/create-deployment-branch-policy' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies',
		parameters  => [
			{ name => 'owner',            in => 'path', type => 'string', required => true  },
			{ name => 'repo',             in => 'path', type => 'string', required => true  },
			{ name => 'environment_name', in => 'path', type => 'string', required => true  },
			{ name => 'name',             in => 'body', type => 'string', required => true  },
			{ name => 'type',             in => 'body', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Environment::BranchPolicy',
		scopes      => [ 'repo' ],
		summary     => 'Create a deployment branch policy',
		docs        => 'https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#create-a-deployment-branch-policy',
		},
	'repos/create-deployment-protection-rule' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules',
		parameters  => [
			{ name => 'owner',            in => 'path', type => 'string',  required => true  },
			{ name => 'repo',             in => 'path', type => 'string',  required => true  },
			{ name => 'environment_name', in => 'path', type => 'string',  required => true  },
			{ name => 'integration_id',   in => 'body', type => 'integer', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Environment::DeploymentProtectionRule',
		scopes      => [ 'repo' ],
		summary     => 'Create a custom deployment protection rule on an environment',
		docs        => 'https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#create-a-custom-deployment-protection-rule-on-an-environment',
		},
	'repos/create-deployment-status' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/deployments/{deployment_id}/statuses',
		parameters  => [
			{ name => 'owner',           in => 'path', type => 'string',  required => true  },
			{ name => 'repo',            in => 'path', type => 'string',  required => true  },
			{ name => 'deployment_id',   in => 'path', type => 'integer', required => true  },
			{ name => 'state',           in => 'body', type => 'string',  required => true  },
			{ name => 'target_url',      in => 'body', type => 'string',  required => false },
			{ name => 'log_url',         in => 'body', type => 'string',  required => false },
			{ name => 'description',     in => 'body', type => 'string',  required => false },
			{ name => 'environment',     in => 'body', type => 'string',  required => false },
			{ name => 'environment_url', in => 'body', type => 'string',  required => false },
			{ name => 'auto_inactive',   in => 'body', type => 'boolean', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Deployment::Status',
		scopes      => [ 'repo_deployment' ],
		summary     => 'Create a deployment status',
		docs        => 'https://docs.github.com/rest/deployments/statuses?apiVersion=2026-03-10#create-a-deployment-status',
		},
	'repos/create-dispatch-event' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/dispatches',
		parameters  => [
			{ name => 'owner',          in => 'path', type => 'string', required => true  },
			{ name => 'repo',           in => 'path', type => 'string', required => true  },
			{ name => 'event_type',     in => 'body', type => 'string', required => true  },
			{ name => 'client_payload', in => 'body', type => 'object', required => false },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Create a repository dispatch event',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#create-a-repository-dispatch-event',
		},
	'repos/create-for-authenticated-user' => {
		method      => 'POST',
		path        => '/user/repos',
		parameters  => [
			{ name => 'name',                        in => 'body', type => 'string',  required => true  },
			{ name => 'description',                 in => 'body', type => 'string',  required => false },
			{ name => 'homepage',                    in => 'body', type => 'string',  required => false },
			{ name => 'private',                     in => 'body', type => 'boolean', required => false },
			{ name => 'has_issues',                  in => 'body', type => 'boolean', required => false },
			{ name => 'has_projects',                in => 'body', type => 'boolean', required => false },
			{ name => 'has_wiki',                    in => 'body', type => 'boolean', required => false },
			{ name => 'has_discussions',             in => 'body', type => 'boolean', required => false },
			{ name => 'team_id',                     in => 'body', type => 'integer', required => false },
			{ name => 'auto_init',                   in => 'body', type => 'boolean', required => false },
			{ name => 'gitignore_template',          in => 'body', type => 'string',  required => false },
			{ name => 'license_template',            in => 'body', type => 'string',  required => false },
			{ name => 'allow_squash_merge',          in => 'body', type => 'boolean', required => false },
			{ name => 'allow_merge_commit',          in => 'body', type => 'boolean', required => false },
			{ name => 'allow_rebase_merge',          in => 'body', type => 'boolean', required => false },
			{ name => 'allow_auto_merge',            in => 'body', type => 'boolean', required => false },
			{ name => 'delete_branch_on_merge',      in => 'body', type => 'boolean', required => false },
			{ name => 'squash_merge_commit_title',   in => 'body', type => 'string',  required => false },
			{ name => 'squash_merge_commit_message', in => 'body', type => 'string',  required => false },
			{ name => 'merge_commit_title',          in => 'body', type => 'string',  required => false },
			{ name => 'merge_commit_message',        in => 'body', type => 'string',  required => false },
			{ name => 'has_downloads',               in => 'body', type => 'boolean', required => false },
			{ name => 'is_template',                 in => 'body', type => 'boolean', required => false },
			{ name => 'hash_algorithm',              in => 'body', type => 'string',  required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [ 'public_repo' ],
		private_scopes => [ 'repo' ],
		summary     => 'Create a repository for the authenticated user',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#create-a-repository-for-the-authenticated-user',
		},
	'repos/create-fork' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/forks',
		parameters  => [
			{ name => 'owner',               in => 'path', type => 'string',  required => true  },
			{ name => 'repo',                in => 'path', type => 'string',  required => true  },
			{ name => 'organization',        in => 'body', type => 'string',  required => false },
			{ name => 'name',                in => 'body', type => 'string',  required => false },
			{ name => 'default_branch_only', in => 'body', type => 'boolean', required => false },
			],
		success     => [ 202 ],
		pages       => false,
		list_key    => undef,
		media_types => { 202 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'Create a fork',
		docs        => 'https://docs.github.com/rest/repos/forks?apiVersion=2026-03-10#create-a-fork',
		},
	'repos/create-in-org' => {
		method      => 'POST',
		path        => '/orgs/{org}/repos',
		parameters  => [
			{ name => 'org',                            in => 'path', type => 'string',  required => true  },
			{ name => 'name',                           in => 'body', type => 'string',  required => true  },
			{ name => 'description',                    in => 'body', type => 'string',  required => false },
			{ name => 'homepage',                       in => 'body', type => 'string',  required => false },
			{ name => 'private',                        in => 'body', type => 'boolean', required => false },
			{ name => 'visibility',                     in => 'body', type => 'string',  required => false },
			{ name => 'has_issues',                     in => 'body', type => 'boolean', required => false },
			{ name => 'has_projects',                   in => 'body', type => 'boolean', required => false },
			{ name => 'has_wiki',                       in => 'body', type => 'boolean', required => false },
			{ name => 'has_downloads',                  in => 'body', type => 'boolean', required => false },
			{ name => 'is_template',                    in => 'body', type => 'boolean', required => false },
			{ name => 'team_id',                        in => 'body', type => 'integer', required => false },
			{ name => 'auto_init',                      in => 'body', type => 'boolean', required => false },
			{ name => 'gitignore_template',             in => 'body', type => 'string',  required => false },
			{ name => 'license_template',               in => 'body', type => 'string',  required => false },
			{ name => 'allow_squash_merge',             in => 'body', type => 'boolean', required => false },
			{ name => 'allow_merge_commit',             in => 'body', type => 'boolean', required => false },
			{ name => 'allow_rebase_merge',             in => 'body', type => 'boolean', required => false },
			{ name => 'allow_auto_merge',               in => 'body', type => 'boolean', required => false },
			{ name => 'delete_branch_on_merge',         in => 'body', type => 'boolean', required => false },
			{ name => 'use_squash_pr_title_as_default', in => 'body', type => 'boolean', required => false },
			{ name => 'squash_merge_commit_title',      in => 'body', type => 'string',  required => false },
			{ name => 'squash_merge_commit_message',    in => 'body', type => 'string',  required => false },
			{ name => 'merge_commit_title',             in => 'body', type => 'string',  required => false },
			{ name => 'merge_commit_message',           in => 'body', type => 'string',  required => false },
			{ name => 'hash_algorithm',                 in => 'body', type => 'string',  required => false },
			{ name => 'custom_properties',              in => 'body', type => 'object',  required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [ 'public_repo' ],
		private_scopes => [ 'repo' ],
		summary     => 'Create an organization repository',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#create-an-organization-repository',
		},
	'repos/create-or-update-environment' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/environments/{environment_name}',
		parameters  => [
			{ name => 'owner',                    in => 'path', type => 'string',  required => true  },
			{ name => 'repo',                     in => 'path', type => 'string',  required => true  },
			{ name => 'environment_name',         in => 'path', type => 'string',  required => true  },
			{ name => 'wait_timer',               in => 'body', type => 'integer', required => false },
			{ name => 'prevent_self_review',      in => 'body', type => 'boolean', required => false },
			{ name => 'reviewers',                in => 'body', type => 'array',   required => false },
			{ name => 'deployment_branch_policy', in => 'body', type => 'object',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Environment',
		scopes      => [ 'repo' ],
		summary     => 'Create or update an environment',
		docs        => 'https://docs.github.com/rest/deployments/environments?apiVersion=2026-03-10#create-or-update-an-environment',
		},
	'repos/create-or-update-file-contents' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/contents/{path}',
		parameters  => [
			{ name => 'owner',     in => 'path', type => 'string', required => true  },
			{ name => 'repo',      in => 'path', type => 'string', required => true  },
			{ name => 'path',      in => 'path', type => 'string', required => true  },
			{ name => 'message',   in => 'body', type => 'string', required => true  },
			{ name => 'content',   in => 'body', type => 'string', required => true  },
			{ name => 'sha',       in => 'body', type => 'string', required => false },
			{ name => 'branch',    in => 'body', type => 'string', required => false },
			{ name => 'committer', in => 'body', type => 'object', required => false },
			{ name => 'author',    in => 'body', type => 'object', required => false },
			],
		success     => [ 200, 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Content::FileCommit',
		scopes      => [ 'repo' ],
		summary     => 'Create or update file contents',
		docs        => 'https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#create-or-update-file-contents',
		},
	'repos/create-org-ruleset' => {
		method      => 'POST',
		path        => '/orgs/{org}/rulesets',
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
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Ruleset',
		scopes      => [],
		summary     => 'Create an organization repository ruleset',
		docs        => 'https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#create-an-organization-repository-ruleset',
		},
	'repos/create-pages-deployment' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/pages/deployments',
		parameters  => [
			{ name => 'owner',               in => 'path', type => 'string', required => true  },
			{ name => 'repo',                in => 'path', type => 'string', required => true  },
			{ name => 'artifact_id',         in => 'body', type => 'number', required => false },
			{ name => 'artifact_url',        in => 'body', type => 'string', required => false },
			{ name => 'environment',         in => 'body', type => 'string', required => false },
			{ name => 'pages_build_version', in => 'body', type => 'string', required => true  },
			{ name => 'oidc_token',          in => 'body', type => 'string', required => true  },
			],
		any_of      => [ [ 'artifact_id' ], [ 'artifact_url' ] ],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Pages::Deployment',
		scopes      => [],
		summary     => 'Create a GitHub Pages deployment',
		docs        => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#create-a-github-pages-deployment',
		},
	'repos/create-pages-site' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/pages',
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string', required => true  },
			{ name => 'repo',       in => 'path', type => 'string', required => true  },
			{ name => 'build_type', in => 'body', type => 'string', required => false },
			{ name => 'source',     in => 'body', type => 'object', required => false },
			],
		any_of      => [ [ 'source' ], [ 'build_type' ] ],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Pages',
		scopes      => [ 'repo' ],
		summary     => 'Create a GitHub Pages site',
		docs        => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#create-a-apiname-pages-site',
		},
	'repos/create-release' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/releases',
		parameters  => [
			{ name => 'owner',                    in => 'path', type => 'string',  required => true  },
			{ name => 'repo',                     in => 'path', type => 'string',  required => true  },
			{ name => 'tag_name',                 in => 'body', type => 'string',  required => true  },
			{ name => 'target_commitish',         in => 'body', type => 'string',  required => false },
			{ name => 'name',                     in => 'body', type => 'string',  required => false },
			{ name => 'body',                     in => 'body', type => 'string',  required => false },
			{ name => 'draft',                    in => 'body', type => 'boolean', required => false },
			{ name => 'prerelease',               in => 'body', type => 'boolean', required => false },
			{ name => 'discussion_category_name', in => 'body', type => 'string',  required => false },
			{ name => 'generate_release_notes',   in => 'body', type => 'boolean', required => false },
			{ name => 'make_latest',              in => 'body', type => 'string',  required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Release',
		scopes      => [],
		summary     => 'Create a release',
		docs        => 'https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#create-a-release',
		},
	'repos/create-repo-ruleset' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/rulesets',
		parameters  => [
			{ name => 'owner',         in => 'path', type => 'string', required => true  },
			{ name => 'repo',          in => 'path', type => 'string', required => true  },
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
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Ruleset',
		scopes      => [],
		summary     => 'Create a repository ruleset',
		docs        => 'https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#create-a-repository-ruleset',
		},
	'repos/create-using-template' => {
		method      => 'POST',
		path        => '/repos/{template_owner}/{template_repo}/generate',
		parameters  => [
			{ name => 'template_owner',       in => 'path', type => 'string',  required => true  },
			{ name => 'template_repo',        in => 'path', type => 'string',  required => true  },
			{ name => 'owner',                in => 'body', type => 'string',  required => false },
			{ name => 'name',                 in => 'body', type => 'string',  required => true  },
			{ name => 'description',          in => 'body', type => 'string',  required => false },
			{ name => 'include_all_branches', in => 'body', type => 'boolean', required => false },
			{ name => 'private',              in => 'body', type => 'boolean', required => false },
			{ name => 'custom_properties',    in => 'body', type => 'object',  required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [ 'public_repo' ],
		private_scopes => [ 'repo' ],
		summary     => 'Create a repository using a template',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#create-a-repository-using-a-template',
		},
	'repos/create-webhook' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/hooks',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string',  required => true  },
			{ name => 'repo',   in => 'path', type => 'string',  required => true  },
			{ name => 'name',   in => 'body', type => 'string',  required => false },
			{ name => 'config', in => 'body', type => 'object',  required => false },
			{ name => 'events', in => 'body', type => 'array',   required => false },
			{ name => 'active', in => 'body', type => 'boolean', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Hook',
		scopes      => [],
		summary     => 'Create a repository webhook',
		docs        => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#create-a-repository-webhook',
		},
	'repos/custom-properties-for-repos-create-or-update-repository-values' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/properties/values',
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string', required => true },
			{ name => 'repo',       in => 'path', type => 'string', required => true },
			{ name => 'properties', in => 'body', type => 'array',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Create or update custom property values for a repository',
		docs        => 'https://docs.github.com/rest/repos/custom-properties?apiVersion=2026-03-10#create-or-update-custom-property-values-for-a-repository',
		},
	'repos/custom-properties-for-repos-get-repository-values' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/properties/values',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::CustomProperty::Value',
		scopes      => [],
		summary     => 'Get all custom property values for a repository',
		docs        => 'https://docs.github.com/rest/repos/custom-properties?apiVersion=2026-03-10#get-all-custom-property-values-for-a-repository',
		},
	'repos/decline-invitation-for-authenticated-user' => {
		method      => 'DELETE',
		path        => '/user/repository_invitations/{invitation_id}',
		parameters  => [
			{ name => 'invitation_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Decline a repository invitation',
		docs        => 'https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#decline-a-repository-invitation',
		},
	'repos/delete' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'delete_repo' ],
		summary     => 'Delete a repository',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#delete-a-repository',
		},
	'repos/delete-access-restrictions' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete access restrictions',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-access-restrictions',
		},
	'repos/delete-admin-branch-protection' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete admin branch protection',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-admin-branch-protection',
		},
	'repos/delete-an-environment' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/environments/{environment_name}',
		parameters  => [
			{ name => 'owner',            in => 'path', type => 'string', required => true },
			{ name => 'repo',             in => 'path', type => 'string', required => true },
			{ name => 'environment_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Delete an environment',
		docs        => 'https://docs.github.com/rest/deployments/environments?apiVersion=2026-03-10#delete-an-environment',
		},
	'repos/delete-autolink' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/autolinks/{autolink_id}',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'autolink_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete an autolink reference from a repository',
		docs        => 'https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#delete-an-autolink-reference-from-a-repository',
		},
	'repos/delete-branch-protection' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete branch protection',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-branch-protection',
		},
	'repos/delete-commit-comment' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/comments/{comment_id}',
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true },
			{ name => 'repo',       in => 'path', type => 'string',  required => true },
			{ name => 'comment_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a commit comment',
		docs        => 'https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#delete-a-commit-comment',
		},
	'repos/delete-commit-signature-protection' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/required_signatures',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete commit signature protection',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-commit-signature-protection',
		},
	'repos/delete-deploy-key' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/keys/{key_id}',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string',  required => true },
			{ name => 'repo',   in => 'path', type => 'string',  required => true },
			{ name => 'key_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a deploy key',
		docs        => 'https://docs.github.com/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10#delete-a-deploy-key',
		},
	'repos/delete-deployment' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/deployments/{deployment_id}',
		parameters  => [
			{ name => 'owner',         in => 'path', type => 'string',  required => true },
			{ name => 'repo',          in => 'path', type => 'string',  required => true },
			{ name => 'deployment_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'repo_deployment' ],
		summary     => 'Delete a deployment',
		docs        => 'https://docs.github.com/rest/deployments/deployments?apiVersion=2026-03-10#delete-a-deployment',
		},
	'repos/delete-deployment-branch-policy' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}',
		parameters  => [
			{ name => 'owner',            in => 'path', type => 'string',  required => true },
			{ name => 'repo',             in => 'path', type => 'string',  required => true },
			{ name => 'environment_name', in => 'path', type => 'string',  required => true },
			{ name => 'branch_policy_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Delete a deployment branch policy',
		docs        => 'https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#delete-a-deployment-branch-policy',
		},
	'repos/delete-file' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/contents/{path}',
		parameters  => [
			{ name => 'owner',     in => 'path', type => 'string', required => true  },
			{ name => 'repo',      in => 'path', type => 'string', required => true  },
			{ name => 'path',      in => 'path', type => 'string', required => true  },
			{ name => 'message',   in => 'body', type => 'string', required => true  },
			{ name => 'sha',       in => 'body', type => 'string', required => true  },
			{ name => 'branch',    in => 'body', type => 'string', required => false },
			{ name => 'committer', in => 'body', type => 'object', required => false },
			{ name => 'author',    in => 'body', type => 'object', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Content::FileCommit',
		scopes      => [],
		summary     => 'Delete a file',
		docs        => 'https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#delete-a-file',
		},
	'repos/delete-invitation' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/invitations/{invitation_id}',
		parameters  => [
			{ name => 'owner',         in => 'path', type => 'string',  required => true },
			{ name => 'repo',          in => 'path', type => 'string',  required => true },
			{ name => 'invitation_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a repository invitation',
		docs        => 'https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#delete-a-repository-invitation',
		},
	'repos/delete-org-ruleset' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/rulesets/{ruleset_id}',
		parameters  => [
			{ name => 'org',        in => 'path', type => 'string',  required => true },
			{ name => 'ruleset_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete an organization repository ruleset',
		docs        => 'https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#delete-an-organization-repository-ruleset',
		},
	'repos/delete-pages-site' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/pages',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Delete a GitHub Pages site',
		docs        => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#delete-a-apiname-pages-site',
		},
	'repos/delete-pull-request-review-protection' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete pull request review protection',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-pull-request-review-protection',
		},
	'repos/delete-release' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/releases/{release_id}',
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true },
			{ name => 'repo',       in => 'path', type => 'string',  required => true },
			{ name => 'release_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a release',
		docs        => 'https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#delete-a-release',
		},
	'repos/delete-release-asset' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/releases/assets/{asset_id}',
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string',  required => true },
			{ name => 'repo',     in => 'path', type => 'string',  required => true },
			{ name => 'asset_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a release asset',
		docs        => 'https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#delete-a-release-asset',
		},
	'repos/delete-repo-ruleset' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/rulesets/{ruleset_id}',
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true },
			{ name => 'repo',       in => 'path', type => 'string',  required => true },
			{ name => 'ruleset_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a repository ruleset',
		docs        => 'https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#delete-a-repository-ruleset',
		},
	'repos/delete-webhook' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/hooks/{hook_id}',
		parameters  => [
			{ name => 'owner',   in => 'path', type => 'string',  required => true },
			{ name => 'repo',    in => 'path', type => 'string',  required => true },
			{ name => 'hook_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a repository webhook',
		docs        => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#delete-a-repository-webhook',
		},
	'repos/disable-automated-security-fixes' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/automated-security-fixes',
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
		summary     => 'Disable Dependabot security updates',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#disable-dependabot-security-updates',
		},
	'repos/disable-deployment-protection-rule' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/{protection_rule_id}',
		parameters  => [
			{ name => 'owner',              in => 'path', type => 'string',  required => true },
			{ name => 'repo',               in => 'path', type => 'string',  required => true },
			{ name => 'environment_name',   in => 'path', type => 'string',  required => true },
			{ name => 'protection_rule_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Disable a custom protection rule for an environment',
		docs        => 'https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#disable-a-custom-protection-rule-for-an-environment',
		},
	'repos/disable-immutable-releases' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/immutable-releases',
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
		summary     => 'Disable immutable releases',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#disable-immutable-releases',
		},
	'repos/disable-private-vulnerability-reporting' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/private-vulnerability-reporting',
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
		summary     => 'Disable private vulnerability reporting for a repository',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#disable-private-vulnerability-reporting-for-a-repository',
		},
	'repos/disable-vulnerability-alerts' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/vulnerability-alerts',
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
		summary     => 'Disable vulnerability alerts',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#disable-vulnerability-alerts',
		},
	'repos/download-tarball-archive' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/tarball/{ref}',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			{ name => 'ref',   in => 'path', type => 'string', required => true },
			],
		success     => [ 302 ],
		pages       => false,
		list_key    => undef,
		media_types => { 302 => [] },
		returns     => 'Ghojo::Type::Download',
		scopes      => [],
		summary     => 'Download a repository archive (tar)',
		docs        => 'https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#download-a-repository-archive-tar',
		},
	'repos/download-zipball-archive' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/zipball/{ref}',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			{ name => 'ref',   in => 'path', type => 'string', required => true },
			],
		success     => [ 302 ],
		pages       => false,
		list_key    => undef,
		media_types => { 302 => [] },
		returns     => 'Ghojo::Type::Download',
		scopes      => [],
		summary     => 'Download a repository archive (zip)',
		docs        => 'https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#download-a-repository-archive-zip',
		},
	'repos/enable-automated-security-fixes' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/automated-security-fixes',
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
		summary     => 'Enable Dependabot security updates',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#enable-dependabot-security-updates',
		},
	'repos/enable-immutable-releases' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/immutable-releases',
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
		summary     => 'Enable immutable releases',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#enable-immutable-releases',
		},
	'repos/enable-private-vulnerability-reporting' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/private-vulnerability-reporting',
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
		summary     => 'Enable private vulnerability reporting for a repository',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#enable-private-vulnerability-reporting-for-a-repository',
		},
	'repos/enable-vulnerability-alerts' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/vulnerability-alerts',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 202, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 202 => [], 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Enable vulnerability alerts',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#enable-vulnerability-alerts',
		},
	'repos/generate-release-notes' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/releases/generate-notes',
		parameters  => [
			{ name => 'owner',                   in => 'path', type => 'string', required => true  },
			{ name => 'repo',                    in => 'path', type => 'string', required => true  },
			{ name => 'tag_name',                in => 'body', type => 'string', required => true  },
			{ name => 'target_commitish',        in => 'body', type => 'string', required => false },
			{ name => 'previous_tag_name',       in => 'body', type => 'string', required => false },
			{ name => 'configuration_file_path', in => 'body', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Release::Notes',
		scopes      => [],
		summary     => 'Generate release notes content for a release',
		docs        => 'https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#generate-release-notes-content-for-a-release',
		},
	'repos/get' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'Get a repository',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#get-a-repository',
		},
	'repos/get-access-restrictions' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions',
		stub        => true,
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Branch::Protection::Restrictions',
		scopes      => [],
		summary     => 'Get access restrictions',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-access-restrictions',
		},
	'repos/get-admin-branch-protection' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins',
		stub        => true,
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Branch::Protection::AdminEnforced',
		scopes      => [],
		summary     => 'Get admin branch protection',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-admin-branch-protection',
		},
	'repos/get-all-deployment-protection-rules' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules',
		stub        => true,
		parameters  => [
			{ name => 'owner',            in => 'path', type => 'string', required => true },
			{ name => 'repo',             in => 'path', type => 'string', required => true },
			{ name => 'environment_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => 'custom_deployment_protection_rules',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Environment::DeploymentProtectionRule',
		scopes      => [],
		private_scopes => [ 'repo' ],
		summary     => 'Get all deployment protection rules for an environment',
		docs        => 'https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#get-all-deployment-protection-rules-for-an-environment',
		},
	'repos/get-all-environments' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/environments',
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'environments',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Environment',
		scopes      => [],
		private_scopes => [ 'repo' ],
		summary     => 'List environments',
		docs        => 'https://docs.github.com/rest/deployments/environments?apiVersion=2026-03-10#list-environments',
		},
	'repos/get-all-status-check-contexts' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts',
		stub        => true,
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		list        => true,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Value::String',
		scopes      => [],
		summary     => 'Get all status check contexts',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-all-status-check-contexts',
		},
	'repos/get-all-topics' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/topics',
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Topic',
		scopes      => [],
		summary     => 'Get all repository topics',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#get-all-repository-topics',
		},
	'repos/get-apps-with-access-to-protected-branch' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps',
		stub        => true,
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::App',
		scopes      => [],
		summary     => 'Get apps with access to the protected branch',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-apps-with-access-to-the-protected-branch',
		},
	'repos/get-autolink' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/autolinks/{autolink_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'autolink_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Autolink',
		scopes      => [],
		summary     => 'Get an autolink reference of a repository',
		docs        => 'https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#get-an-autolink-reference-of-a-repository',
		},
	'repos/get-branch' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/branches/{branch}',
		stub        => true,
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Branch',
		scopes      => [],
		summary     => 'Get a branch',
		docs        => 'https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#get-a-branch',
		},
	'repos/get-branch-protection' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection',
		stub        => true,
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Branch::Protection',
		scopes      => [],
		summary     => 'Get branch protection',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-branch-protection',
		},
	'repos/get-branch-rules' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/rules/branches/{branch}',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'branch',   in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Ruleset::Rule',
		scopes      => [],
		summary     => 'Get rules for a branch',
		docs        => 'https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-rules-for-a-branch',
		},
	'repos/get-clones' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/traffic/clones',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path',  type => 'string', required => true  },
			{ name => 'repo',  in => 'path',  type => 'string', required => true  },
			{ name => 'per',   in => 'query', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Traffic',
		scopes      => [],
		summary     => 'Get repository clones',
		docs        => 'https://docs.github.com/rest/metrics/traffic?apiVersion=2026-03-10#get-repository-clones',
		},
	'repos/get-code-frequency-stats' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/stats/code_frequency',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200, 202, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 202 => [ 'application/json' ], 204 => [] },
		returns     => 'Ghojo::Type::Repository::CodeFrequencyStat',
		scopes      => [],
		summary     => 'Get the weekly commit activity',
		docs        => 'https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-weekly-commit-activity',
		},
	'repos/get-collaborator-permission-level' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/collaborators/{username}/permission',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string', required => true },
			{ name => 'repo',     in => 'path', type => 'string', required => true },
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CollaboratorPermission',
		scopes      => [],
		summary     => 'Get repository permissions for a user',
		docs        => 'https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#get-repository-permissions-for-a-user',
		},
	'repos/get-combined-status-for-ref' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/commits/{ref}/status',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'ref',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Commit::CombinedStatus',
		scopes      => [],
		summary     => 'Get the combined status for a specific reference',
		docs        => 'https://docs.github.com/rest/commits/statuses?apiVersion=2026-03-10#get-the-combined-status-for-a-specific-reference',
		},
	'repos/get-commit' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/commits/{ref}',
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'ref',      in => 'path',  type => 'string',  required => true  },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => {
			200 => [ 'application/json', 'application/vnd.github.diff', 'application/vnd.github.patch', 'application/vnd.github.sha' ],
			},
		returns     => 'Ghojo::Type::Repository::Commit',
		scopes      => [],
		summary     => 'Get a commit',
		docs        => 'https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#get-a-commit',
		},
	'repos/get-commit-activity-stats' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/stats/commit_activity',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200, 202, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 202 => [ 'application/json' ], 204 => [] },
		returns     => 'Ghojo::Type::Repository::CommitActivity',
		scopes      => [],
		summary     => 'Get the last year of commit activity',
		docs        => 'https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-last-year-of-commit-activity',
		},
	'repos/get-commit-comment' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/comments/{comment_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true },
			{ name => 'repo',       in => 'path', type => 'string',  required => true },
			{ name => 'comment_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Commit::Comment',
		scopes      => [],
		summary     => 'Get a commit comment',
		docs        => 'https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#get-a-commit-comment',
		},
	'repos/get-commit-signature-protection' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/required_signatures',
		stub        => true,
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Branch::Protection::AdminEnforced',
		scopes      => [],
		summary     => 'Get commit signature protection',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-commit-signature-protection',
		},
	'repos/get-community-profile-metrics' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/community/profile',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CommunityProfile',
		scopes      => [],
		summary     => 'Get community profile metrics',
		docs        => 'https://docs.github.com/rest/metrics/community?apiVersion=2026-03-10#get-community-profile-metrics',
		},
	'repos/get-content' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/contents/{path}',
		parameters  => [
			{ name => 'owner', in => 'path',  type => 'string', required => true  },
			{ name => 'repo',  in => 'path',  type => 'string', required => true  },
			{ name => 'path',  in => 'path',  type => 'string', required => true  },
			{ name => 'ref',   in => 'query', type => 'string', required => false },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json', 'application/vnd.github.object' ], 304 => [] },
		returns     => 'Ghojo::Type::Repository::Content',
		scopes      => [],
		summary     => 'Get repository content',
		docs        => 'https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#get-repository-content',
		},
	'repos/get-contributors-stats' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/stats/contributors',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200, 202, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 202 => [ 'application/json' ], 204 => [] },
		returns     => 'Ghojo::Type::Repository::ContributorActivity',
		scopes      => [],
		summary     => 'Get all contributor commit activity',
		docs        => 'https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-all-contributor-commit-activity',
		},
	'repos/get-custom-deployment-protection-rule' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/{protection_rule_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',              in => 'path', type => 'string',  required => true },
			{ name => 'repo',               in => 'path', type => 'string',  required => true },
			{ name => 'environment_name',   in => 'path', type => 'string',  required => true },
			{ name => 'protection_rule_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Environment::DeploymentProtectionRule',
		scopes      => [],
		private_scopes => [ 'repo' ],
		summary     => 'Get a custom deployment protection rule',
		docs        => 'https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#get-a-custom-deployment-protection-rule',
		},
	'repos/get-deploy-key' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/keys/{key_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string',  required => true },
			{ name => 'repo',   in => 'path', type => 'string',  required => true },
			{ name => 'key_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::DeployKey',
		scopes      => [],
		summary     => 'Get a deploy key',
		docs        => 'https://docs.github.com/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10#get-a-deploy-key',
		},
	'repos/get-deployment' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/deployments/{deployment_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',         in => 'path', type => 'string',  required => true },
			{ name => 'repo',          in => 'path', type => 'string',  required => true },
			{ name => 'deployment_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Deployment',
		scopes      => [],
		summary     => 'Get a deployment',
		docs        => 'https://docs.github.com/rest/deployments/deployments?apiVersion=2026-03-10#get-a-deployment',
		},
	'repos/get-deployment-branch-policy' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',            in => 'path', type => 'string',  required => true },
			{ name => 'repo',             in => 'path', type => 'string',  required => true },
			{ name => 'environment_name', in => 'path', type => 'string',  required => true },
			{ name => 'branch_policy_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Environment::BranchPolicy',
		scopes      => [],
		private_scopes => [ 'repo' ],
		summary     => 'Get a deployment branch policy',
		docs        => 'https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#get-a-deployment-branch-policy',
		},
	'repos/get-deployment-status' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/deployments/{deployment_id}/statuses/{status_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',         in => 'path', type => 'string',  required => true },
			{ name => 'repo',          in => 'path', type => 'string',  required => true },
			{ name => 'deployment_id', in => 'path', type => 'integer', required => true },
			{ name => 'status_id',     in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Deployment::Status',
		scopes      => [],
		summary     => 'Get a deployment status',
		docs        => 'https://docs.github.com/rest/deployments/statuses?apiVersion=2026-03-10#get-a-deployment-status',
		},
	'repos/get-environment' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/environments/{environment_name}',
		parameters  => [
			{ name => 'owner',            in => 'path', type => 'string', required => true },
			{ name => 'repo',             in => 'path', type => 'string', required => true },
			{ name => 'environment_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Environment',
		scopes      => [],
		private_scopes => [ 'repo' ],
		summary     => 'Get an environment',
		docs        => 'https://docs.github.com/rest/deployments/environments?apiVersion=2026-03-10#get-an-environment',
		},
	'repos/get-hash-algorithm' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/hash-algorithm',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::HashAlgorithm',
		scopes      => [],
		summary     => 'Get the hash algorithm for a repository',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#get-the-hash-algorithm-for-a-repository',
		},
	'repos/get-latest-pages-build' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pages/builds/latest',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Pages::Build',
		scopes      => [ 'repo' ],
		summary     => 'Get latest Pages build',
		docs        => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-latest-pages-build',
		},
	'repos/get-latest-release' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/releases/latest',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Release',
		scopes      => [],
		summary     => 'Get the latest release',
		docs        => 'https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#get-the-latest-release',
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
		media_types => { 200 => [ 'application/json' ] },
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
		media_types => { 200 => [ 'application/json' ] },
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
		media_types => { 200 => [ 'application/json' ] },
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
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Ruleset',
		scopes      => [],
		summary     => 'Get all organization repository rulesets',
		docs        => 'https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-all-organization-repository-rulesets',
		},
	'repos/get-pages' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pages',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Pages',
		scopes      => [ 'repo' ],
		summary     => 'Get a GitHub Pages site',
		docs        => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-a-apiname-pages-site',
		},
	'repos/get-pages-build' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pages/builds/{build_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string',  required => true },
			{ name => 'repo',     in => 'path', type => 'string',  required => true },
			{ name => 'build_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Pages::Build',
		scopes      => [ 'repo' ],
		summary     => 'Get GitHub Pages build',
		docs        => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-apiname-pages-build',
		},
	'repos/get-pages-deployment' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',               in => 'path', type => 'string', required => true },
			{ name => 'repo',                in => 'path', type => 'string', required => true },
			{ name => 'pages_deployment_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Pages::Deployment::Status',
		scopes      => [],
		summary     => 'Get the status of a GitHub Pages deployment',
		docs        => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-the-status-of-a-github-pages-deployment',
		},
	'repos/get-pages-health-check' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pages/health',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200, 202 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 202 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Pages::HealthCheck',
		scopes      => [],
		private_scopes => [ 'repo' ],
		summary     => 'Get a DNS health check for GitHub Pages',
		docs        => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-a-dns-health-check-for-github-pages',
		},
	'repos/get-participation-stats' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/stats/participation',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::ParticipationStats',
		scopes      => [],
		summary     => 'Get the weekly commit count',
		docs        => 'https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-weekly-commit-count',
		},
	'repos/get-pull-request-review-protection' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews',
		stub        => true,
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Branch::Protection::PullRequestReview',
		scopes      => [],
		summary     => 'Get pull request review protection',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-pull-request-review-protection',
		},
	'repos/get-punch-card-stats' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/stats/punch_card',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 204 => [] },
		returns     => 'Ghojo::Type::Repository::CodeFrequencyStat',
		scopes      => [],
		summary     => 'Get the hourly commit count for each day',
		docs        => 'https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-hourly-commit-count-for-each-day',
		},
	'repos/get-readme' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/readme',
		parameters  => [
			{ name => 'owner', in => 'path',  type => 'string', required => true  },
			{ name => 'repo',  in => 'path',  type => 'string', required => true  },
			{ name => 'ref',   in => 'query', type => 'string', required => false },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Repository::Content::File',
		scopes      => [],
		summary     => 'Get a repository README',
		docs        => 'https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#get-a-repository-readme',
		},
	'repos/get-readme-in-directory' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/readme/{dir}',
		parameters  => [
			{ name => 'owner', in => 'path',  type => 'string', required => true  },
			{ name => 'repo',  in => 'path',  type => 'string', required => true  },
			{ name => 'dir',   in => 'path',  type => 'string', required => true  },
			{ name => 'ref',   in => 'query', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Content::File',
		scopes      => [],
		summary     => 'Get a repository README for a directory',
		docs        => 'https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#get-a-repository-readme-for-a-directory',
		},
	'repos/get-release' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/releases/{release_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true },
			{ name => 'repo',       in => 'path', type => 'string',  required => true },
			{ name => 'release_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Release',
		scopes      => [],
		summary     => 'Get a release',
		docs        => 'https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#get-a-release',
		},
	'repos/get-release-asset' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/releases/assets/{asset_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string',  required => true },
			{ name => 'repo',     in => 'path', type => 'string',  required => true },
			{ name => 'asset_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Release::Asset',
		scopes      => [],
		summary     => 'Get a release asset',
		docs        => 'https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#get-a-release-asset',
		},
	'repos/get-release-by-tag' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/releases/tags/{tag}',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			{ name => 'tag',   in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Release',
		scopes      => [],
		summary     => 'Get a release by tag name',
		docs        => 'https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#get-a-release-by-tag-name',
		},
	'repos/get-repo-rule-suite' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/rulesets/rule-suites/{rule_suite_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',            in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',             in => 'path',  type => 'string',  required => true  },
			{ name => 'rule_suite_id',    in => 'path',  type => 'integer', required => true  },
			{ name => 'include_metadata', in => 'query', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::RuleSuite',
		scopes      => [],
		summary     => 'Get a repository rule suite',
		docs        => 'https://docs.github.com/rest/repos/rule-suites?apiVersion=2026-03-10#get-a-repository-rule-suite',
		},
	'repos/get-repo-rule-suites' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/rulesets/rule-suites',
		stub        => true,
		parameters  => [
			{ name => 'owner',             in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',              in => 'path',  type => 'string',  required => true  },
			{ name => 'ref',               in => 'query', type => 'string',  required => false },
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
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::RuleSuite',
		scopes      => [],
		summary     => 'List repository rule suites',
		docs        => 'https://docs.github.com/rest/repos/rule-suites?apiVersion=2026-03-10#list-repository-rule-suites',
		},
	'repos/get-repo-ruleset' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/rulesets/{ruleset_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',            in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',             in => 'path',  type => 'string',  required => true  },
			{ name => 'ruleset_id',       in => 'path',  type => 'integer', required => true  },
			{ name => 'includes_parents', in => 'query', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Ruleset',
		scopes      => [],
		summary     => 'Get a repository ruleset',
		docs        => 'https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-a-repository-ruleset',
		},
	'repos/get-repo-ruleset-history' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/rulesets/{ruleset_id}/history',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',       in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',   in => 'query', type => 'integer', required => false },
			{ name => 'page',       in => 'query', type => 'integer', required => false },
			{ name => 'ruleset_id', in => 'path',  type => 'integer', required => true  },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Ruleset::Version',
		scopes      => [],
		summary     => 'Get repository ruleset history',
		docs        => 'https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-repository-ruleset-history',
		},
	'repos/get-repo-ruleset-version' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/rulesets/{ruleset_id}/history/{version_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true },
			{ name => 'repo',       in => 'path', type => 'string',  required => true },
			{ name => 'ruleset_id', in => 'path', type => 'integer', required => true },
			{ name => 'version_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Ruleset::Version',
		scopes      => [],
		summary     => 'Get repository ruleset version',
		docs        => 'https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-repository-ruleset-version',
		},
	'repos/get-repo-rulesets' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/rulesets',
		stub        => true,
		parameters  => [
			{ name => 'owner',            in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',             in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',         in => 'query', type => 'integer', required => false },
			{ name => 'page',             in => 'query', type => 'integer', required => false },
			{ name => 'includes_parents', in => 'query', type => 'boolean', required => false },
			{ name => 'targets',          in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Ruleset',
		scopes      => [],
		summary     => 'Get all repository rulesets',
		docs        => 'https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-all-repository-rulesets',
		},
	'repos/get-status-checks-protection' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks',
		stub        => true,
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Branch::Protection::StatusChecks',
		scopes      => [],
		summary     => 'Get status checks protection',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-status-checks-protection',
		},
	'repos/get-teams-with-access-to-protected-branch' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams',
		stub        => true,
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team',
		scopes      => [],
		summary     => 'Get teams with access to the protected branch',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-teams-with-access-to-the-protected-branch',
		},
	'repos/get-top-paths' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/traffic/popular/paths',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Traffic::Path',
		scopes      => [],
		summary     => 'Get top referral paths',
		docs        => 'https://docs.github.com/rest/metrics/traffic?apiVersion=2026-03-10#get-top-referral-paths',
		},
	'repos/get-top-referrers' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/traffic/popular/referrers',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Traffic::Referrer',
		scopes      => [],
		summary     => 'Get top referral sources',
		docs        => 'https://docs.github.com/rest/metrics/traffic?apiVersion=2026-03-10#get-top-referral-sources',
		},
	'repos/get-users-with-access-to-protected-branch' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users',
		stub        => true,
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'Get users with access to the protected branch',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-users-with-access-to-the-protected-branch',
		},
	'repos/get-views' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/traffic/views',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path',  type => 'string', required => true  },
			{ name => 'repo',  in => 'path',  type => 'string', required => true  },
			{ name => 'per',   in => 'query', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Traffic',
		scopes      => [],
		summary     => 'Get page views',
		docs        => 'https://docs.github.com/rest/metrics/traffic?apiVersion=2026-03-10#get-page-views',
		},
	'repos/get-webhook' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/hooks/{hook_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',   in => 'path', type => 'string',  required => true },
			{ name => 'repo',    in => 'path', type => 'string',  required => true },
			{ name => 'hook_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Hook',
		scopes      => [],
		summary     => 'Get a repository webhook',
		docs        => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#get-a-repository-webhook',
		},
	'repos/get-webhook-config-for-repo' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/hooks/{hook_id}/config',
		stub        => true,
		parameters  => [
			{ name => 'owner',   in => 'path', type => 'string',  required => true },
			{ name => 'repo',    in => 'path', type => 'string',  required => true },
			{ name => 'hook_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Hook::Config',
		scopes      => [ 'read:repo_hook', 'repo' ],
		summary     => 'Get a webhook configuration for a repository',
		docs        => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#get-a-webhook-configuration-for-a-repository',
		},
	'repos/get-webhook-delivery' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/hooks/{hook_id}/deliveries/{delivery_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'hook_id',     in => 'path', type => 'integer', required => true },
			{ name => 'delivery_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Hook::Delivery',
		scopes      => [],
		summary     => 'Get a delivery for a repository webhook',
		docs        => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#get-a-delivery-for-a-repository-webhook',
		},
	'repos/list-activities' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/activity',
		stub        => true,
		parameters  => [
			{ name => 'owner',         in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',          in => 'path',  type => 'string',  required => true  },
			{ name => 'direction',     in => 'query', type => 'string',  required => false },
			{ name => 'per_page',      in => 'query', type => 'integer', required => false },
			{ name => 'before',        in => 'query', type => 'string',  required => false },
			{ name => 'after',         in => 'query', type => 'string',  required => false },
			{ name => 'ref',           in => 'query', type => 'string',  required => false },
			{ name => 'actor',         in => 'query', type => 'string',  required => false },
			{ name => 'time_period',   in => 'query', type => 'string',  required => false },
			{ name => 'activity_type', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Activity',
		scopes      => [],
		summary     => 'List repository activities',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-activities',
		},
	'repos/list-attestations' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/attestations/{subject_digest}',
		stub        => true,
		parameters  => [
			{ name => 'owner',          in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',           in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',       in => 'query', type => 'integer', required => false },
			{ name => 'before',         in => 'query', type => 'string',  required => false },
			{ name => 'after',          in => 'query', type => 'string',  required => false },
			{ name => 'subject_digest', in => 'path',  type => 'string',  required => true  },
			{ name => 'predicate_type', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'attestations',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Attestation',
		scopes      => [],
		summary     => 'List attestations',
		docs        => 'https://docs.github.com/rest/repos/attestations?apiVersion=2026-03-10#list-attestations',
		},
	'repos/list-autolinks' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/autolinks',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Autolink',
		scopes      => [],
		summary     => 'Get all autolinks of a repository',
		docs        => 'https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#get-all-autolinks-of-a-repository',
		},
	'repos/list-branches' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/branches',
		stub        => true,
		parameters  => [
			{ name => 'owner',     in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',      in => 'path',  type => 'string',  required => true  },
			{ name => 'protected', in => 'query', type => 'boolean', required => false },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Branch',
		scopes      => [],
		summary     => 'List branches',
		docs        => 'https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#list-branches',
		},
	'repos/list-branches-for-head-commit' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/commits/{commit_sha}/branches-where-head',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string', required => true },
			{ name => 'repo',       in => 'path', type => 'string', required => true },
			{ name => 'commit_sha', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Branch',
		scopes      => [],
		summary     => 'List branches for HEAD commit',
		docs        => 'https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#list-branches-for-head-commit',
		},
	'repos/list-collaborators' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/collaborators',
		stub        => true,
		parameters  => [
			{ name => 'owner',       in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',        in => 'path',  type => 'string',  required => true  },
			{ name => 'affiliation', in => 'query', type => 'string',  required => false },
			{ name => 'permission',  in => 'query', type => 'string',  required => false },
			{ name => 'per_page',    in => 'query', type => 'integer', required => false },
			{ name => 'page',        in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User',
		scopes      => [ 'read:org', 'repo' ],
		summary     => 'List repository collaborators',
		docs        => 'https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#list-repository-collaborators',
		},
	'repos/list-comments-for-commit' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/commits/{commit_sha}/comments',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',       in => 'path',  type => 'string',  required => true  },
			{ name => 'commit_sha', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',   in => 'query', type => 'integer', required => false },
			{ name => 'page',       in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Commit::Comment',
		scopes      => [],
		summary     => 'List commit comments',
		docs        => 'https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#list-commit-comments',
		},
	'repos/list-commit-comments-for-repo' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/comments',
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
		returns     => 'Ghojo::Type::Repository::Commit::Comment',
		scopes      => [],
		summary     => 'List commit comments for a repository',
		docs        => 'https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#list-commit-comments-for-a-repository',
		},
	'repos/list-commit-statuses-for-ref' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/commits/{ref}/statuses',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'ref',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Commit::Status',
		scopes      => [],
		summary     => 'List commit statuses for a reference',
		docs        => 'https://docs.github.com/rest/commits/statuses?apiVersion=2026-03-10#list-commit-statuses-for-a-reference',
		},
	'repos/list-commits' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/commits',
		parameters  => [
			{ name => 'owner',     in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',      in => 'path',  type => 'string',  required => true  },
			{ name => 'sha',       in => 'query', type => 'string',  required => false },
			{ name => 'path',      in => 'query', type => 'string',  required => false },
			{ name => 'author',    in => 'query', type => 'string',  required => false },
			{ name => 'committer', in => 'query', type => 'string',  required => false },
			{ name => 'since',     in => 'query', type => 'string',  required => false },
			{ name => 'until',     in => 'query', type => 'string',  required => false },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Commit',
		scopes      => [],
		summary     => 'List commits',
		docs        => 'https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#list-commits',
		},
	'repos/list-contributors' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/contributors',
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'anon',     in => 'query', type => 'string',  required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 204 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 204 => [] },
		returns     => 'Ghojo::Type::Repository::Contributor',
		scopes      => [],
		summary     => 'List repository contributors',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-contributors',
		},
	'repos/list-custom-deployment-rule-integrations' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/apps',
		stub        => true,
		parameters  => [
			{ name => 'owner',            in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',             in => 'path',  type => 'string',  required => true  },
			{ name => 'environment_name', in => 'path',  type => 'string',  required => true  },
			{ name => 'page',             in => 'query', type => 'integer', required => false },
			{ name => 'per_page',         in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'available_custom_deployment_protection_rule_integrations',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Environment::DeploymentProtectionRule::App',
		scopes      => [],
		private_scopes => [ 'repo' ],
		summary     => 'List custom deployment rule integrations available for an environment',
		docs        => 'https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#list-custom-deployment-rule-integrations-available-for-an-environment',
		},
	'repos/list-deploy-keys' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/keys',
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
		returns     => 'Ghojo::Type::Repository::DeployKey',
		scopes      => [],
		summary     => 'List deploy keys',
		docs        => 'https://docs.github.com/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10#list-deploy-keys',
		},
	'repos/list-deployment-branch-policies' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies',
		stub        => true,
		parameters  => [
			{ name => 'owner',            in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',             in => 'path',  type => 'string',  required => true  },
			{ name => 'environment_name', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',         in => 'query', type => 'integer', required => false },
			{ name => 'page',             in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'branch_policies',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Environment::BranchPolicy',
		scopes      => [],
		private_scopes => [ 'repo' ],
		summary     => 'List deployment branch policies',
		docs        => 'https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#list-deployment-branch-policies',
		},
	'repos/list-deployment-statuses' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/deployments/{deployment_id}/statuses',
		stub        => true,
		parameters  => [
			{ name => 'owner',         in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',          in => 'path',  type => 'string',  required => true  },
			{ name => 'deployment_id', in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page',      in => 'query', type => 'integer', required => false },
			{ name => 'page',          in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Deployment::Status',
		scopes      => [],
		summary     => 'List deployment statuses',
		docs        => 'https://docs.github.com/rest/deployments/statuses?apiVersion=2026-03-10#list-deployment-statuses',
		},
	'repos/list-deployments' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/deployments',
		stub        => true,
		parameters  => [
			{ name => 'owner',       in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',        in => 'path',  type => 'string',  required => true  },
			{ name => 'sha',         in => 'query', type => 'string',  required => false },
			{ name => 'ref',         in => 'query', type => 'string',  required => false },
			{ name => 'task',        in => 'query', type => 'string',  required => false },
			{ name => 'environment', in => 'query', type => 'string',  required => false },
			{ name => 'per_page',    in => 'query', type => 'integer', required => false },
			{ name => 'page',        in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Deployment',
		scopes      => [],
		summary     => 'List deployments',
		docs        => 'https://docs.github.com/rest/deployments/deployments?apiVersion=2026-03-10#list-deployments',
		},
	'repos/list-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/repos',
		parameters  => [
			{ name => 'visibility',  in => 'query', type => 'string',  required => false },
			{ name => 'affiliation', in => 'query', type => 'string',  required => false },
			{ name => 'type',        in => 'query', type => 'string',  required => false },
			{ name => 'sort',        in => 'query', type => 'string',  required => false },
			{ name => 'direction',   in => 'query', type => 'string',  required => false },
			{ name => 'per_page',    in => 'query', type => 'integer', required => false },
			{ name => 'page',        in => 'query', type => 'integer', required => false },
			{ name => 'since',       in => 'query', type => 'string',  required => false },
			{ name => 'before',      in => 'query', type => 'string',  required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'List repositories for the authenticated user',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repositories-for-the-authenticated-user',
		},
	'repos/list-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/repos',
		parameters  => [
			{ name => 'org',       in => 'path',  type => 'string',  required => true  },
			{ name => 'type',      in => 'query', type => 'string',  required => false },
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
		summary     => 'List organization repositories',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-organization-repositories',
		},
	'repos/list-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/repos',
		parameters  => [
			{ name => 'username',  in => 'path',  type => 'string',  required => true  },
			{ name => 'type',      in => 'query', type => 'string',  required => false },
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
		summary     => 'List repositories for a user',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repositories-for-a-user',
		},
	'repos/list-forks' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/forks',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'sort',     in => 'query', type => 'string',  required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'List forks',
		docs        => 'https://docs.github.com/rest/repos/forks?apiVersion=2026-03-10#list-forks',
		},
	'repos/list-invitations' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/invitations',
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
		returns     => 'Ghojo::Type::Repository::Invitation',
		scopes      => [],
		summary     => 'List repository invitations',
		docs        => 'https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#list-repository-invitations',
		},
	'repos/list-invitations-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/repository_invitations',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Repository::Invitation',
		scopes      => [],
		summary     => 'List repository invitations for the authenticated user',
		docs        => 'https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#list-repository-invitations-for-the-authenticated-user',
		},
	'repos/list-issue-types' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issue-types',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::IssueType',
		scopes      => [ 'repo' ],
		summary     => 'List issue types for a repository',
		docs        => 'https://docs.github.com/rest/repos/issue-types?apiVersion=2026-03-10#list-issue-types-for-a-repository',
		},
	'repos/list-languages' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/languages',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		map         => true,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Language',
		scopes      => [],
		summary     => 'List repository languages',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-languages',
		},
	'repos/list-pages-builds' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pages/builds',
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
		returns     => 'Ghojo::Type::Repository::Pages::Build',
		scopes      => [ 'repo' ],
		summary     => 'List GitHub Pages builds',
		docs        => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#list-apiname-pages-builds',
		},
	'repos/list-planning-statuses' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/planning-statuses',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PlanningStatus',
		scopes      => [],
		private_scopes => [ 'repo' ],
		summary     => 'List planning statuses for a repository',
		docs        => 'https://docs.github.com/rest/repos/planning-statuses?apiVersion=2026-03-10#list-planning-statuses-for-a-repository',
		},
	'repos/list-public' => {
		method      => 'GET',
		path        => '/repositories',
		stub        => true,
		parameters  => [
			{ name => 'since', in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'List public repositories',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-public-repositories',
		},
	'repos/list-pull-requests-associated-with-commit' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/commits/{commit_sha}/pulls',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',       in => 'path',  type => 'string',  required => true  },
			{ name => 'commit_sha', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',   in => 'query', type => 'integer', required => false },
			{ name => 'page',       in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest',
		scopes      => [],
		summary     => 'List pull requests associated with a commit',
		docs        => 'https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#list-pull-requests-associated-with-a-commit',
		},
	'repos/list-release-assets' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/releases/{release_id}/assets',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',       in => 'path',  type => 'string',  required => true  },
			{ name => 'release_id', in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page',   in => 'query', type => 'integer', required => false },
			{ name => 'page',       in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Release::Asset',
		scopes      => [],
		summary     => 'List release assets',
		docs        => 'https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#list-release-assets',
		},
	'repos/list-releases' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/releases',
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
		returns     => 'Ghojo::Type::Repository::Release',
		scopes      => [],
		summary     => 'List releases',
		docs        => 'https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#list-releases',
		},
	'repos/list-tags' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/tags',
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
		returns     => 'Ghojo::Type::Repository::Tag',
		scopes      => [],
		summary     => 'List repository tags',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-tags',
		},
	'repos/list-teams' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/teams',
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
		returns     => 'Ghojo::Type::Organization::Team',
		scopes      => [ 'public_repo' ],
		private_scopes => [ 'repo' ],
		summary     => 'List repository teams',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-teams',
		},
	'repos/list-webhook-deliveries' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/hooks/{hook_id}/deliveries',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'hook_id',  in => 'path',  type => 'integer', required => true  },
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
		summary     => 'List deliveries for a repository webhook',
		docs        => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#list-deliveries-for-a-repository-webhook',
		},
	'repos/list-webhooks' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/hooks',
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
		returns     => 'Ghojo::Type::Hook',
		scopes      => [],
		summary     => 'List repository webhooks',
		docs        => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#list-repository-webhooks',
		},
	'repos/merge' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/merges',
		parameters  => [
			{ name => 'owner',          in => 'path', type => 'string', required => true  },
			{ name => 'repo',           in => 'path', type => 'string', required => true  },
			{ name => 'base',           in => 'body', type => 'string', required => true  },
			{ name => 'head',           in => 'body', type => 'string', required => true  },
			{ name => 'commit_message', in => 'body', type => 'string', required => false },
			],
		success     => [ 201, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ], 204 => [] },
		returns     => 'Ghojo::Type::Repository::Commit',
		scopes      => [],
		summary     => 'Merge a branch',
		docs        => 'https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#merge-a-branch',
		},
	'repos/merge-upstream' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/merge-upstream',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'body', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::MergedUpstream',
		scopes      => [],
		summary     => 'Sync a fork branch with the upstream repository',
		docs        => 'https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#sync-a-fork-branch-with-the-upstream-repository',
		},
	'repos/ping-webhook' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/hooks/{hook_id}/pings',
		parameters  => [
			{ name => 'owner',   in => 'path', type => 'string',  required => true },
			{ name => 'repo',    in => 'path', type => 'string',  required => true },
			{ name => 'hook_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Ping a repository webhook',
		docs        => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#ping-a-repository-webhook',
		},
	'repos/redeliver-webhook-delivery' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/hooks/{hook_id}/deliveries/{delivery_id}/attempts',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'hook_id',     in => 'path', type => 'integer', required => true },
			{ name => 'delivery_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 202 ],
		pages       => false,
		list_key    => undef,
		media_types => { 202 => [ 'application/json' ] },
		returns     => 'empty_object',
		scopes      => [],
		summary     => 'Redeliver a delivery for a repository webhook',
		docs        => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#redeliver-a-delivery-for-a-repository-webhook',
		},
	'repos/remove-app-access-restrictions' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			{ name => 'apps',   in => 'body', type => 'array',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::App',
		scopes      => [],
		summary     => 'Remove app access restrictions',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-app-access-restrictions',
		},
	'repos/remove-collaborator' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/collaborators/{username}',
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string', required => true },
			{ name => 'repo',     in => 'path', type => 'string', required => true },
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Remove a repository collaborator',
		docs        => 'https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#remove-a-repository-collaborator',
		},
	'repos/remove-status-check-contexts' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts',
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string', required => true },
			{ name => 'repo',     in => 'path', type => 'string', required => true },
			{ name => 'branch',   in => 'path', type => 'string', required => true },
			{ name => 'contexts', in => 'body', type => 'array',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		list        => true,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Value::String',
		scopes      => [],
		summary     => 'Remove status check contexts',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-status-check-contexts',
		},
	'repos/remove-status-check-protection' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Remove status check protection',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-status-check-protection',
		},
	'repos/remove-team-access-restrictions' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			{ name => 'teams',  in => 'body', type => 'array',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team',
		scopes      => [],
		summary     => 'Remove team access restrictions',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-team-access-restrictions',
		},
	'repos/remove-user-access-restrictions' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			{ name => 'users',  in => 'body', type => 'array',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'Remove user access restrictions',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-user-access-restrictions',
		},
	'repos/rename-branch' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/branches/{branch}/rename',
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string', required => true },
			{ name => 'repo',     in => 'path', type => 'string', required => true },
			{ name => 'branch',   in => 'path', type => 'string', required => true },
			{ name => 'new_name', in => 'body', type => 'string', required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Branch',
		scopes      => [],
		summary     => 'Rename a branch',
		docs        => 'https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#rename-a-branch',
		},
	'repos/replace-all-topics' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/topics',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			{ name => 'names', in => 'body', type => 'array',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Topic',
		scopes      => [],
		summary     => 'Replace all repository topics',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#replace-all-repository-topics',
		},
	'repos/request-pages-build' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/pages/builds',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Pages::Build::Status',
		scopes      => [],
		summary     => 'Request a GitHub Pages build',
		docs        => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#request-a-apiname-pages-build',
		},
	'repos/set-admin-branch-protection' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Branch::Protection::AdminEnforced',
		scopes      => [],
		summary     => 'Set admin branch protection',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-admin-branch-protection',
		},
	'repos/set-app-access-restrictions' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			{ name => 'apps',   in => 'body', type => 'array',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::App',
		scopes      => [],
		summary     => 'Set app access restrictions',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-app-access-restrictions',
		},
	'repos/set-status-check-contexts' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts',
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string', required => true },
			{ name => 'repo',     in => 'path', type => 'string', required => true },
			{ name => 'branch',   in => 'path', type => 'string', required => true },
			{ name => 'contexts', in => 'body', type => 'array',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		list        => true,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Value::String',
		scopes      => [],
		summary     => 'Set status check contexts',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-status-check-contexts',
		},
	'repos/set-team-access-restrictions' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			{ name => 'teams',  in => 'body', type => 'array',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Team',
		scopes      => [],
		summary     => 'Set team access restrictions',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-team-access-restrictions',
		},
	'repos/set-user-access-restrictions' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users',
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'branch', in => 'path', type => 'string', required => true },
			{ name => 'users',  in => 'body', type => 'array',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'Set user access restrictions',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-user-access-restrictions',
		},
	'repos/test-push-webhook' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/hooks/{hook_id}/tests',
		parameters  => [
			{ name => 'owner',   in => 'path', type => 'string',  required => true },
			{ name => 'repo',    in => 'path', type => 'string',  required => true },
			{ name => 'hook_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Test the push repository webhook',
		docs        => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#test-the-push-repository-webhook',
		},
	'repos/transfer' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/transfer',
		parameters  => [
			{ name => 'owner',     in => 'path', type => 'string', required => true  },
			{ name => 'repo',      in => 'path', type => 'string', required => true  },
			{ name => 'new_owner', in => 'body', type => 'string', required => true  },
			{ name => 'new_name',  in => 'body', type => 'string', required => false },
			{ name => 'team_ids',  in => 'body', type => 'array',  required => false },
			],
		success     => [ 202 ],
		pages       => false,
		list_key    => undef,
		media_types => { 202 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'Transfer a repository',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#transfer-a-repository',
		},
	'repos/update' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}',
		parameters  => [
			{ name => 'owner',                          in => 'path', type => 'string',  required => true  },
			{ name => 'repo',                           in => 'path', type => 'string',  required => true  },
			{ name => 'name',                           in => 'body', type => 'string',  required => false },
			{ name => 'description',                    in => 'body', type => 'string',  required => false },
			{ name => 'homepage',                       in => 'body', type => 'string',  required => false },
			{ name => 'private',                        in => 'body', type => 'boolean', required => false },
			{ name => 'visibility',                     in => 'body', type => 'string',  required => false },
			{ name => 'security_and_analysis',          in => 'body', type => 'object',  required => false },
			{ name => 'has_issues',                     in => 'body', type => 'boolean', required => false },
			{ name => 'has_projects',                   in => 'body', type => 'boolean', required => false },
			{ name => 'has_wiki',                       in => 'body', type => 'boolean', required => false },
			{ name => 'has_pull_requests',              in => 'body', type => 'boolean', required => false },
			{ name => 'pull_request_creation_policy',   in => 'body', type => 'string',  required => false },
			{ name => 'is_template',                    in => 'body', type => 'boolean', required => false },
			{ name => 'default_branch',                 in => 'body', type => 'string',  required => false },
			{ name => 'allow_squash_merge',             in => 'body', type => 'boolean', required => false },
			{ name => 'allow_merge_commit',             in => 'body', type => 'boolean', required => false },
			{ name => 'allow_rebase_merge',             in => 'body', type => 'boolean', required => false },
			{ name => 'allow_auto_merge',               in => 'body', type => 'boolean', required => false },
			{ name => 'delete_branch_on_merge',         in => 'body', type => 'boolean', required => false },
			{ name => 'allow_update_branch',            in => 'body', type => 'boolean', required => false },
			{ name => 'use_squash_pr_title_as_default', in => 'body', type => 'boolean', required => false },
			{ name => 'squash_merge_commit_title',      in => 'body', type => 'string',  required => false },
			{ name => 'squash_merge_commit_message',    in => 'body', type => 'string',  required => false },
			{ name => 'merge_commit_title',             in => 'body', type => 'string',  required => false },
			{ name => 'merge_commit_message',           in => 'body', type => 'string',  required => false },
			{ name => 'archived',                       in => 'body', type => 'boolean', required => false },
			{ name => 'allow_forking',                  in => 'body', type => 'boolean', required => false },
			{ name => 'web_commit_signoff_required',    in => 'body', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'Update a repository',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#update-a-repository',
		},
	'repos/update-branch-protection' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection',
		parameters  => [
			{ name => 'owner',                            in => 'path', type => 'string',  required => true  },
			{ name => 'repo',                             in => 'path', type => 'string',  required => true  },
			{ name => 'branch',                           in => 'path', type => 'string',  required => true  },
			{ name => 'required_status_checks',           in => 'body', type => 'object',  required => true  },
			{ name => 'enforce_admins',                   in => 'body', type => 'boolean', required => true  },
			{ name => 'required_pull_request_reviews',    in => 'body', type => 'object',  required => true  },
			{ name => 'restrictions',                     in => 'body', type => 'object',  required => true  },
			{ name => 'required_linear_history',          in => 'body', type => 'boolean', required => false },
			{ name => 'allow_force_pushes',               in => 'body', type => 'boolean', required => false },
			{ name => 'allow_deletions',                  in => 'body', type => 'boolean', required => false },
			{ name => 'block_creations',                  in => 'body', type => 'boolean', required => false },
			{ name => 'required_conversation_resolution', in => 'body', type => 'boolean', required => false },
			{ name => 'lock_branch',                      in => 'body', type => 'boolean', required => false },
			{ name => 'allow_fork_syncing',               in => 'body', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Branch::Protection',
		scopes      => [],
		summary     => 'Update branch protection',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#update-branch-protection',
		},
	'repos/update-commit-comment' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/comments/{comment_id}',
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true },
			{ name => 'repo',       in => 'path', type => 'string',  required => true },
			{ name => 'comment_id', in => 'path', type => 'integer', required => true },
			{ name => 'body',       in => 'body', type => 'string',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Commit::Comment',
		scopes      => [],
		summary     => 'Update a commit comment',
		docs        => 'https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#update-a-commit-comment',
		},
	'repos/update-deployment-branch-policy' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}',
		parameters  => [
			{ name => 'owner',            in => 'path', type => 'string',  required => true },
			{ name => 'repo',             in => 'path', type => 'string',  required => true },
			{ name => 'environment_name', in => 'path', type => 'string',  required => true },
			{ name => 'branch_policy_id', in => 'path', type => 'integer', required => true },
			{ name => 'name',             in => 'body', type => 'string',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Environment::BranchPolicy',
		scopes      => [ 'repo' ],
		summary     => 'Update a deployment branch policy',
		docs        => 'https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#update-a-deployment-branch-policy',
		},
	'repos/update-information-about-pages-site' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/pages',
		parameters  => [
			{ name => 'owner',          in => 'path', type => 'string',  required => true  },
			{ name => 'repo',           in => 'path', type => 'string',  required => true  },
			{ name => 'cname',          in => 'body', type => 'string',  required => false },
			{ name => 'https_enforced', in => 'body', type => 'boolean', required => false },
			{ name => 'build_type',     in => 'body', type => 'string',  required => false },
			{ name => 'source',         in => 'body', type => 'object',  required => false },
			],
		any_of      => [ [ 'build_type' ], [ 'source' ], [ 'cname' ], [ 'https_enforced' ] ],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Update information about a GitHub Pages site',
		docs        => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#update-information-about-a-apiname-pages-site',
		},
	'repos/update-invitation' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/invitations/{invitation_id}',
		parameters  => [
			{ name => 'owner',         in => 'path', type => 'string',  required => true  },
			{ name => 'repo',          in => 'path', type => 'string',  required => true  },
			{ name => 'invitation_id', in => 'path', type => 'integer', required => true  },
			{ name => 'permissions',   in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Invitation',
		scopes      => [],
		summary     => 'Update a repository invitation',
		docs        => 'https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#update-a-repository-invitation',
		},
	'repos/update-org-ruleset' => {
		method      => 'PUT',
		path        => '/orgs/{org}/rulesets/{ruleset_id}',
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
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Ruleset',
		scopes      => [],
		summary     => 'Update an organization repository ruleset',
		docs        => 'https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#update-an-organization-repository-ruleset',
		},
	'repos/update-pull-request-review-protection' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews',
		parameters  => [
			{ name => 'owner',                           in => 'path', type => 'string',  required => true  },
			{ name => 'repo',                            in => 'path', type => 'string',  required => true  },
			{ name => 'branch',                          in => 'path', type => 'string',  required => true  },
			{ name => 'dismissal_restrictions',          in => 'body', type => 'object',  required => false },
			{ name => 'dismiss_stale_reviews',           in => 'body', type => 'boolean', required => false },
			{ name => 'require_code_owner_reviews',      in => 'body', type => 'boolean', required => false },
			{ name => 'required_approving_review_count', in => 'body', type => 'integer', required => false },
			{ name => 'require_last_push_approval',      in => 'body', type => 'boolean', required => false },
			{ name => 'bypass_pull_request_allowances',  in => 'body', type => 'object',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Branch::Protection::PullRequestReview',
		scopes      => [],
		summary     => 'Update pull request review protection',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#update-pull-request-review-protection',
		},
	'repos/update-release' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/releases/{release_id}',
		parameters  => [
			{ name => 'owner',                    in => 'path', type => 'string',  required => true  },
			{ name => 'repo',                     in => 'path', type => 'string',  required => true  },
			{ name => 'release_id',               in => 'path', type => 'integer', required => true  },
			{ name => 'tag_name',                 in => 'body', type => 'string',  required => false },
			{ name => 'target_commitish',         in => 'body', type => 'string',  required => false },
			{ name => 'name',                     in => 'body', type => 'string',  required => false },
			{ name => 'body',                     in => 'body', type => 'string',  required => false },
			{ name => 'draft',                    in => 'body', type => 'boolean', required => false },
			{ name => 'prerelease',               in => 'body', type => 'boolean', required => false },
			{ name => 'make_latest',              in => 'body', type => 'string',  required => false },
			{ name => 'discussion_category_name', in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Release',
		scopes      => [],
		summary     => 'Update a release',
		docs        => 'https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#update-a-release',
		},
	'repos/update-release-asset' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/releases/assets/{asset_id}',
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string',  required => true  },
			{ name => 'repo',     in => 'path', type => 'string',  required => true  },
			{ name => 'asset_id', in => 'path', type => 'integer', required => true  },
			{ name => 'name',     in => 'body', type => 'string',  required => false },
			{ name => 'label',    in => 'body', type => 'string',  required => false },
			{ name => 'state',    in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Release::Asset',
		scopes      => [],
		summary     => 'Update a release asset',
		docs        => 'https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#update-a-release-asset',
		},
	'repos/update-repo-ruleset' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/rulesets/{ruleset_id}',
		parameters  => [
			{ name => 'owner',         in => 'path', type => 'string',  required => true  },
			{ name => 'repo',          in => 'path', type => 'string',  required => true  },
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
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Ruleset',
		scopes      => [],
		summary     => 'Update a repository ruleset',
		docs        => 'https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#update-a-repository-ruleset',
		},
	'repos/update-status-check-protection' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks',
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string',  required => true  },
			{ name => 'repo',     in => 'path', type => 'string',  required => true  },
			{ name => 'branch',   in => 'path', type => 'string',  required => true  },
			{ name => 'strict',   in => 'body', type => 'boolean', required => false },
			{ name => 'contexts', in => 'body', type => 'array',   required => false },
			{ name => 'checks',   in => 'body', type => 'array',   required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Branch::Protection::StatusChecks',
		scopes      => [],
		summary     => 'Update status check protection',
		docs        => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#update-status-check-protection',
		},
	'repos/update-webhook' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/hooks/{hook_id}',
		parameters  => [
			{ name => 'owner',         in => 'path', type => 'string',  required => true  },
			{ name => 'repo',          in => 'path', type => 'string',  required => true  },
			{ name => 'hook_id',       in => 'path', type => 'integer', required => true  },
			{ name => 'config',        in => 'body', type => 'object',  required => false },
			{ name => 'events',        in => 'body', type => 'array',   required => false },
			{ name => 'add_events',    in => 'body', type => 'array',   required => false },
			{ name => 'remove_events', in => 'body', type => 'array',   required => false },
			{ name => 'active',        in => 'body', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Hook',
		scopes      => [],
		summary     => 'Update a repository webhook',
		docs        => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#update-a-repository-webhook',
		},
	'repos/update-webhook-config-for-repo' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/hooks/{hook_id}/config',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true  },
			{ name => 'repo',         in => 'path', type => 'string',  required => true  },
			{ name => 'hook_id',      in => 'path', type => 'integer', required => true  },
			{ name => 'url',          in => 'body', type => 'string',  required => false },
			{ name => 'content_type', in => 'body', type => 'string',  required => false },
			{ name => 'secret',       in => 'body', type => 'string',  required => false },
			{ name => 'insecure_ssl', in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Hook::Config',
		scopes      => [ 'repo', 'write:repo_hook' ],
		summary     => 'Update a webhook configuration for a repository',
		docs        => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#update-a-webhook-configuration-for-a-repository',
		},
	'repos/upload-release-asset' => {
		method       => 'POST',
		path         => '/repos/{owner}/{repo}/releases/{release_id}/assets',
		base_url     => 'https://uploads.github.com',
		content_type => 'application/octet-stream',
		parameters   => [
			{ name => 'owner',        in => 'path',   type => 'string',  required => true  },
			{ name => 'repo',         in => 'path',   type => 'string',  required => true  },
			{ name => 'release_id',   in => 'path',   type => 'integer', required => true  },
			{ name => 'name',         in => 'query',  type => 'string',  required => true  },
			{ name => 'label',        in => 'query',  type => 'string',  required => false },
			{ name => 'content',      in => 'raw',    type => 'binary',  required => false },
			{ name => 'content_type', in => 'header', type => 'string',  required => false, field => 'Content-Type' },
			],
		success      => [ 201 ],
		pages        => false,
		list_key     => undef,
		media_types  => { 201 => [ 'application/json' ] },
		returns      => 'Ghojo::Type::Repository::Release::Asset',
		scopes       => [],
		summary      => 'Upload a release asset',
		docs         => 'https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#upload-a-release-asset',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Repos - the repository operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Repos;

	my $endpoint = Ghojo::Plumbing::Repos->endpoints->{'repos/get'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /repos/{owner}/{repo}

=head1 DESCRIPTION

This is the table of GitHub's operations whose C<operationId> starts with
C<repos/>, including the organization ruleset and rule suite operations
that GitHub lists in its C<orgs> category.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</users/{username}>.

=item * base_url

The origin the request goes to, such as C<https://uploads.github.com>,
for an operation that GitHub serves somewhere other than the
C<base_url> the L<Ghojo> object was made with. Only an entry with its
own server has this key.

=item * content_type

The media type of a body that isn't JSON, such as
C<application/octet-stream>, sent as the request's C<Content-Type>.
Only an entry with a C<raw> parameter has this key.

=item * parameters

An array reference of the operation's parameters. Each is a hash
reference with the parameter's C<name>, where it goes (C<in>), its
C<type>, and whether it is C<required>.

=item * any_of

An array reference of field sets. Each set is an array reference of
the body parameters that go together. The call must give every
parameter of at least one set, such as at least one of a Pages site's
C<source> or C<build_type>. Only an entry whose body needs at least
one of several sets has this key.

=item * success

An array reference of the HTTP statuses that mean the operation
worked.

=item * pages

True if the response is a list that comes in pages.

=item * list_key

For a paged list that GitHub wraps in an object, the key that holds the
list. Otherwise C<undef>.

=item * list

True if the response is a list of plain values, such as the names of
the status checks a protected branch requires. Each value becomes one
C<returns> object, made from the value. Only an entry with such a
response has this key.

=item * map

True if the response is an object that maps names to things, such as
language names to byte counts. Each name and what it maps to becomes
one C<returns> object, made from C<key> and C<value>. Only an entry
with such a response has this key.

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

An array reference of the classic token scopes that every call needs.
When it lists several, the call needs every one of them.

=item * private_scopes

An array reference of the classic token scopes a call needs as well
when the repository is private. Only an entry that needs them has this
key.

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

=item * repos/accept-invitation-for-authenticated-user

C<PATCH /user/repository_invitations/{invitation_id}>. Accept a
repository invitation. It takes the required C<invitation_id> of an
invitation to the token user. GitHub answers 204, or 304 (not
modified). This response returns no message body.

L<https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#accept-a-repository-invitation>

=item * repos/add-app-access-restrictions

C<POST /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps>.
Add app access restrictions, giving the apps whose slugs are in the
required C<apps> push access to the protected branch. It returns the
L<Ghojo::Type::App> objects that can push to the branch.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#add-app-access-restrictions>

=item * repos/add-collaborator

C<PUT /repos/{owner}/{repo}/collaborators/{username}>. Add a repository
collaborator, or change the C<permission> of one. The optional
C<permission> is the role to give. When GitHub invites the user it
returns a L<Ghojo::Type::Repository::Invitation>. When the user
already has access, or GitHub adds them without an invitation, GitHub
answers 204, and this response returns no message body.

L<https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#add-a-repository-collaborator>

=item * repos/add-status-check-contexts

C<POST /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts>.
Add the status checks named in the required C<contexts> to the ones
the protected branch requires. It returns a list of
L<Ghojo::Type::Value::String>, one for the name of each check the
branch now requires.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#add-status-check-contexts>

=item * repos/add-team-access-restrictions

C<POST /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams>.
Add team access restrictions, giving the teams whose slugs are in the
required C<teams> push access to the protected branch. It returns the
L<Ghojo::Type::Organization::Team> objects that can push to the
branch.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#add-team-access-restrictions>

=item * repos/add-user-access-restrictions

C<POST /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users>.
Add user access restrictions, giving the users whose logins are in the
required C<users> push access to the protected branch. It returns the
L<Ghojo::Type::User> objects that can push to the branch.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#add-user-access-restrictions>

=item * repos/cancel-pages-deployment

C<POST /repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}/cancel>.
Cancel a GitHub Pages deployment. C<pages_deployment_id> is the
deployment's ID or its commit SHA. This response returns no message
body.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#cancel-a-github-pages-deployment>

=item * repos/check-automated-security-fixes

C<GET /repos/{owner}/{repo}/automated-security-fixes>. Check if
Dependabot security updates are enabled for a repository. It returns a
L<Ghojo::Type::Repository::AutomatedSecurityFixes> that says whether
they are enabled or paused. GitHub answers 404 when they are not
enabled. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-dependabot-security-updates-are-enabled-for-a-repository>

=item * repos/check-collaborator

C<GET /repos/{owner}/{repo}/collaborators/{username}>. Check if a user
is a repository collaborator. It returns true if C<username> is a
collaborator and false if not. Not implemented yet.

L<https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#check-if-a-user-is-a-repository-collaborator>

=item * repos/check-immutable-releases

C<GET /repos/{owner}/{repo}/immutable-releases>. Check if immutable
releases are enabled for a repository. It returns a
L<Ghojo::Type::Repository::ImmutableReleases> that says whether they
are enabled and whether the owner enforces them. GitHub answers 404
when they are not enabled. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-immutable-releases-are-enabled-for-a-repository>

=item * repos/check-private-vulnerability-reporting

C<GET /repos/{owner}/{repo}/private-vulnerability-reporting>. Check if
private vulnerability reporting is enabled for a repository. It returns
a L<Ghojo::Type::Repository::PrivateVulnerabilityReporting> that says
whether it is enabled. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-private-vulnerability-reporting-is-enabled-for-a-repository>

=item * repos/check-vulnerability-alerts

C<GET /repos/{owner}/{repo}/vulnerability-alerts>. Check if
vulnerability alerts are enabled for a repository. It returns true if
they are enabled and false if not. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-vulnerability-alerts-are-enabled-for-a-repository>

=item * repos/codeowners-errors

C<GET /repos/{owner}/{repo}/codeowners/errors>. List CODEOWNERS errors,
the syntax errors in the repository's CODEOWNERS file. Give C<ref> to
check the file in a branch, tag, or commit other than the default
branch. It returns a L<Ghojo::Type::Repository::CodeownersErrors>. Not
implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-codeowners-errors>

=item * repos/compare-commits

C<GET /repos/{owner}/{repo}/compare/{basehead}>. Compare two commits.
C<basehead> is C<BASE...HEAD>, or C<USERNAME:BASE...USERNAME:HEAD> to
compare across forks. C<page> and C<per_page> page through the commits
in the comparison. It returns a L<Ghojo::Type::Repository::Comparison>,
or the diff or patch for those media types. Not implemented yet.

L<https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#compare-two-commits>

=item * repos/create-attestation

C<POST /repos/{owner}/{repo}/attestations>. Create an attestation from
the Sigstore bundle in the required C<bundle>. It returns a
L<Ghojo::Type::Attestation::CreateResult> that has only the new
attestation's ID.

L<https://docs.github.com/rest/repos/attestations?apiVersion=2026-03-10#create-an-attestation>

=item * repos/create-autolink

C<POST /repos/{owner}/{repo}/autolinks>. Create an autolink reference
for a repository, which links C<key_prefix> followed by a reference
number to C<url_template>. Both are required. It returns a
L<Ghojo::Type::Repository::Autolink>.

L<https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#create-an-autolink-reference-for-a-repository>

=item * repos/create-commit-comment

C<POST /repos/{owner}/{repo}/commits/{commit_sha}/comments>. Create a
commit comment, the required C<body>, on the commit C<commit_sha>.
Give C<path> and C<position> to comment on a line of the diff. It
returns a L<Ghojo::Type::Repository::Commit::Comment>.

L<https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#create-a-commit-comment>

=item * repos/create-commit-signature-protection

C<POST /repos/{owner}/{repo}/branches/{branch}/protection/required_signatures>.
Create commit signature protection, so the protected branch requires
signed commits. It returns a
L<Ghojo::Type::Repository::Branch::Protection::AdminEnforced> that
says whether the setting is enabled.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#create-commit-signature-protection>

=item * repos/create-commit-status

C<POST /repos/{owner}/{repo}/statuses/{sha}>. Create a commit status
for the commit C<sha>, with the required C<state> of C<error>,
C<failure>, C<pending>, or C<success>. It returns a
L<Ghojo::Type::Repository::Commit::Status>.

L<https://docs.github.com/rest/commits/statuses?apiVersion=2026-03-10#create-a-commit-status>

=item * repos/create-deploy-key

C<POST /repos/{owner}/{repo}/keys>. Create a deploy key from the public
key in the required C<key>. Give C<read_only> to keep the key from
writing to the repository. It returns a
L<Ghojo::Type::Repository::DeployKey>.

L<https://docs.github.com/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10#create-a-deploy-key>

=item * repos/create-deployment

C<POST /repos/{owner}/{repo}/deployments>. Create a deployment of the
required C<ref>, a branch, tag, or SHA. With a 201, it returns a
L<Ghojo::Type::Repository::Deployment>. When GitHub merges the default
branch into C<ref> instead of deploying, it answers 202 with only a
message, and the success holds a
L<Ghojo::Type::Repository::Deployment> with no fields; create the
deployment again once the merge is done.

L<https://docs.github.com/rest/deployments/deployments?apiVersion=2026-03-10#create-a-deployment>

=item * repos/create-deployment-branch-policy

C<POST /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies>.
Create a deployment branch policy, so the branches or tags whose names
match the required pattern C<name> can deploy to the environment.
C<type> is C<branch> or C<tag>. It returns a
L<Ghojo::Type::Repository::Environment::BranchPolicy>.

L<https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#create-a-deployment-branch-policy>

=item * repos/create-deployment-protection-rule

C<POST /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules>.
Create a custom deployment protection rule on an environment, enabling
the app C<integration_id>. No body value is required. It returns a
L<Ghojo::Type::Repository::Environment::DeploymentProtectionRule>.

L<https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#create-a-custom-deployment-protection-rule-on-an-environment>

=item * repos/create-deployment-status

C<POST /repos/{owner}/{repo}/deployments/{deployment_id}/statuses>.
Create a deployment status with the required C<state> of the
deployment C<deployment_id>. It returns a
L<Ghojo::Type::Repository::Deployment::Status>.

L<https://docs.github.com/rest/deployments/statuses?apiVersion=2026-03-10#create-a-deployment-status>

=item * repos/create-dispatch-event

C<POST /repos/{owner}/{repo}/dispatches>. Create a repository dispatch
event, which sends a C<repository_dispatch> webhook event named by the
required C<event_type>, with the extra data in C<client_payload>. This
response returns no message body.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#create-a-repository-dispatch-event>

=item * repos/create-for-authenticated-user

C<POST /user/repos>. Create a repository for the authenticated user. It
returns a L<Ghojo::Type::Repository>.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#create-a-repository-for-the-authenticated-user>

=item * repos/create-fork

C<POST /repos/{owner}/{repo}/forks>. Create a fork of the repository for
the token user, or in C<organization>. Give C<name> to name the fork
and C<default_branch_only> to fork only the default branch. No body
value is required. GitHub answers 202 and makes the fork later, so the
fork's git objects may not be there yet. It returns the new fork as a
L<Ghojo::Type::Repository>.

L<https://docs.github.com/rest/repos/forks?apiVersion=2026-03-10#create-a-fork>

=item * repos/create-in-org

C<POST /orgs/{org}/repos>. Create an organization repository. It returns
a L<Ghojo::Type::Repository>.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#create-an-organization-repository>

=item * repos/create-or-update-environment

C<PUT /repos/{owner}/{repo}/environments/{environment_name}>. Create or
update an environment. It returns a
L<Ghojo::Type::Repository::Environment>.

L<https://docs.github.com/rest/deployments/environments?apiVersion=2026-03-10#create-or-update-an-environment>

=item * repos/create-or-update-file-contents

C<PUT /repos/{owner}/{repo}/contents/{path}>. Create or update file
contents. It takes the required commit C<message> and the file's
C<content>, and the C<sha> of the file it replaces when updating one.
GitHub wants C<content> encoded as Base64; encode it before the call,
since Ghojo sends it as given. It returns a
L<Ghojo::Type::Repository::Content::FileCommit>.

L<https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#create-or-update-file-contents>

=item * repos/create-org-ruleset

C<POST /orgs/{org}/rulesets>. Create an organization repository
ruleset. It takes the required C<name> and C<enforcement> and the
optional C<target>, C<bypass_actors>, C<conditions> and C<rules>, and
returns the new ruleset as a L<Ghojo::Type::Ruleset>.

L<https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#create-an-organization-repository-ruleset>

=item * repos/create-pages-deployment

C<POST /repos/{owner}/{repo}/pages/deployments>. Create a GitHub Pages
deployment of the artifact that C<artifact_id> or C<artifact_url>
names; give at least one of them. C<pages_build_version> and
C<oidc_token> are required. It returns a
L<Ghojo::Type::Repository::Pages::Deployment>.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#create-a-github-pages-deployment>

=item * repos/create-pages-site

C<POST /repos/{owner}/{repo}/pages>. Create a GitHub Pages site. Give
C<build_type> (C<legacy> or C<workflow>), C<source> (the branch and
path to publish), or both; it needs at least one. It returns a
L<Ghojo::Type::Repository::Pages>.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#create-a-apiname-pages-site>

=item * repos/create-release

C<POST /repos/{owner}/{repo}/releases>. Create a release for the
required tag C<tag_name>, which GitHub creates from
C<target_commitish> if it doesn't exist. When that commit changes a
workflow file, a classic token also needs the C<workflow> scope. It
returns a L<Ghojo::Type::Repository::Release>.

L<https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#create-a-release>

=item * repos/create-repo-ruleset

C<POST /repos/{owner}/{repo}/rulesets>. Create a repository ruleset
named C<name> with the C<enforcement> C<disabled>, C<active>, or
C<evaluate>; both are required. C<target> is C<branch>, C<tag>, or
C<push>. It returns a L<Ghojo::Type::Ruleset>.

L<https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#create-a-repository-ruleset>

=item * repos/create-using-template

C<POST /repos/{template_owner}/{template_repo}/generate>. Create a
repository using a template, the repository C<template_repo> of
C<template_owner>. The new repository is the required C<name>, owned
by C<owner> or the token user. It returns a
L<Ghojo::Type::Repository>.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#create-a-repository-using-a-template>

=item * repos/create-webhook

C<POST /repos/{owner}/{repo}/hooks>. Create a repository webhook that
sends the C<events> to the URL in C<config>. No body value is
required. It returns a L<Ghojo::Type::Hook>.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#create-a-repository-webhook>

=item * repos/custom-properties-for-repos-create-or-update-repository-values

C<PATCH /repos/{owner}/{repo}/properties/values>. Create or update
custom property values for a repository. The required C<properties>
is an array of property names and values; an C<undef> value unsets
the property. This response returns no message body.

L<https://docs.github.com/rest/repos/custom-properties?apiVersion=2026-03-10#create-or-update-custom-property-values-for-a-repository>

=item * repos/custom-properties-for-repos-get-repository-values

C<GET /repos/{owner}/{repo}/properties/values>. Get all custom property
values for a repository. It returns a list of
L<Ghojo::Type::Organization::CustomProperty::Value>. Not implemented
yet.

L<https://docs.github.com/rest/repos/custom-properties?apiVersion=2026-03-10#get-all-custom-property-values-for-a-repository>

=item * repos/decline-invitation-for-authenticated-user

C<DELETE /user/repository_invitations/{invitation_id}>. Decline a
repository invitation. It takes the C<invitation_id> of an invitation
to the token user. GitHub answers 204, or 304 (not modified). This
response returns no message body.

L<https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#decline-a-repository-invitation>

=item * repos/delete

C<DELETE /repos/{owner}/{repo}>. Delete a repository. This response
returns no message body.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#delete-a-repository>

=item * repos/delete-access-restrictions

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions>.
Delete access restrictions, so the protected branch no longer limits
who can push to it. This response returns no message body.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-access-restrictions>

=item * repos/delete-admin-branch-protection

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins>.
Delete admin branch protection, so the protected branch's rules no
longer apply to administrators. This response returns no message
body.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-admin-branch-protection>

=item * repos/delete-an-environment

C<DELETE /repos/{owner}/{repo}/environments/{environment_name}>. Delete an
environment. This response returns no message body.

L<https://docs.github.com/rest/deployments/environments?apiVersion=2026-03-10#delete-an-environment>

=item * repos/delete-autolink

C<DELETE /repos/{owner}/{repo}/autolinks/{autolink_id}>. Delete an
autolink reference from a repository. This response returns no
message body.

L<https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#delete-an-autolink-reference-from-a-repository>

=item * repos/delete-branch-protection

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection>. Delete
branch protection, so the branch is no longer protected. This
response returns no message body.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-branch-protection>

=item * repos/delete-commit-comment

C<DELETE /repos/{owner}/{repo}/comments/{comment_id}>. Delete a commit
comment. This response returns no message body.

L<https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#delete-a-commit-comment>

=item * repos/delete-commit-signature-protection

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_signatures>.
Delete commit signature protection, so the protected branch no longer
requires signed commits. This response returns no message body.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-commit-signature-protection>

=item * repos/delete-deploy-key

C<DELETE /repos/{owner}/{repo}/keys/{key_id}>. Delete a deploy key.
This response returns no message body.

L<https://docs.github.com/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10#delete-a-deploy-key>

=item * repos/delete-deployment

C<DELETE /repos/{owner}/{repo}/deployments/{deployment_id}>. Delete a
deployment. When the repository has more than one deployment, only an
inactive one can be deleted. This response returns no message body.

L<https://docs.github.com/rest/deployments/deployments?apiVersion=2026-03-10#delete-a-deployment>

=item * repos/delete-deployment-branch-policy

C<DELETE /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}>.
Delete a deployment branch policy from the environment. This response
returns no message body.

L<https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#delete-a-deployment-branch-policy>

=item * repos/delete-file

C<DELETE /repos/{owner}/{repo}/contents/{path}>. Delete a file. It returns
a L<Ghojo::Type::Repository::Content::FileCommit>.

L<https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#delete-a-file>

=item * repos/delete-invitation

C<DELETE /repos/{owner}/{repo}/invitations/{invitation_id}>. Delete a
repository invitation. This response returns no message body.

L<https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#delete-a-repository-invitation>

=item * repos/delete-org-ruleset

C<DELETE /orgs/{org}/rulesets/{ruleset_id}>. Delete an organization
repository ruleset. This response returns no message body.

L<https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#delete-an-organization-repository-ruleset>

=item * repos/delete-pages-site

C<DELETE /repos/{owner}/{repo}/pages>. Delete a GitHub Pages site.
This response returns no message body.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#delete-a-apiname-pages-site>

=item * repos/delete-pull-request-review-protection

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews>.
Delete pull request review protection, so the protected branch no
longer requires pull request reviews. This response returns no
message body.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-pull-request-review-protection>

=item * repos/delete-release

C<DELETE /repos/{owner}/{repo}/releases/{release_id}>. Delete a
release. This response returns no message body.

L<https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#delete-a-release>

=item * repos/delete-release-asset

C<DELETE /repos/{owner}/{repo}/releases/assets/{asset_id}>. Delete a
release asset. This response returns no message body.

L<https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#delete-a-release-asset>

=item * repos/delete-repo-ruleset

C<DELETE /repos/{owner}/{repo}/rulesets/{ruleset_id}>. Delete a
repository ruleset. This response returns no message body.

L<https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#delete-a-repository-ruleset>

=item * repos/delete-webhook

C<DELETE /repos/{owner}/{repo}/hooks/{hook_id}>. Delete a repository
webhook. This response returns no message body.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#delete-a-repository-webhook>

=item * repos/disable-automated-security-fixes

C<DELETE /repos/{owner}/{repo}/automated-security-fixes>. Disable
Dependabot security updates for the repository. This response returns
no message body.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#disable-dependabot-security-updates>

=item * repos/disable-deployment-protection-rule

C<DELETE /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/{protection_rule_id}>.
Disable a custom protection rule for an environment. This response
returns no message body.

L<https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#disable-a-custom-protection-rule-for-an-environment>

=item * repos/disable-immutable-releases

C<DELETE /repos/{owner}/{repo}/immutable-releases>. Disable immutable
releases for the repository. This response returns no message body.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#disable-immutable-releases>

=item * repos/disable-private-vulnerability-reporting

C<DELETE /repos/{owner}/{repo}/private-vulnerability-reporting>. Disable
private vulnerability reporting for a repository. This response returns
no message body.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#disable-private-vulnerability-reporting-for-a-repository>

=item * repos/disable-vulnerability-alerts

C<DELETE /repos/{owner}/{repo}/vulnerability-alerts>. Disable
vulnerability alerts and the dependency graph for the repository.
This response returns no message body.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#disable-vulnerability-alerts>

=item * repos/download-tarball-archive

C<GET /repos/{owner}/{repo}/tarball/{ref}>. Download a repository
archive (tar) of C<ref>. GitHub answers with a temporary URL for the
archive, and Ghojo fetches the archive from it. It returns a
L<Ghojo::Type::Download>. Not implemented yet.

L<https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#download-a-repository-archive-tar>

=item * repos/download-zipball-archive

C<GET /repos/{owner}/{repo}/zipball/{ref}>. Download a repository
archive (zip) of C<ref>. GitHub answers with a temporary URL for the
archive, and Ghojo fetches the archive from it. It returns a
L<Ghojo::Type::Download>. Not implemented yet.

L<https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#download-a-repository-archive-zip>

=item * repos/enable-automated-security-fixes

C<PUT /repos/{owner}/{repo}/automated-security-fixes>. Enable Dependabot
security updates for the repository. This response returns no
message body.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#enable-dependabot-security-updates>

=item * repos/enable-immutable-releases

C<PUT /repos/{owner}/{repo}/immutable-releases>. Enable immutable
releases for the repository. This response returns no message body.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#enable-immutable-releases>

=item * repos/enable-private-vulnerability-reporting

C<PUT /repos/{owner}/{repo}/private-vulnerability-reporting>. Enable
private vulnerability reporting for a repository. This response returns
no message body.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#enable-private-vulnerability-reporting-for-a-repository>

=item * repos/enable-vulnerability-alerts

C<PUT /repos/{owner}/{repo}/vulnerability-alerts>. Enable vulnerability
alerts and the dependency graph for the repository. GitHub answers 202
when it also restores earlier Dependabot alerts; that work happens
later. This response returns no message body.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#enable-vulnerability-alerts>

=item * repos/generate-release-notes

C<POST /repos/{owner}/{repo}/releases/generate-notes>. Generate release
notes content for a release of the required C<tag_name>, without
saving them. Give C<previous_tag_name> to choose where the changes
start. It returns a L<Ghojo::Type::Repository::Release::Notes> with a
name and a Markdown body.

L<https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#generate-release-notes-content-for-a-release>

=item * repos/get

C<GET /repos/{owner}/{repo}>. Get a repository. It returns a
L<Ghojo::Type::Repository>.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#get-a-repository>

=item * repos/get-access-restrictions

C<GET /repos/{owner}/{repo}/branches/{branch}/protection/restrictions>.
Get access restrictions, the users, teams and apps that can push to a
protected branch. It returns a
L<Ghojo::Type::Repository::Branch::Protection::Restrictions>. Not
implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-access-restrictions>

=item * repos/get-admin-branch-protection

C<GET /repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins>.
Get admin branch protection, whether the branch's protection applies to
administrators too. It returns a
L<Ghojo::Type::Repository::Branch::Protection::AdminEnforced>. Not
implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-admin-branch-protection>

=item * repos/get-all-deployment-protection-rules

C<GET /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules>.
Get all deployment protection rules for an environment, the custom
rules enabled for it. It returns
L<Ghojo::Type::Repository::Environment::DeploymentProtectionRule>
objects. Not implemented yet.

L<https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#get-all-deployment-protection-rules-for-an-environment>

=item * repos/get-all-environments

C<GET /repos/{owner}/{repo}/environments>. List environments. It returns
L<Ghojo::Type::Repository::Environment> objects, which GitHub sends in
pages under C<environments>.

L<https://docs.github.com/rest/deployments/environments?apiVersion=2026-03-10#list-environments>

=item * repos/get-all-status-check-contexts

C<GET /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts>.
Get all status check contexts, the names of the checks a protected
branch requires. It returns a list of L<Ghojo::Type::Value::String>,
one for the name of each check. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-all-status-check-contexts>

=item * repos/get-all-topics

C<GET /repos/{owner}/{repo}/topics>. Get all repository topics. It
returns a L<Ghojo::Type::Repository::Topic>.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#get-all-repository-topics>

=item * repos/get-apps-with-access-to-protected-branch

C<GET /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps>.
Get apps with access to the protected branch, the GitHub Apps that can
push to it. It returns L<Ghojo::Type::App> objects. Not implemented
yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-apps-with-access-to-the-protected-branch>

=item * repos/get-autolink

C<GET /repos/{owner}/{repo}/autolinks/{autolink_id}>. Get an autolink
reference of a repository. It returns a
L<Ghojo::Type::Repository::Autolink>. Not implemented yet.

L<https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#get-an-autolink-reference-of-a-repository>

=item * repos/get-branch

C<GET /repos/{owner}/{repo}/branches/{branch}>. Get a branch, with its
latest commit and whether it is protected. It returns a
L<Ghojo::Type::Repository::Branch>. Not implemented yet.

L<https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#get-a-branch>

=item * repos/get-branch-protection

C<GET /repos/{owner}/{repo}/branches/{branch}/protection>. Get branch
protection, all the protection settings of a branch. It returns a
L<Ghojo::Type::Repository::Branch::Protection>. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-branch-protection>

=item * repos/get-branch-rules

C<GET /repos/{owner}/{repo}/rules/branches/{branch}>. Get rules for a
branch, every active rule that applies to it from any ruleset. It
returns L<Ghojo::Type::Ruleset::Rule> objects, which GitHub sends in
pages. Not implemented yet.

L<https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-rules-for-a-branch>

=item * repos/get-clones

C<GET /repos/{owner}/{repo}/traffic/clones>. Get repository clones for
the last 14 days, counted by C<day> or C<week> as C<per> says. It
returns a L<Ghojo::Type::Repository::Traffic>. Not implemented yet.

L<https://docs.github.com/rest/metrics/traffic?apiVersion=2026-03-10#get-repository-clones>

=item * repos/get-code-frequency-stats

C<GET /repos/{owner}/{repo}/stats/code_frequency>. Get the weekly
commit activity, the additions and deletions for each week. It returns
L<Ghojo::Type::Repository::CodeFrequencyStat> objects. GitHub answers
202 while it computes the statistics, and 204 when there are none.
This response returns no message body. Not implemented yet.

L<https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-weekly-commit-activity>

=item * repos/get-collaborator-permission-level

C<GET /repos/{owner}/{repo}/collaborators/{username}/permission>. Get
repository permissions for a user. It returns a
L<Ghojo::Type::Repository::CollaboratorPermission>. Not implemented
yet.

L<https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#get-repository-permissions-for-a-user>

=item * repos/get-combined-status-for-ref

C<GET /repos/{owner}/{repo}/commits/{ref}/status>. Get the combined
status for a specific reference, the overall state and the latest
status for each context. It returns a
L<Ghojo::Type::Repository::Commit::CombinedStatus>. Not implemented
yet.

L<https://docs.github.com/rest/commits/statuses?apiVersion=2026-03-10#get-the-combined-status-for-a-specific-reference>

=item * repos/get-commit

C<GET /repos/{owner}/{repo}/commits/{ref}>. Get a commit. It returns a
L<Ghojo::Type::Repository::Commit>.

L<https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#get-a-commit>

=item * repos/get-commit-activity-stats

C<GET /repos/{owner}/{repo}/stats/commit_activity>. Get the last year
of commit activity, the commits for each day grouped by week. It
returns L<Ghojo::Type::Repository::CommitActivity> objects. GitHub
answers 202 while it computes the statistics, and 204 when there are
none. This response returns no message body. Not implemented yet.

L<https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-last-year-of-commit-activity>

=item * repos/get-commit-comment

C<GET /repos/{owner}/{repo}/comments/{comment_id}>. Get a commit
comment. It returns a L<Ghojo::Type::Repository::Commit::Comment>. Not
implemented yet.

L<https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#get-a-commit-comment>

=item * repos/get-commit-signature-protection

C<GET /repos/{owner}/{repo}/branches/{branch}/protection/required_signatures>.
Get commit signature protection, whether the protected branch requires
signed commits. It returns a
L<Ghojo::Type::Repository::Branch::Protection::AdminEnforced>, whose
C<enabled> says whether the setting is on. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-commit-signature-protection>

=item * repos/get-community-profile-metrics

C<GET /repos/{owner}/{repo}/community/profile>. Get community profile
metrics, a health percentage and which community files the repository
has. It returns a L<Ghojo::Type::Repository::CommunityProfile>. Not
implemented yet.

L<https://docs.github.com/rest/metrics/community?apiVersion=2026-03-10#get-community-profile-metrics>

=item * repos/get-content

C<GET /repos/{owner}/{repo}/contents/{path}>. Get repository content. It
returns a L<Ghojo::Type::Repository::Content> of the kind the path is.

L<https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#get-repository-content>

=item * repos/get-contributors-stats

C<GET /repos/{owner}/{repo}/stats/contributors>. Get all contributor
commit activity, each contributor's total commits and weekly additions,
deletions and commits. It returns
L<Ghojo::Type::Repository::ContributorActivity> objects. GitHub
answers 202 while it computes the statistics, and 204 when there are
none. This response returns no message body. Not implemented yet.

L<https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-all-contributor-commit-activity>

=item * repos/get-custom-deployment-protection-rule

C<GET /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/{protection_rule_id}>.
Get a custom deployment protection rule enabled for an environment. It
returns a
L<Ghojo::Type::Repository::Environment::DeploymentProtectionRule>. Not
implemented yet.

L<https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#get-a-custom-deployment-protection-rule>

=item * repos/get-deploy-key

C<GET /repos/{owner}/{repo}/keys/{key_id}>. Get a deploy key. It
returns a L<Ghojo::Type::Repository::DeployKey>. Not implemented yet.

L<https://docs.github.com/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10#get-a-deploy-key>

=item * repos/get-deployment

C<GET /repos/{owner}/{repo}/deployments/{deployment_id}>. Get a
deployment. It returns a L<Ghojo::Type::Repository::Deployment>. Not
implemented yet.

L<https://docs.github.com/rest/deployments/deployments?apiVersion=2026-03-10#get-a-deployment>

=item * repos/get-deployment-branch-policy

C<GET /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}>.
Get a deployment branch policy for an environment. It returns a
L<Ghojo::Type::Repository::Environment::BranchPolicy>. Not implemented
yet.

L<https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#get-a-deployment-branch-policy>

=item * repos/get-deployment-status

C<GET /repos/{owner}/{repo}/deployments/{deployment_id}/statuses/{status_id}>.
Get a deployment status. It returns a
L<Ghojo::Type::Repository::Deployment::Status>. Not implemented yet.

L<https://docs.github.com/rest/deployments/statuses?apiVersion=2026-03-10#get-a-deployment-status>

=item * repos/get-environment

C<GET /repos/{owner}/{repo}/environments/{environment_name}>. Get an
environment. It returns a L<Ghojo::Type::Repository::Environment>.

L<https://docs.github.com/rest/deployments/environments?apiVersion=2026-03-10#get-an-environment>

=item * repos/get-hash-algorithm

C<GET /repos/{owner}/{repo}/hash-algorithm>. Get the hash algorithm for
a repository, such as SHA-1 or SHA-256. It returns a
L<Ghojo::Type::Repository::HashAlgorithm>. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#get-the-hash-algorithm-for-a-repository>

=item * repos/get-latest-pages-build

C<GET /repos/{owner}/{repo}/pages/builds/latest>. Get latest Pages
build. It returns a L<Ghojo::Type::Repository::Pages::Build>. Not
implemented yet.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-latest-pages-build>

=item * repos/get-latest-release

C<GET /repos/{owner}/{repo}/releases/latest>. Get the latest release,
the newest published release that isn't a draft or a prerelease. It
returns a L<Ghojo::Type::Repository::Release>. Not implemented yet.

L<https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#get-the-latest-release>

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

=item * repos/get-pages

C<GET /repos/{owner}/{repo}/pages>. Get a GitHub Pages site. It returns
a L<Ghojo::Type::Repository::Pages>. Not implemented yet.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-a-apiname-pages-site>

=item * repos/get-pages-build

C<GET /repos/{owner}/{repo}/pages/builds/{build_id}>. Get GitHub Pages
build. It returns a L<Ghojo::Type::Repository::Pages::Build>. Not
implemented yet.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-apiname-pages-build>

=item * repos/get-pages-deployment

C<GET /repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}>.
Get the status of a GitHub Pages deployment. C<pages_deployment_id> is
the deployment's ID or its commit SHA. It returns a
L<Ghojo::Type::Repository::Pages::Deployment::Status>. Not implemented
yet.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-the-status-of-a-github-pages-deployment>

=item * repos/get-pages-health-check

C<GET /repos/{owner}/{repo}/pages/health>. Get a DNS health check for
GitHub Pages, for the site's custom domain. It returns a
L<Ghojo::Type::Repository::Pages::HealthCheck>. GitHub answers 202
while it runs the check; ask again later for the result. Not
implemented yet.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-a-dns-health-check-for-github-pages>

=item * repos/get-participation-stats

C<GET /repos/{owner}/{repo}/stats/participation>. Get the weekly commit
count for the last 52 weeks, for the owner and for everyone. It returns
a L<Ghojo::Type::Repository::ParticipationStats>. Not implemented yet.

L<https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-weekly-commit-count>

=item * repos/get-pull-request-review-protection

C<GET /repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews>.
Get pull request review protection, the reviews a protected branch
requires before a merge. It returns a
L<Ghojo::Type::Repository::Branch::Protection::PullRequestReview>. Not
implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-pull-request-review-protection>

=item * repos/get-punch-card-stats

C<GET /repos/{owner}/{repo}/stats/punch_card>. Get the hourly commit
count for each day, as day, hour and count triples. It returns
L<Ghojo::Type::Repository::CodeFrequencyStat> objects. GitHub answers
204 when there are no statistics. This response returns no message
body. Not implemented yet.

L<https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-hourly-commit-count-for-each-day>

=item * repos/get-readme

C<GET /repos/{owner}/{repo}/readme>. Get a repository README. It returns a
L<Ghojo::Type::Repository::Content::File>.

L<https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#get-a-repository-readme>

=item * repos/get-readme-in-directory

C<GET /repos/{owner}/{repo}/readme/{dir}>. Get a repository README for a
directory. It returns a L<Ghojo::Type::Repository::Content::File>.

L<https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#get-a-repository-readme-for-a-directory>

=item * repos/get-release

C<GET /repos/{owner}/{repo}/releases/{release_id}>. Get a release. It
returns a L<Ghojo::Type::Repository::Release>. Not implemented yet.

L<https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#get-a-release>

=item * repos/get-release-asset

C<GET /repos/{owner}/{repo}/releases/assets/{asset_id}>. Get a release
asset. It returns a L<Ghojo::Type::Repository::Release::Asset>, whose
C<browser_download_url> has the asset's contents. Not implemented yet.

L<https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#get-a-release-asset>

=item * repos/get-release-by-tag

C<GET /repos/{owner}/{repo}/releases/tags/{tag}>. Get a release by tag
name, the published release for C<tag>. It returns a
L<Ghojo::Type::Repository::Release>. Not implemented yet.

L<https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#get-a-release-by-tag-name>

=item * repos/get-repo-rule-suite

C<GET /repos/{owner}/{repo}/rulesets/rule-suites/{rule_suite_id}>. Get
a repository rule suite, the results of evaluating the rules for one
push. It returns a L<Ghojo::Type::Repository::RuleSuite>. Not
implemented yet.

L<https://docs.github.com/rest/repos/rule-suites?apiVersion=2026-03-10#get-a-repository-rule-suite>

=item * repos/get-repo-rule-suites

C<GET /repos/{owner}/{repo}/rulesets/rule-suites>. List repository rule
suites, filtered by ref, time period, actor, result or evaluation
status. It returns L<Ghojo::Type::Repository::RuleSuite> objects,
which GitHub sends in pages. Not implemented yet.

L<https://docs.github.com/rest/repos/rule-suites?apiVersion=2026-03-10#list-repository-rule-suites>

=item * repos/get-repo-ruleset

C<GET /repos/{owner}/{repo}/rulesets/{ruleset_id}>. Get a repository
ruleset. Only users with write access to the ruleset see its
C<bypass_actors>. It returns a L<Ghojo::Type::Ruleset>. Not
implemented yet.

L<https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-a-repository-ruleset>

=item * repos/get-repo-ruleset-history

C<GET /repos/{owner}/{repo}/rulesets/{ruleset_id}/history>. Get
repository ruleset history, the versions of a ruleset. It returns
L<Ghojo::Type::Ruleset::Version> objects, which GitHub sends in
pages. Not implemented yet.

L<https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-repository-ruleset-history>

=item * repos/get-repo-ruleset-version

C<GET /repos/{owner}/{repo}/rulesets/{ruleset_id}/history/{version_id}>.
Get repository ruleset version, with the ruleset as it was in that
version. It returns a L<Ghojo::Type::Ruleset::Version>. Not
implemented yet.

L<https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-repository-ruleset-version>

=item * repos/get-repo-rulesets

C<GET /repos/{owner}/{repo}/rulesets>. Get all repository rulesets,
including those from higher levels unless C<includes_parents> is false.
It returns L<Ghojo::Type::Ruleset> objects, which GitHub sends in
pages. Not implemented yet.

L<https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-all-repository-rulesets>

=item * repos/get-status-checks-protection

C<GET /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks>.
Get status checks protection, the checks a protected branch requires
before a merge. It returns a
L<Ghojo::Type::Repository::Branch::Protection::StatusChecks>. Not
implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-status-checks-protection>

=item * repos/get-teams-with-access-to-protected-branch

C<GET /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams>.
Get teams with access to the protected branch, the teams that can push
to it. It returns L<Ghojo::Type::Organization::Team> objects. Not
implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-teams-with-access-to-the-protected-branch>

=item * repos/get-top-paths

C<GET /repos/{owner}/{repo}/traffic/popular/paths>. Get top referral
paths, the ten most viewed content paths of the last 14 days. It
returns L<Ghojo::Type::Repository::Traffic::Path> objects. Not
implemented yet.

L<https://docs.github.com/rest/metrics/traffic?apiVersion=2026-03-10#get-top-referral-paths>

=item * repos/get-top-referrers

C<GET /repos/{owner}/{repo}/traffic/popular/referrers>. Get top
referral sources, the ten top referrers of the last 14 days. It
returns L<Ghojo::Type::Repository::Traffic::Referrer> objects. Not
implemented yet.

L<https://docs.github.com/rest/metrics/traffic?apiVersion=2026-03-10#get-top-referral-sources>

=item * repos/get-users-with-access-to-protected-branch

C<GET /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users>.
Get users with access to the protected branch, the users who can push
to it. It returns L<Ghojo::Type::User> objects. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-users-with-access-to-the-protected-branch>

=item * repos/get-views

C<GET /repos/{owner}/{repo}/traffic/views>. Get page views for the last
14 days, counted by C<day> or C<week> as C<per> says. It returns a
L<Ghojo::Type::Repository::Traffic>. Not implemented yet.

L<https://docs.github.com/rest/metrics/traffic?apiVersion=2026-03-10#get-page-views>

=item * repos/get-webhook

C<GET /repos/{owner}/{repo}/hooks/{hook_id}>. Get a repository webhook.
It returns a L<Ghojo::Type::Hook>. Not implemented yet.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#get-a-repository-webhook>

=item * repos/get-webhook-config-for-repo

C<GET /repos/{owner}/{repo}/hooks/{hook_id}/config>. Get a webhook
configuration for a repository: its URL, content type, secret and SSL
setting. It returns a L<Ghojo::Type::Hook::Config>. Not implemented
yet.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#get-a-webhook-configuration-for-a-repository>

=item * repos/get-webhook-delivery

C<GET /repos/{owner}/{repo}/hooks/{hook_id}/deliveries/{delivery_id}>.
Get a delivery for a repository webhook, with its request and response.
It returns a L<Ghojo::Type::Hook::Delivery>. Not implemented yet.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#get-a-delivery-for-a-repository-webhook>

=item * repos/list-activities

C<GET /repos/{owner}/{repo}/activity>. List repository activities, such
as pushes, merges and branch changes, filtered by ref, actor, time
period or activity type. It returns
L<Ghojo::Type::Repository::Activity> objects, which GitHub sends in
pages it marks with the C<before> and C<after> cursors. Not
implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-activities>

=item * repos/list-attestations

C<GET /repos/{owner}/{repo}/attestations/{subject_digest}>. List
attestations for the artifact whose SHA256 digest is C<subject_digest>.
It returns L<Ghojo::Type::Attestation> objects, which GitHub
sends in pages it marks with the C<before> and C<after> cursors. Not
implemented yet.

L<https://docs.github.com/rest/repos/attestations?apiVersion=2026-03-10#list-attestations>

=item * repos/list-autolinks

C<GET /repos/{owner}/{repo}/autolinks>. Get all autolinks of a
repository. Only administrators of the repository can see them. It
returns L<Ghojo::Type::Repository::Autolink> objects. Not implemented
yet.

L<https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#get-all-autolinks-of-a-repository>

=item * repos/list-branches

C<GET /repos/{owner}/{repo}/branches>. List branches. Give C<protected>
to list only protected or only unprotected branches. It returns
L<Ghojo::Type::Repository::Branch> objects, which GitHub sends in
pages. Not implemented yet.

L<https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#list-branches>

=item * repos/list-branches-for-head-commit

C<GET /repos/{owner}/{repo}/commits/{commit_sha}/branches-where-head>.
List branches for HEAD commit, the branches whose latest commit is
C<commit_sha>. It returns L<Ghojo::Type::Repository::Branch> objects.
Not implemented yet.

L<https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#list-branches-for-head-commit>

=item * repos/list-collaborators

C<GET /repos/{owner}/{repo}/collaborators>. List repository
collaborators, filtered by C<affiliation> or C<permission>. It returns
L<Ghojo::Type::User> objects, which GitHub sends in pages. Not
implemented yet.

L<https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#list-repository-collaborators>

=item * repos/list-comments-for-commit

C<GET /repos/{owner}/{repo}/commits/{commit_sha}/comments>. List commit
comments on one commit. It returns
L<Ghojo::Type::Repository::Commit::Comment> objects, which GitHub sends
in pages. Not implemented yet.

L<https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#list-commit-comments>

=item * repos/list-commit-comments-for-repo

C<GET /repos/{owner}/{repo}/comments>. List commit comments for a
repository, oldest first. It returns
L<Ghojo::Type::Repository::Commit::Comment> objects, which GitHub sends
in pages. Not implemented yet.

L<https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#list-commit-comments-for-a-repository>

=item * repos/list-commit-statuses-for-ref

C<GET /repos/{owner}/{repo}/commits/{ref}/statuses>. List commit
statuses for a reference, newest first. It returns
L<Ghojo::Type::Repository::Commit::Status> objects, which GitHub sends
in pages. Not implemented yet.

L<https://docs.github.com/rest/commits/statuses?apiVersion=2026-03-10#list-commit-statuses-for-a-reference>

=item * repos/list-commits

C<GET /repos/{owner}/{repo}/commits>. List commits. It returns
L<Ghojo::Type::Repository::Commit> objects, which GitHub sends in pages.

L<https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#list-commits>

=item * repos/list-contributors

C<GET /repos/{owner}/{repo}/contributors>. List repository contributors.
It returns L<Ghojo::Type::Repository::Contributor> objects, which GitHub
sends in pages.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-contributors>

=item * repos/list-custom-deployment-rule-integrations

C<GET /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/apps>.
List custom deployment rule integrations available for an environment,
the GitHub Apps that can become protection rules for it. It returns
L<Ghojo::Type::Repository::Environment::DeploymentProtectionRule::App>
objects, which GitHub sends in pages. Not implemented yet.

L<https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#list-custom-deployment-rule-integrations-available-for-an-environment>

=item * repos/list-deploy-keys

C<GET /repos/{owner}/{repo}/keys>. List deploy keys. It returns
L<Ghojo::Type::Repository::DeployKey> objects, which GitHub sends in
pages. Not implemented yet.

L<https://docs.github.com/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10#list-deploy-keys>

=item * repos/list-deployment-branch-policies

C<GET /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies>.
List deployment branch policies for an environment. It returns
L<Ghojo::Type::Repository::Environment::BranchPolicy> objects, which
GitHub sends in pages. Not implemented yet.

L<https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#list-deployment-branch-policies>

=item * repos/list-deployment-statuses

C<GET /repos/{owner}/{repo}/deployments/{deployment_id}/statuses>. List
deployment statuses for a deployment. It returns
L<Ghojo::Type::Repository::Deployment::Status> objects, which GitHub
sends in pages. Not implemented yet.

L<https://docs.github.com/rest/deployments/statuses?apiVersion=2026-03-10#list-deployment-statuses>

=item * repos/list-deployments

C<GET /repos/{owner}/{repo}/deployments>. List deployments, filtered by
C<sha>, C<ref>, C<task> or C<environment>. It returns
L<Ghojo::Type::Repository::Deployment> objects, which GitHub sends in
pages. Not implemented yet.

L<https://docs.github.com/rest/deployments/deployments?apiVersion=2026-03-10#list-deployments>

=item * repos/list-for-authenticated-user

C<GET /user/repos>. List repositories for the authenticated user. It
returns L<Ghojo::Type::Repository> objects, which GitHub sends in pages.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repositories-for-the-authenticated-user>

=item * repos/list-for-org

C<GET /orgs/{org}/repos>. List organization repositories. It returns
L<Ghojo::Type::Repository> objects, which GitHub sends in pages.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-organization-repositories>

=item * repos/list-for-user

C<GET /users/{username}/repos>. List repositories for a user. It returns
L<Ghojo::Type::Repository> objects, which GitHub sends in pages.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repositories-for-a-user>

=item * repos/list-forks

C<GET /repos/{owner}/{repo}/forks>. List forks, in the order C<sort>
gives. It returns L<Ghojo::Type::Repository> objects, which GitHub
sends in pages. Not implemented yet.

L<https://docs.github.com/rest/repos/forks?apiVersion=2026-03-10#list-forks>

=item * repos/list-invitations

C<GET /repos/{owner}/{repo}/invitations>. List repository invitations
that are still open. It returns L<Ghojo::Type::Repository::Invitation>
objects, which GitHub sends in pages. Not implemented yet.

L<https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#list-repository-invitations>

=item * repos/list-invitations-for-authenticated-user

C<GET /user/repository_invitations>. List repository invitations for
the token user that are still open. It returns
L<Ghojo::Type::Repository::Invitation> objects, which GitHub sends in
pages. Not implemented yet.

L<https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#list-repository-invitations-for-the-authenticated-user>

=item * repos/list-issue-types

C<GET /repos/{owner}/{repo}/issue-types>. List issue types for a
repository. It returns L<Ghojo::Type::Organization::IssueType> objects.
Not implemented yet.

L<https://docs.github.com/rest/repos/issue-types?apiVersion=2026-03-10#list-issue-types-for-a-repository>

=item * repos/list-languages

C<GET /repos/{owner}/{repo}/languages>. List repository languages. It
returns a list of L<Ghojo::Type::Repository::Language>, one for each
language, with its name and byte count.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-languages>

=item * repos/list-pages-builds

C<GET /repos/{owner}/{repo}/pages/builds>. List GitHub Pages builds. It
returns L<Ghojo::Type::Repository::Pages::Build> objects, which GitHub
sends in pages. Not implemented yet.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#list-apiname-pages-builds>

=item * repos/list-planning-statuses

C<GET /repos/{owner}/{repo}/planning-statuses>. List planning statuses
for a repository. It returns
L<Ghojo::Type::Repository::PlanningStatus> objects. Not implemented
yet.

L<https://docs.github.com/rest/repos/planning-statuses?apiVersion=2026-03-10#list-planning-statuses-for-a-repository>

=item * repos/list-public

C<GET /repositories>. List public repositories in the order they were
created, starting after the repository ID C<since>. It returns
L<Ghojo::Type::Repository> objects, which GitHub sends in pages that
only C<since> selects. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-public-repositories>

=item * repos/list-pull-requests-associated-with-commit

C<GET /repos/{owner}/{repo}/commits/{commit_sha}/pulls>. List pull
requests associated with a commit. It returns
L<Ghojo::Type::Repository::PullRequest> objects, which GitHub sends in
pages. Not implemented yet.

L<https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#list-pull-requests-associated-with-a-commit>

=item * repos/list-release-assets

C<GET /repos/{owner}/{repo}/releases/{release_id}/assets>. List release
assets. It returns L<Ghojo::Type::Repository::Release::Asset> objects,
which GitHub sends in pages. Not implemented yet.

L<https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#list-release-assets>

=item * repos/list-releases

C<GET /repos/{owner}/{repo}/releases>. List releases. Only users with
push access see draft releases. It returns
L<Ghojo::Type::Repository::Release> objects, which GitHub sends in
pages. Not implemented yet.

L<https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#list-releases>

=item * repos/list-tags

C<GET /repos/{owner}/{repo}/tags>. List repository tags. It returns
L<Ghojo::Type::Repository::Tag> objects, which GitHub sends in pages.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-tags>

=item * repos/list-teams

C<GET /repos/{owner}/{repo}/teams>. List repository teams that the
token user can see. For a public repository, a team is listed only if
it added the repository itself. It returns
L<Ghojo::Type::Organization::Team> objects, which GitHub sends in
pages. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-teams>

=item * repos/list-webhook-deliveries

C<GET /repos/{owner}/{repo}/hooks/{hook_id}/deliveries>. List
deliveries for a repository webhook, filtered by C<status>. It returns
L<Ghojo::Type::Hook::Delivery> objects, which GitHub sends in pages it
marks with C<cursor>. Not implemented yet.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#list-deliveries-for-a-repository-webhook>

=item * repos/list-webhooks

C<GET /repos/{owner}/{repo}/hooks>. List repository webhooks. It
returns L<Ghojo::Type::Hook> objects, which GitHub sends in pages. Not
implemented yet.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#list-repository-webhooks>

=item * repos/merge

C<POST /repos/{owner}/{repo}/merges>. Merge a branch or commit C<head>
into the branch C<base>; both are required. With a 201, it returns the
merge commit as a L<Ghojo::Type::Repository::Commit>. GitHub answers
204 when C<base> already has C<head>, so there was nothing to merge,
and that success holds no objects. This response returns no message
body.

L<https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#merge-a-branch>

=item * repos/merge-upstream

C<POST /repos/{owner}/{repo}/merge-upstream>. Sync a fork branch with
the upstream repository, updating the required C<branch> to match it.
It returns a L<Ghojo::Type::Repository::MergedUpstream> that says how
GitHub merged.

L<https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#sync-a-fork-branch-with-the-upstream-repository>

=item * repos/ping-webhook

C<POST /repos/{owner}/{repo}/hooks/{hook_id}/pings>. Ping a repository
webhook, sending it a C<ping> event. This response returns no message
body.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#ping-a-repository-webhook>

=item * repos/redeliver-webhook-delivery

C<POST /repos/{owner}/{repo}/hooks/{hook_id}/deliveries/{delivery_id}/attempts>.
Redeliver a delivery for a repository webhook. GitHub answers 202 when
it has queued the delivery, and redelivers it later. The response is
an empty JSON object, and the success holds no objects.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#redeliver-a-delivery-for-a-repository-webhook>

=item * repos/remove-app-access-restrictions

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps>.
Remove app access restrictions, taking the required C<apps> (by slug)
off the list that can push to a protected branch. It returns the
L<Ghojo::Type::App> objects that can still push.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-app-access-restrictions>

=item * repos/remove-collaborator

C<DELETE /repos/{owner}/{repo}/collaborators/{username}>. Remove a
repository collaborator. This also cancels the invitations the
collaborator sent and unassigns them from issues; GitHub may finish
updating their permissions after it answers. This response returns no
message body.

L<https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#remove-a-repository-collaborator>

=item * repos/remove-status-check-contexts

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts>.
Remove status check contexts, taking the required C<contexts> off the
checks a protected branch requires. It returns a list of
L<Ghojo::Type::Value::String>, one for the name of each check still
required.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-status-check-contexts>

=item * repos/remove-status-check-protection

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks>.
Remove status check protection, so the branch requires no status checks.
This response returns no message body.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-status-check-protection>

=item * repos/remove-team-access-restrictions

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams>.
Remove team access restrictions, taking the required C<teams> (by
slug) off the list that can push to a protected branch. It returns the
L<Ghojo::Type::Organization::Team> objects that can still push.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-team-access-restrictions>

=item * repos/remove-user-access-restrictions

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users>.
Remove user access restrictions, taking the required C<users> off the
list that can push to a protected branch. It returns the
L<Ghojo::Type::User> objects that can still push.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-user-access-restrictions>

=item * repos/rename-branch

C<POST /repos/{owner}/{repo}/branches/{branch}/rename>. Rename a branch
to the required C<new_name>. GitHub may finish the rename after it
answers. It returns the renamed L<Ghojo::Type::Repository::Branch>.

L<https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#rename-a-branch>

=item * repos/replace-all-topics

C<PUT /repos/{owner}/{repo}/topics>. Replace all repository topics. It
returns a L<Ghojo::Type::Repository::Topic>.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#replace-all-repository-topics>

=item * repos/request-pages-build

C<POST /repos/{owner}/{repo}/pages/builds>. Request a GitHub Pages
build from the latest commit on the default branch. GitHub queues it
behind any build already running. It returns a
L<Ghojo::Type::Repository::Pages::Build::Status>.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#request-a-apiname-pages-build>

=item * repos/set-admin-branch-protection

C<POST /repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins>.
Set admin branch protection, so the branch's protection applies to
administrators too. It returns a
L<Ghojo::Type::Repository::Branch::Protection::AdminEnforced>.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-admin-branch-protection>

=item * repos/set-app-access-restrictions

C<PUT /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps>.
Set app access restrictions, replacing the apps that can push to a
protected branch with the required C<apps> (by slug). It returns the
L<Ghojo::Type::App> objects that can now push.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-app-access-restrictions>

=item * repos/set-status-check-contexts

C<PUT /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts>.
Set status check contexts, replacing the checks a protected branch
requires with the required C<contexts>, an array of check names. It
returns a list of L<Ghojo::Type::Value::String>, one for the name of
each required check.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-status-check-contexts>

=item * repos/set-team-access-restrictions

C<PUT /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams>.
Set team access restrictions, replacing the teams that can push to a
protected branch with the required C<teams> (by slug). It returns the
L<Ghojo::Type::Organization::Team> objects that can now push.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-team-access-restrictions>

=item * repos/set-user-access-restrictions

C<PUT /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users>.
Set user access restrictions, replacing the users who can push to a
protected branch with the required C<users> (by login). It returns the
L<Ghojo::Type::User> objects that can now push.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-user-access-restrictions>

=item * repos/test-push-webhook

C<POST /repos/{owner}/{repo}/hooks/{hook_id}/tests>. Test the push
repository webhook, sending it the latest push if it subscribes to
C<push> events. This response returns no message body.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#test-the-push-repository-webhook>

=item * repos/transfer

C<POST /repos/{owner}/{repo}/transfer>. Transfer a repository to
the required C<new_owner>, a user or an organization, optionally
renaming it and adding C<team_ids>. GitHub answers 202 and does the
transfer later; a transfer to another user waits until that user
accepts it. It returns the repository as a L<Ghojo::Type::Repository>,
which still shows the original owner.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#transfer-a-repository>

=item * repos/update

C<PATCH /repos/{owner}/{repo}>. Update a repository. It returns a
L<Ghojo::Type::Repository>.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#update-a-repository>

=item * repos/update-branch-protection

C<PUT /repos/{owner}/{repo}/branches/{branch}/protection>. Update branch
protection, replacing all of the branch's protection settings. It
requires C<required_status_checks>, C<enforce_admins>,
C<required_pull_request_reviews> and C<restrictions>; give C<undef>
for any of them to turn that one off. It returns the new
L<Ghojo::Type::Repository::Branch::Protection>.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#update-branch-protection>

=item * repos/update-commit-comment

C<PATCH /repos/{owner}/{repo}/comments/{comment_id}>. Update a commit
comment's C<body>, which is required. It returns the updated
L<Ghojo::Type::Repository::Commit::Comment>.

L<https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#update-a-commit-comment>

=item * repos/update-deployment-branch-policy

C<PUT /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}>.
Update a deployment branch policy's name pattern, the required
C<name>. It returns the updated
L<Ghojo::Type::Repository::Environment::BranchPolicy>.

L<https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#update-a-deployment-branch-policy>

=item * repos/update-information-about-pages-site

C<PUT /repos/{owner}/{repo}/pages>. Update information about a GitHub
Pages site. It needs at least one of C<cname>, the custom domain
(C<undef> removes it), C<https_enforced>, C<build_type> or C<source>.
This response returns no message body.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#update-information-about-a-apiname-pages-site>

=item * repos/update-invitation

C<PATCH /repos/{owner}/{repo}/invitations/{invitation_id}>. Update a
repository invitation's optional C<permissions>. It returns the updated
L<Ghojo::Type::Repository::Invitation>.

L<https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#update-a-repository-invitation>

=item * repos/update-org-ruleset

C<PUT /orgs/{org}/rulesets/{ruleset_id}>. Update an organization
repository ruleset. It takes the optional C<name>, C<target>,
C<enforcement>, C<bypass_actors>, C<conditions> and C<rules>, and
returns the ruleset as a L<Ghojo::Type::Ruleset>.

L<https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#update-an-organization-repository-ruleset>

=item * repos/update-pull-request-review-protection

C<PATCH /repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews>.
Update pull request review protection, changing any of the review
settings of a protected branch. Every body value is optional:
C<dismissal_restrictions>, C<dismiss_stale_reviews>,
C<require_code_owner_reviews>, C<required_approving_review_count>,
C<require_last_push_approval> and C<bypass_pull_request_allowances>.
New C<users> and C<teams> lists replace the old ones. It returns the
updated L<Ghojo::Type::Repository::Branch::Protection::PullRequestReview>.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#update-pull-request-review-protection>

=item * repos/update-release

C<PATCH /repos/{owner}/{repo}/releases/{release_id}>. Update a release,
changing any of its settings. Every body value is optional:
C<tag_name>, C<target_commitish>, C<name>, C<body>, C<draft>,
C<prerelease>, C<make_latest> and C<discussion_category_name>. When the
release's target commit changes a file under F<.github/workflows/>,
the token also needs the C<workflow> scope. It returns the updated
L<Ghojo::Type::Repository::Release>.

L<https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#update-a-release>

=item * repos/update-release-asset

C<PATCH /repos/{owner}/{repo}/releases/assets/{asset_id}>. Update a
release asset's file C<name>, C<label> or C<state>, each optional. It
returns the updated L<Ghojo::Type::Repository::Release::Asset>.

L<https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#update-a-release-asset>

=item * repos/update-repo-ruleset

C<PUT /repos/{owner}/{repo}/rulesets/{ruleset_id}>. Update a repository
ruleset. It takes the optional C<name>, C<target>, C<enforcement>,
C<bypass_actors>, C<conditions> and C<rules>, and returns the updated
L<Ghojo::Type::Ruleset>.

L<https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#update-a-repository-ruleset>

=item * repos/update-status-check-protection

C<PATCH /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks>.
Update status check protection: whether the branch must be up to date
(C<strict>) and which checks it requires (C<checks>, an array of hashes
each with a C<context> and an optional C<app_id>, or the closing-down
C<contexts>, an array of names). Every body value is optional. It
returns the updated
L<Ghojo::Type::Repository::Branch::Protection::StatusChecks>.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#update-status-check-protection>

=item * repos/update-webhook

C<PATCH /repos/{owner}/{repo}/hooks/{hook_id}>. Update a repository
webhook: its C<config>, its C<events> (a new list replaces the old
one), the C<add_events> and C<remove_events> to change that list by,
or whether it is C<active>. Every body value is optional. If the
webhook has a secret, give it again in C<config>, or a new one, or
GitHub removes it. It returns the updated L<Ghojo::Type::Hook>.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#update-a-repository-webhook>

=item * repos/update-webhook-config-for-repo

C<PATCH /repos/{owner}/{repo}/hooks/{hook_id}/config>. Update a webhook
configuration for a repository: its C<url>, C<content_type>, C<secret>
or C<insecure_ssl> setting, each optional. It needs the C<repo> and
C<write:repo_hook> scopes. It returns the updated
L<Ghojo::Type::Hook::Config>.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#update-a-webhook-configuration-for-a-repository>

=item * repos/upload-release-asset

C<POST /repos/{owner}/{repo}/releases/{release_id}/assets>. Upload a
release asset named C<name>, with an optional C<label>. The
C<content> is the asset's bytes, sent as they are rather than as JSON,
and the optional C<content_type> is its media type, such as
C<application/zip>; without it, the asset goes as
C<application/octet-stream>. GitHub takes it at C<uploads.github.com>,
not the API host, which is the entry's C<base_url>. A success holds the
new L<Ghojo::Type::Repository::Release::Asset>. GitHub answers 422 if
the release already has an asset with that name.

L<https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#upload-a-release-asset>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<repos/> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
