package Ghojo::Plumbing::Repos;
use v5.40;

my %Endpoints = (
	'repos/accept-invitation-for-authenticated-user' => {
		method  => 'PATCH',
		path    => '/user/repository_invitations/{invitation_id}',
		stub    => true,
		summary => 'Accept a repository invitation',
		docs    => 'https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#accept-a-repository-invitation',
		},
	'repos/add-app-access-restrictions' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps',
		stub    => true,
		summary => 'Add app access restrictions',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#add-app-access-restrictions',
		},
	'repos/add-collaborator' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/collaborators/{username}',
		stub    => true,
		summary => 'Add a repository collaborator',
		docs    => 'https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#add-a-repository-collaborator',
		},
	'repos/add-status-check-contexts' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts',
		stub    => true,
		summary => 'Add status check contexts',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#add-status-check-contexts',
		},
	'repos/add-team-access-restrictions' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams',
		stub    => true,
		summary => 'Add team access restrictions',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#add-team-access-restrictions',
		},
	'repos/add-user-access-restrictions' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users',
		stub    => true,
		summary => 'Add user access restrictions',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#add-user-access-restrictions',
		},
	'repos/cancel-pages-deployment' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}/cancel',
		stub    => true,
		summary => 'Cancel a GitHub Pages deployment',
		docs    => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#cancel-a-github-pages-deployment',
		},
	'repos/check-automated-security-fixes' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/automated-security-fixes',
		stub    => true,
		summary => 'Check if Dependabot security updates are enabled for a repository',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-dependabot-security-updates-are-enabled-for-a-repository',
		},
	'repos/check-collaborator' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/collaborators/{username}',
		stub    => true,
		summary => 'Check if a user is a repository collaborator',
		docs    => 'https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#check-if-a-user-is-a-repository-collaborator',
		},
	'repos/check-immutable-releases' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/immutable-releases',
		stub    => true,
		summary => 'Check if immutable releases are enabled for a repository',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-immutable-releases-are-enabled-for-a-repository',
		},
	'repos/check-private-vulnerability-reporting' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/private-vulnerability-reporting',
		stub    => true,
		summary => 'Check if private vulnerability reporting is enabled for a repository',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-private-vulnerability-reporting-is-enabled-for-a-repository',
		},
	'repos/check-vulnerability-alerts' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/vulnerability-alerts',
		stub    => true,
		summary => 'Check if vulnerability alerts are enabled for a repository',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-vulnerability-alerts-are-enabled-for-a-repository',
		},
	'repos/codeowners-errors' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/codeowners/errors',
		stub    => true,
		summary => 'List CODEOWNERS errors',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-codeowners-errors',
		},
	'repos/compare-commits' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/compare/{basehead}',
		stub    => true,
		summary => 'Compare two commits',
		docs    => 'https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#compare-two-commits',
		},
	'repos/create-attestation' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/attestations',
		stub    => true,
		summary => 'Create an attestation',
		docs    => 'https://docs.github.com/rest/repos/attestations?apiVersion=2026-03-10#create-an-attestation',
		},
	'repos/create-autolink' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/autolinks',
		stub    => true,
		summary => 'Create an autolink reference for a repository',
		docs    => 'https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#create-an-autolink-reference-for-a-repository',
		},
	'repos/create-commit-comment' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/commits/{commit_sha}/comments',
		stub    => true,
		summary => 'Create a commit comment',
		docs    => 'https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#create-a-commit-comment',
		},
	'repos/create-commit-signature-protection' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/required_signatures',
		stub    => true,
		summary => 'Create commit signature protection',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#create-commit-signature-protection',
		},
	'repos/create-commit-status' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/statuses/{sha}',
		stub    => true,
		summary => 'Create a commit status',
		docs    => 'https://docs.github.com/rest/commits/statuses?apiVersion=2026-03-10#create-a-commit-status',
		},
	'repos/create-deploy-key' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/keys',
		stub    => true,
		summary => 'Create a deploy key',
		docs    => 'https://docs.github.com/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10#create-a-deploy-key',
		},
	'repos/create-deployment' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/deployments',
		stub    => true,
		summary => 'Create a deployment',
		docs    => 'https://docs.github.com/rest/deployments/deployments?apiVersion=2026-03-10#create-a-deployment',
		},
	'repos/create-deployment-branch-policy' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies',
		stub    => true,
		summary => 'Create a deployment branch policy',
		docs    => 'https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#create-a-deployment-branch-policy',
		},
	'repos/create-deployment-protection-rule' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules',
		stub    => true,
		summary => 'Create a custom deployment protection rule on an environment',
		docs    => 'https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#create-a-custom-deployment-protection-rule-on-an-environment',
		},
	'repos/create-deployment-status' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/deployments/{deployment_id}/statuses',
		stub    => true,
		summary => 'Create a deployment status',
		docs    => 'https://docs.github.com/rest/deployments/statuses?apiVersion=2026-03-10#create-a-deployment-status',
		},
	'repos/create-dispatch-event' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/dispatches',
		stub    => true,
		summary => 'Create a repository dispatch event',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#create-a-repository-dispatch-event',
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
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository',
		scopes      => [ 'repo' ],
		summary     => 'Create a repository for the authenticated user',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#create-a-repository-for-the-authenticated-user',
		},
	'repos/create-fork' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/forks',
		stub    => true,
		summary => 'Create a fork',
		docs    => 'https://docs.github.com/rest/repos/forks?apiVersion=2026-03-10#create-a-fork',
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
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository',
		scopes      => [ 'repo' ],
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
		media_types => [ 'application/json' ],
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
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository::Content::FileCommit',
		scopes      => [ 'repo' ],
		summary     => 'Create or update file contents',
		docs        => 'https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#create-or-update-file-contents',
		},
	'repos/create-org-ruleset' => {
		method  => 'POST',
		path    => '/orgs/{org}/rulesets',
		stub    => true,
		summary => 'Create an organization repository ruleset',
		docs    => 'https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#create-an-organization-repository-ruleset',
		},
	'repos/create-pages-deployment' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/pages/deployments',
		stub    => true,
		summary => 'Create a GitHub Pages deployment',
		docs    => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#create-a-github-pages-deployment',
		},
	'repos/create-pages-site' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/pages',
		stub    => true,
		summary => 'Create a GitHub Pages site',
		docs    => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#create-a-apiname-pages-site',
		},
	'repos/create-release' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/releases',
		stub    => true,
		summary => 'Create a release',
		docs    => 'https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#create-a-release',
		},
	'repos/create-repo-ruleset' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/rulesets',
		stub    => true,
		summary => 'Create a repository ruleset',
		docs    => 'https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#create-a-repository-ruleset',
		},
	'repos/create-using-template' => {
		method  => 'POST',
		path    => '/repos/{template_owner}/{template_repo}/generate',
		stub    => true,
		summary => 'Create a repository using a template',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#create-a-repository-using-a-template',
		},
	'repos/create-webhook' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/hooks',
		stub    => true,
		summary => 'Create a repository webhook',
		docs    => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#create-a-repository-webhook',
		},
	'repos/custom-properties-for-repos-create-or-update-repository-values' => {
		method  => 'PATCH',
		path    => '/repos/{owner}/{repo}/properties/values',
		stub    => true,
		summary => 'Create or update custom property values for a repository',
		docs    => 'https://docs.github.com/rest/repos/custom-properties?apiVersion=2026-03-10#create-or-update-custom-property-values-for-a-repository',
		},
	'repos/custom-properties-for-repos-get-repository-values' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/properties/values',
		stub    => true,
		summary => 'Get all custom property values for a repository',
		docs    => 'https://docs.github.com/rest/repos/custom-properties?apiVersion=2026-03-10#get-all-custom-property-values-for-a-repository',
		},
	'repos/decline-invitation-for-authenticated-user' => {
		method  => 'DELETE',
		path    => '/user/repository_invitations/{invitation_id}',
		stub    => true,
		summary => 'Decline a repository invitation',
		docs    => 'https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#decline-a-repository-invitation',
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
		media_types => [],
		returns     => undef,
		scopes      => [ 'delete_repo' ],
		summary     => 'Delete a repository',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#delete-a-repository',
		},
	'repos/delete-access-restrictions' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions',
		stub    => true,
		summary => 'Delete access restrictions',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-access-restrictions',
		},
	'repos/delete-admin-branch-protection' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins',
		stub    => true,
		summary => 'Delete admin branch protection',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-admin-branch-protection',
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
		media_types => [],
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Delete an environment',
		docs        => 'https://docs.github.com/rest/deployments/environments?apiVersion=2026-03-10#delete-an-environment',
		},
	'repos/delete-autolink' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/autolinks/{autolink_id}',
		stub    => true,
		summary => 'Delete an autolink reference from a repository',
		docs    => 'https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#delete-an-autolink-reference-from-a-repository',
		},
	'repos/delete-branch-protection' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection',
		stub    => true,
		summary => 'Delete branch protection',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-branch-protection',
		},
	'repos/delete-commit-comment' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/comments/{comment_id}',
		stub    => true,
		summary => 'Delete a commit comment',
		docs    => 'https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#delete-a-commit-comment',
		},
	'repos/delete-commit-signature-protection' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/required_signatures',
		stub    => true,
		summary => 'Delete commit signature protection',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-commit-signature-protection',
		},
	'repos/delete-deploy-key' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/keys/{key_id}',
		stub    => true,
		summary => 'Delete a deploy key',
		docs    => 'https://docs.github.com/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10#delete-a-deploy-key',
		},
	'repos/delete-deployment' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/deployments/{deployment_id}',
		stub    => true,
		summary => 'Delete a deployment',
		docs    => 'https://docs.github.com/rest/deployments/deployments?apiVersion=2026-03-10#delete-a-deployment',
		},
	'repos/delete-deployment-branch-policy' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}',
		stub    => true,
		summary => 'Delete a deployment branch policy',
		docs    => 'https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#delete-a-deployment-branch-policy',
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
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository::Content::FileCommit',
		scopes      => [ 'repo' ],
		summary     => 'Delete a file',
		docs        => 'https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#delete-a-file',
		},
	'repos/delete-invitation' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/invitations/{invitation_id}',
		stub    => true,
		summary => 'Delete a repository invitation',
		docs    => 'https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#delete-a-repository-invitation',
		},
	'repos/delete-org-ruleset' => {
		method  => 'DELETE',
		path    => '/orgs/{org}/rulesets/{ruleset_id}',
		stub    => true,
		summary => 'Delete an organization repository ruleset',
		docs    => 'https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#delete-an-organization-repository-ruleset',
		},
	'repos/delete-pages-site' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/pages',
		stub    => true,
		summary => 'Delete a GitHub Pages site',
		docs    => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#delete-a-apiname-pages-site',
		},
	'repos/delete-pull-request-review-protection' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews',
		stub    => true,
		summary => 'Delete pull request review protection',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-pull-request-review-protection',
		},
	'repos/delete-release' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/releases/{release_id}',
		stub    => true,
		summary => 'Delete a release',
		docs    => 'https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#delete-a-release',
		},
	'repos/delete-release-asset' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/releases/assets/{asset_id}',
		stub    => true,
		summary => 'Delete a release asset',
		docs    => 'https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#delete-a-release-asset',
		},
	'repos/delete-repo-ruleset' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/rulesets/{ruleset_id}',
		stub    => true,
		summary => 'Delete a repository ruleset',
		docs    => 'https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#delete-a-repository-ruleset',
		},
	'repos/delete-webhook' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/hooks/{hook_id}',
		stub    => true,
		summary => 'Delete a repository webhook',
		docs    => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#delete-a-repository-webhook',
		},
	'repos/disable-automated-security-fixes' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/automated-security-fixes',
		stub    => true,
		summary => 'Disable Dependabot security updates',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#disable-dependabot-security-updates',
		},
	'repos/disable-deployment-protection-rule' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/{protection_rule_id}',
		stub    => true,
		summary => 'Disable a custom protection rule for an environment',
		docs    => 'https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#disable-a-custom-protection-rule-for-an-environment',
		},
	'repos/disable-immutable-releases' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/immutable-releases',
		stub    => true,
		summary => 'Disable immutable releases',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#disable-immutable-releases',
		},
	'repos/disable-private-vulnerability-reporting' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/private-vulnerability-reporting',
		stub    => true,
		summary => 'Disable private vulnerability reporting for a repository',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#disable-private-vulnerability-reporting-for-a-repository',
		},
	'repos/disable-vulnerability-alerts' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/vulnerability-alerts',
		stub    => true,
		summary => 'Disable vulnerability alerts',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#disable-vulnerability-alerts',
		},
	'repos/download-tarball-archive' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/tarball/{ref}',
		stub    => true,
		summary => 'Download a repository archive (tar)',
		docs    => 'https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#download-a-repository-archive-tar',
		},
	'repos/download-zipball-archive' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/zipball/{ref}',
		stub    => true,
		summary => 'Download a repository archive (zip)',
		docs    => 'https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#download-a-repository-archive-zip',
		},
	'repos/enable-automated-security-fixes' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/automated-security-fixes',
		stub    => true,
		summary => 'Enable Dependabot security updates',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#enable-dependabot-security-updates',
		},
	'repos/enable-immutable-releases' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/immutable-releases',
		stub    => true,
		summary => 'Enable immutable releases',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#enable-immutable-releases',
		},
	'repos/enable-private-vulnerability-reporting' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/private-vulnerability-reporting',
		stub    => true,
		summary => 'Enable private vulnerability reporting for a repository',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#enable-private-vulnerability-reporting-for-a-repository',
		},
	'repos/enable-vulnerability-alerts' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/vulnerability-alerts',
		stub    => true,
		summary => 'Enable vulnerability alerts',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#enable-vulnerability-alerts',
		},
	'repos/generate-release-notes' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/releases/generate-notes',
		stub    => true,
		summary => 'Generate release notes content for a release',
		docs    => 'https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#generate-release-notes-content-for-a-release',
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
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'Get a repository',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#get-a-repository',
		},
	'repos/get-access-restrictions' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions',
		stub    => true,
		summary => 'Get access restrictions',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-access-restrictions',
		},
	'repos/get-admin-branch-protection' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins',
		stub    => true,
		summary => 'Get admin branch protection',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-admin-branch-protection',
		},
	'repos/get-all-deployment-protection-rules' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules',
		stub    => true,
		summary => 'Get all deployment protection rules for an environment',
		docs    => 'https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#get-all-deployment-protection-rules-for-an-environment',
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
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository::Environment',
		scopes      => [],
		summary     => 'List environments',
		docs        => 'https://docs.github.com/rest/deployments/environments?apiVersion=2026-03-10#list-environments',
		},
	'repos/get-all-status-check-contexts' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts',
		stub    => true,
		summary => 'Get all status check contexts',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-all-status-check-contexts',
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
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository::Topic',
		scopes      => [],
		summary     => 'Get all repository topics',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#get-all-repository-topics',
		},
	'repos/get-apps-with-access-to-protected-branch' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps',
		stub    => true,
		summary => 'Get apps with access to the protected branch',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-apps-with-access-to-the-protected-branch',
		},
	'repos/get-autolink' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/autolinks/{autolink_id}',
		stub    => true,
		summary => 'Get an autolink reference of a repository',
		docs    => 'https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#get-an-autolink-reference-of-a-repository',
		},
	'repos/get-branch' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/branches/{branch}',
		stub    => true,
		summary => 'Get a branch',
		docs    => 'https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#get-a-branch',
		},
	'repos/get-branch-protection' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection',
		stub    => true,
		summary => 'Get branch protection',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-branch-protection',
		},
	'repos/get-branch-rules' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/rules/branches/{branch}',
		stub    => true,
		summary => 'Get rules for a branch',
		docs    => 'https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-rules-for-a-branch',
		},
	'repos/get-clones' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/traffic/clones',
		stub    => true,
		summary => 'Get repository clones',
		docs    => 'https://docs.github.com/rest/metrics/traffic?apiVersion=2026-03-10#get-repository-clones',
		},
	'repos/get-code-frequency-stats' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/stats/code_frequency',
		stub    => true,
		summary => 'Get the weekly commit activity',
		docs    => 'https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-weekly-commit-activity',
		},
	'repos/get-collaborator-permission-level' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/collaborators/{username}/permission',
		stub    => true,
		summary => 'Get repository permissions for a user',
		docs    => 'https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#get-repository-permissions-for-a-user',
		},
	'repos/get-combined-status-for-ref' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/commits/{ref}/status',
		stub    => true,
		summary => 'Get the combined status for a specific reference',
		docs    => 'https://docs.github.com/rest/commits/statuses?apiVersion=2026-03-10#get-the-combined-status-for-a-specific-reference',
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
		media_types => [ 'application/json', 'application/vnd.github.diff', 'application/vnd.github.patch', 'application/vnd.github.sha' ],
		returns     => 'Ghojo::Type::Repository::Commit',
		scopes      => [],
		summary     => 'Get a commit',
		docs        => 'https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#get-a-commit',
		},
	'repos/get-commit-activity-stats' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/stats/commit_activity',
		stub    => true,
		summary => 'Get the last year of commit activity',
		docs    => 'https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-last-year-of-commit-activity',
		},
	'repos/get-commit-comment' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/comments/{comment_id}',
		stub    => true,
		summary => 'Get a commit comment',
		docs    => 'https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#get-a-commit-comment',
		},
	'repos/get-commit-signature-protection' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/required_signatures',
		stub    => true,
		summary => 'Get commit signature protection',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-commit-signature-protection',
		},
	'repos/get-community-profile-metrics' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/community/profile',
		stub    => true,
		summary => 'Get community profile metrics',
		docs    => 'https://docs.github.com/rest/metrics/community?apiVersion=2026-03-10#get-community-profile-metrics',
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
		media_types => [ 'application/json', 'application/vnd.github.object' ],
		returns     => 'Ghojo::Type::Repository::Content',
		scopes      => [],
		summary     => 'Get repository content',
		docs        => 'https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#get-repository-content',
		},
	'repos/get-contributors-stats' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/stats/contributors',
		stub    => true,
		summary => 'Get all contributor commit activity',
		docs    => 'https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-all-contributor-commit-activity',
		},
	'repos/get-custom-deployment-protection-rule' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/{protection_rule_id}',
		stub    => true,
		summary => 'Get a custom deployment protection rule',
		docs    => 'https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#get-a-custom-deployment-protection-rule',
		},
	'repos/get-deploy-key' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/keys/{key_id}',
		stub    => true,
		summary => 'Get a deploy key',
		docs    => 'https://docs.github.com/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10#get-a-deploy-key',
		},
	'repos/get-deployment' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/deployments/{deployment_id}',
		stub    => true,
		summary => 'Get a deployment',
		docs    => 'https://docs.github.com/rest/deployments/deployments?apiVersion=2026-03-10#get-a-deployment',
		},
	'repos/get-deployment-branch-policy' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}',
		stub    => true,
		summary => 'Get a deployment branch policy',
		docs    => 'https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#get-a-deployment-branch-policy',
		},
	'repos/get-deployment-status' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/deployments/{deployment_id}/statuses/{status_id}',
		stub    => true,
		summary => 'Get a deployment status',
		docs    => 'https://docs.github.com/rest/deployments/statuses?apiVersion=2026-03-10#get-a-deployment-status',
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
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository::Environment',
		scopes      => [],
		summary     => 'Get an environment',
		docs        => 'https://docs.github.com/rest/deployments/environments?apiVersion=2026-03-10#get-an-environment',
		},
	'repos/get-hash-algorithm' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/hash-algorithm',
		stub    => true,
		summary => 'Get the hash algorithm for a repository',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#get-the-hash-algorithm-for-a-repository',
		},
	'repos/get-latest-pages-build' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/pages/builds/latest',
		stub    => true,
		summary => 'Get latest Pages build',
		docs    => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-latest-pages-build',
		},
	'repos/get-latest-release' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/releases/latest',
		stub    => true,
		summary => 'Get the latest release',
		docs    => 'https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#get-the-latest-release',
		},
	'repos/get-org-rule-suite' => {
		method  => 'GET',
		path    => '/orgs/{org}/rulesets/rule-suites/{rule_suite_id}',
		stub    => true,
		summary => 'Get an organization rule suite',
		docs    => 'https://docs.github.com/rest/orgs/rule-suites?apiVersion=2026-03-10#get-an-organization-rule-suite',
		},
	'repos/get-org-rule-suites' => {
		method  => 'GET',
		path    => '/orgs/{org}/rulesets/rule-suites',
		stub    => true,
		summary => 'List organization rule suites',
		docs    => 'https://docs.github.com/rest/orgs/rule-suites?apiVersion=2026-03-10#list-organization-rule-suites',
		},
	'repos/get-org-ruleset' => {
		method  => 'GET',
		path    => '/orgs/{org}/rulesets/{ruleset_id}',
		stub    => true,
		summary => 'Get an organization repository ruleset',
		docs    => 'https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-an-organization-repository-ruleset',
		},
	'repos/get-org-rulesets' => {
		method  => 'GET',
		path    => '/orgs/{org}/rulesets',
		stub    => true,
		summary => 'Get all organization repository rulesets',
		docs    => 'https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-all-organization-repository-rulesets',
		},
	'repos/get-pages' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/pages',
		stub    => true,
		summary => 'Get a GitHub Pages site',
		docs    => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-a-apiname-pages-site',
		},
	'repos/get-pages-build' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/pages/builds/{build_id}',
		stub    => true,
		summary => 'Get GitHub Pages build',
		docs    => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-apiname-pages-build',
		},
	'repos/get-pages-deployment' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}',
		stub    => true,
		summary => 'Get the status of a GitHub Pages deployment',
		docs    => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-the-status-of-a-github-pages-deployment',
		},
	'repos/get-pages-health-check' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/pages/health',
		stub    => true,
		summary => 'Get a DNS health check for GitHub Pages',
		docs    => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-a-dns-health-check-for-github-pages',
		},
	'repos/get-participation-stats' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/stats/participation',
		stub    => true,
		summary => 'Get the weekly commit count',
		docs    => 'https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-weekly-commit-count',
		},
	'repos/get-pull-request-review-protection' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews',
		stub    => true,
		summary => 'Get pull request review protection',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-pull-request-review-protection',
		},
	'repos/get-punch-card-stats' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/stats/punch_card',
		stub    => true,
		summary => 'Get the hourly commit count for each day',
		docs    => 'https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-hourly-commit-count-for-each-day',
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
		media_types => [ 'application/json' ],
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
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository::Content::File',
		scopes      => [],
		summary     => 'Get a repository README for a directory',
		docs        => 'https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#get-a-repository-readme-for-a-directory',
		},
	'repos/get-release' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/releases/{release_id}',
		stub    => true,
		summary => 'Get a release',
		docs    => 'https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#get-a-release',
		},
	'repos/get-release-asset' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/releases/assets/{asset_id}',
		stub    => true,
		summary => 'Get a release asset',
		docs    => 'https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#get-a-release-asset',
		},
	'repos/get-release-by-tag' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/releases/tags/{tag}',
		stub    => true,
		summary => 'Get a release by tag name',
		docs    => 'https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#get-a-release-by-tag-name',
		},
	'repos/get-repo-rule-suite' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/rulesets/rule-suites/{rule_suite_id}',
		stub    => true,
		summary => 'Get a repository rule suite',
		docs    => 'https://docs.github.com/rest/repos/rule-suites?apiVersion=2026-03-10#get-a-repository-rule-suite',
		},
	'repos/get-repo-rule-suites' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/rulesets/rule-suites',
		stub    => true,
		summary => 'List repository rule suites',
		docs    => 'https://docs.github.com/rest/repos/rule-suites?apiVersion=2026-03-10#list-repository-rule-suites',
		},
	'repos/get-repo-ruleset' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/rulesets/{ruleset_id}',
		stub    => true,
		summary => 'Get a repository ruleset',
		docs    => 'https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-a-repository-ruleset',
		},
	'repos/get-repo-ruleset-history' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/rulesets/{ruleset_id}/history',
		stub    => true,
		summary => 'Get repository ruleset history',
		docs    => 'https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-repository-ruleset-history',
		},
	'repos/get-repo-ruleset-version' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/rulesets/{ruleset_id}/history/{version_id}',
		stub    => true,
		summary => 'Get repository ruleset version',
		docs    => 'https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-repository-ruleset-version',
		},
	'repos/get-repo-rulesets' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/rulesets',
		stub    => true,
		summary => 'Get all repository rulesets',
		docs    => 'https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-all-repository-rulesets',
		},
	'repos/get-status-checks-protection' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks',
		stub    => true,
		summary => 'Get status checks protection',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-status-checks-protection',
		},
	'repos/get-teams-with-access-to-protected-branch' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams',
		stub    => true,
		summary => 'Get teams with access to the protected branch',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-teams-with-access-to-the-protected-branch',
		},
	'repos/get-top-paths' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/traffic/popular/paths',
		stub    => true,
		summary => 'Get top referral paths',
		docs    => 'https://docs.github.com/rest/metrics/traffic?apiVersion=2026-03-10#get-top-referral-paths',
		},
	'repos/get-top-referrers' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/traffic/popular/referrers',
		stub    => true,
		summary => 'Get top referral sources',
		docs    => 'https://docs.github.com/rest/metrics/traffic?apiVersion=2026-03-10#get-top-referral-sources',
		},
	'repos/get-users-with-access-to-protected-branch' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users',
		stub    => true,
		summary => 'Get users with access to the protected branch',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-users-with-access-to-the-protected-branch',
		},
	'repos/get-views' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/traffic/views',
		stub    => true,
		summary => 'Get page views',
		docs    => 'https://docs.github.com/rest/metrics/traffic?apiVersion=2026-03-10#get-page-views',
		},
	'repos/get-webhook' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/hooks/{hook_id}',
		stub    => true,
		summary => 'Get a repository webhook',
		docs    => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#get-a-repository-webhook',
		},
	'repos/get-webhook-config-for-repo' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/hooks/{hook_id}/config',
		stub    => true,
		summary => 'Get a webhook configuration for a repository',
		docs    => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#get-a-webhook-configuration-for-a-repository',
		},
	'repos/get-webhook-delivery' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/hooks/{hook_id}/deliveries/{delivery_id}',
		stub    => true,
		summary => 'Get a delivery for a repository webhook',
		docs    => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#get-a-delivery-for-a-repository-webhook',
		},
	'repos/list-activities' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/activity',
		stub    => true,
		summary => 'List repository activities',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-activities',
		},
	'repos/list-attestations' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/attestations/{subject_digest}',
		stub    => true,
		summary => 'List attestations',
		docs    => 'https://docs.github.com/rest/repos/attestations?apiVersion=2026-03-10#list-attestations',
		},
	'repos/list-autolinks' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/autolinks',
		stub    => true,
		summary => 'Get all autolinks of a repository',
		docs    => 'https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#get-all-autolinks-of-a-repository',
		},
	'repos/list-branches' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/branches',
		stub    => true,
		summary => 'List branches',
		docs    => 'https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#list-branches',
		},
	'repos/list-branches-for-head-commit' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/commits/{commit_sha}/branches-where-head',
		stub    => true,
		summary => 'List branches for HEAD commit',
		docs    => 'https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#list-branches-for-head-commit',
		},
	'repos/list-collaborators' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/collaborators',
		stub    => true,
		summary => 'List repository collaborators',
		docs    => 'https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#list-repository-collaborators',
		},
	'repos/list-comments-for-commit' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/commits/{commit_sha}/comments',
		stub    => true,
		summary => 'List commit comments',
		docs    => 'https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#list-commit-comments',
		},
	'repos/list-commit-comments-for-repo' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/comments',
		stub    => true,
		summary => 'List commit comments for a repository',
		docs    => 'https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#list-commit-comments-for-a-repository',
		},
	'repos/list-commit-statuses-for-ref' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/commits/{ref}/statuses',
		stub    => true,
		summary => 'List commit statuses for a reference',
		docs    => 'https://docs.github.com/rest/commits/statuses?apiVersion=2026-03-10#list-commit-statuses-for-a-reference',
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
		media_types => [ 'application/json' ],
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
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository::Contributor',
		scopes      => [],
		summary     => 'List repository contributors',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-contributors',
		},
	'repos/list-custom-deployment-rule-integrations' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/apps',
		stub    => true,
		summary => 'List custom deployment rule integrations available for an environment',
		docs    => 'https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#list-custom-deployment-rule-integrations-available-for-an-environment',
		},
	'repos/list-deploy-keys' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/keys',
		stub    => true,
		summary => 'List deploy keys',
		docs    => 'https://docs.github.com/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10#list-deploy-keys',
		},
	'repos/list-deployment-branch-policies' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies',
		stub    => true,
		summary => 'List deployment branch policies',
		docs    => 'https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#list-deployment-branch-policies',
		},
	'repos/list-deployment-statuses' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/deployments/{deployment_id}/statuses',
		stub    => true,
		summary => 'List deployment statuses',
		docs    => 'https://docs.github.com/rest/deployments/statuses?apiVersion=2026-03-10#list-deployment-statuses',
		},
	'repos/list-deployments' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/deployments',
		stub    => true,
		summary => 'List deployments',
		docs    => 'https://docs.github.com/rest/deployments/deployments?apiVersion=2026-03-10#list-deployments',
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
		media_types => [ 'application/json' ],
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
		media_types => [ 'application/json' ],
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
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'List repositories for a user',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repositories-for-a-user',
		},
	'repos/list-forks' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/forks',
		stub    => true,
		summary => 'List forks',
		docs    => 'https://docs.github.com/rest/repos/forks?apiVersion=2026-03-10#list-forks',
		},
	'repos/list-invitations' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/invitations',
		stub    => true,
		summary => 'List repository invitations',
		docs    => 'https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#list-repository-invitations',
		},
	'repos/list-invitations-for-authenticated-user' => {
		method  => 'GET',
		path    => '/user/repository_invitations',
		stub    => true,
		summary => 'List repository invitations for the authenticated user',
		docs    => 'https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#list-repository-invitations-for-the-authenticated-user',
		},
	'repos/list-issue-types' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/issue-types',
		stub    => true,
		summary => 'List issue types for a repository',
		docs    => 'https://docs.github.com/rest/repos/issue-types?apiVersion=2026-03-10#list-issue-types-for-a-repository',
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
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository::Language',
		scopes      => [],
		summary     => 'List repository languages',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-languages',
		},
	'repos/list-pages-builds' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/pages/builds',
		stub    => true,
		summary => 'List GitHub Pages builds',
		docs    => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#list-apiname-pages-builds',
		},
	'repos/list-planning-statuses' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/planning-statuses',
		stub    => true,
		summary => 'List planning statuses for a repository',
		docs    => 'https://docs.github.com/rest/repos/planning-statuses?apiVersion=2026-03-10#list-planning-statuses-for-a-repository',
		},
	'repos/list-public' => {
		method  => 'GET',
		path    => '/repositories',
		stub    => true,
		summary => 'List public repositories',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-public-repositories',
		},
	'repos/list-pull-requests-associated-with-commit' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/commits/{commit_sha}/pulls',
		stub    => true,
		summary => 'List pull requests associated with a commit',
		docs    => 'https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#list-pull-requests-associated-with-a-commit',
		},
	'repos/list-release-assets' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/releases/{release_id}/assets',
		stub    => true,
		summary => 'List release assets',
		docs    => 'https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#list-release-assets',
		},
	'repos/list-releases' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/releases',
		stub    => true,
		summary => 'List releases',
		docs    => 'https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#list-releases',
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
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository::Tag',
		scopes      => [],
		summary     => 'List repository tags',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-tags',
		},
	'repos/list-teams' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/teams',
		stub    => true,
		summary => 'List repository teams',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-teams',
		},
	'repos/list-webhook-deliveries' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/hooks/{hook_id}/deliveries',
		stub    => true,
		summary => 'List deliveries for a repository webhook',
		docs    => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#list-deliveries-for-a-repository-webhook',
		},
	'repos/list-webhooks' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/hooks',
		stub    => true,
		summary => 'List repository webhooks',
		docs    => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#list-repository-webhooks',
		},
	'repos/merge' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/merges',
		stub    => true,
		summary => 'Merge a branch',
		docs    => 'https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#merge-a-branch',
		},
	'repos/merge-upstream' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/merge-upstream',
		stub    => true,
		summary => 'Sync a fork branch with the upstream repository',
		docs    => 'https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#sync-a-fork-branch-with-the-upstream-repository',
		},
	'repos/ping-webhook' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/hooks/{hook_id}/pings',
		stub    => true,
		summary => 'Ping a repository webhook',
		docs    => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#ping-a-repository-webhook',
		},
	'repos/redeliver-webhook-delivery' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/hooks/{hook_id}/deliveries/{delivery_id}/attempts',
		stub    => true,
		summary => 'Redeliver a delivery for a repository webhook',
		docs    => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#redeliver-a-delivery-for-a-repository-webhook',
		},
	'repos/remove-app-access-restrictions' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps',
		stub    => true,
		summary => 'Remove app access restrictions',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-app-access-restrictions',
		},
	'repos/remove-collaborator' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/collaborators/{username}',
		stub    => true,
		summary => 'Remove a repository collaborator',
		docs    => 'https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#remove-a-repository-collaborator',
		},
	'repos/remove-status-check-contexts' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts',
		stub    => true,
		summary => 'Remove status check contexts',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-status-check-contexts',
		},
	'repos/remove-status-check-protection' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks',
		stub    => true,
		summary => 'Remove status check protection',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-status-check-protection',
		},
	'repos/remove-team-access-restrictions' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams',
		stub    => true,
		summary => 'Remove team access restrictions',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-team-access-restrictions',
		},
	'repos/remove-user-access-restrictions' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users',
		stub    => true,
		summary => 'Remove user access restrictions',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-user-access-restrictions',
		},
	'repos/rename-branch' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/branches/{branch}/rename',
		stub    => true,
		summary => 'Rename a branch',
		docs    => 'https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#rename-a-branch',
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
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository::Topic',
		scopes      => [ 'repo' ],
		summary     => 'Replace all repository topics',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#replace-all-repository-topics',
		},
	'repos/request-pages-build' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/pages/builds',
		stub    => true,
		summary => 'Request a GitHub Pages build',
		docs    => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#request-a-apiname-pages-build',
		},
	'repos/set-admin-branch-protection' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins',
		stub    => true,
		summary => 'Set admin branch protection',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-admin-branch-protection',
		},
	'repos/set-app-access-restrictions' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps',
		stub    => true,
		summary => 'Set app access restrictions',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-app-access-restrictions',
		},
	'repos/set-status-check-contexts' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts',
		stub    => true,
		summary => 'Set status check contexts',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-status-check-contexts',
		},
	'repos/set-team-access-restrictions' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams',
		stub    => true,
		summary => 'Set team access restrictions',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-team-access-restrictions',
		},
	'repos/set-user-access-restrictions' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users',
		stub    => true,
		summary => 'Set user access restrictions',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-user-access-restrictions',
		},
	'repos/test-push-webhook' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/hooks/{hook_id}/tests',
		stub    => true,
		summary => 'Test the push repository webhook',
		docs    => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#test-the-push-repository-webhook',
		},
	'repos/transfer' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/transfer',
		stub    => true,
		summary => 'Transfer a repository',
		docs    => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#transfer-a-repository',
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
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Repository',
		scopes      => [ 'repo' ],
		summary     => 'Update a repository',
		docs        => 'https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#update-a-repository',
		},
	'repos/update-branch-protection' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection',
		stub    => true,
		summary => 'Update branch protection',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#update-branch-protection',
		},
	'repos/update-commit-comment' => {
		method  => 'PATCH',
		path    => '/repos/{owner}/{repo}/comments/{comment_id}',
		stub    => true,
		summary => 'Update a commit comment',
		docs    => 'https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#update-a-commit-comment',
		},
	'repos/update-deployment-branch-policy' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}',
		stub    => true,
		summary => 'Update a deployment branch policy',
		docs    => 'https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#update-a-deployment-branch-policy',
		},
	'repos/update-information-about-pages-site' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/pages',
		stub    => true,
		summary => 'Update information about a GitHub Pages site',
		docs    => 'https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#update-information-about-a-apiname-pages-site',
		},
	'repos/update-invitation' => {
		method  => 'PATCH',
		path    => '/repos/{owner}/{repo}/invitations/{invitation_id}',
		stub    => true,
		summary => 'Update a repository invitation',
		docs    => 'https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#update-a-repository-invitation',
		},
	'repos/update-org-ruleset' => {
		method  => 'PUT',
		path    => '/orgs/{org}/rulesets/{ruleset_id}',
		stub    => true,
		summary => 'Update an organization repository ruleset',
		docs    => 'https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#update-an-organization-repository-ruleset',
		},
	'repos/update-pull-request-review-protection' => {
		method  => 'PATCH',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews',
		stub    => true,
		summary => 'Update pull request review protection',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#update-pull-request-review-protection',
		},
	'repos/update-release' => {
		method  => 'PATCH',
		path    => '/repos/{owner}/{repo}/releases/{release_id}',
		stub    => true,
		summary => 'Update a release',
		docs    => 'https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#update-a-release',
		},
	'repos/update-release-asset' => {
		method  => 'PATCH',
		path    => '/repos/{owner}/{repo}/releases/assets/{asset_id}',
		stub    => true,
		summary => 'Update a release asset',
		docs    => 'https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#update-a-release-asset',
		},
	'repos/update-repo-ruleset' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/rulesets/{ruleset_id}',
		stub    => true,
		summary => 'Update a repository ruleset',
		docs    => 'https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#update-a-repository-ruleset',
		},
	'repos/update-status-check-protection' => {
		method  => 'PATCH',
		path    => '/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks',
		stub    => true,
		summary => 'Update status check protection',
		docs    => 'https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#update-status-check-protection',
		},
	'repos/update-webhook' => {
		method  => 'PATCH',
		path    => '/repos/{owner}/{repo}/hooks/{hook_id}',
		stub    => true,
		summary => 'Update a repository webhook',
		docs    => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#update-a-repository-webhook',
		},
	'repos/update-webhook-config-for-repo' => {
		method  => 'PATCH',
		path    => '/repos/{owner}/{repo}/hooks/{hook_id}/config',
		stub    => true,
		summary => 'Update a webhook configuration for a repository',
		docs    => 'https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#update-a-webhook-configuration-for-a-repository',
		},
	'repos/upload-release-asset' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/releases/{release_id}/assets',
		stub    => true,
		summary => 'Upload a release asset',
		docs    => 'https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#upload-a-release-asset',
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

This is the table of GitHub's operations whose C<operationId> starts with C<repos/>.
The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</users/{username}>.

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

The L<Ghojo::Type> class of a successful response.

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

C<PATCH /user/repository_invitations/{invitation_id}>. Accept a repository invitation. Not implemented yet.

L<https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#accept-a-repository-invitation>

=item * repos/add-app-access-restrictions

C<POST /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps>. Add app access restrictions. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#add-app-access-restrictions>

=item * repos/add-collaborator

C<PUT /repos/{owner}/{repo}/collaborators/{username}>. Add a repository collaborator. Not implemented yet.

L<https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#add-a-repository-collaborator>

=item * repos/add-status-check-contexts

C<POST /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts>. Add status check contexts. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#add-status-check-contexts>

=item * repos/add-team-access-restrictions

C<POST /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams>. Add team access restrictions. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#add-team-access-restrictions>

=item * repos/add-user-access-restrictions

C<POST /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users>. Add user access restrictions. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#add-user-access-restrictions>

=item * repos/cancel-pages-deployment

C<POST /repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}/cancel>. Cancel a GitHub Pages deployment. Not implemented yet.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#cancel-a-github-pages-deployment>

=item * repos/check-automated-security-fixes

C<GET /repos/{owner}/{repo}/automated-security-fixes>. Check if Dependabot security updates are enabled for a repository. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-dependabot-security-updates-are-enabled-for-a-repository>

=item * repos/check-collaborator

C<GET /repos/{owner}/{repo}/collaborators/{username}>. Check if a user is a repository collaborator. Not implemented yet.

L<https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#check-if-a-user-is-a-repository-collaborator>

=item * repos/check-immutable-releases

C<GET /repos/{owner}/{repo}/immutable-releases>. Check if immutable releases are enabled for a repository. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-immutable-releases-are-enabled-for-a-repository>

=item * repos/check-private-vulnerability-reporting

C<GET /repos/{owner}/{repo}/private-vulnerability-reporting>. Check if private vulnerability reporting is enabled for a repository. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-private-vulnerability-reporting-is-enabled-for-a-repository>

=item * repos/check-vulnerability-alerts

C<GET /repos/{owner}/{repo}/vulnerability-alerts>. Check if vulnerability alerts are enabled for a repository. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-vulnerability-alerts-are-enabled-for-a-repository>

=item * repos/codeowners-errors

C<GET /repos/{owner}/{repo}/codeowners/errors>. List CODEOWNERS errors. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-codeowners-errors>

=item * repos/compare-commits

C<GET /repos/{owner}/{repo}/compare/{basehead}>. Compare two commits. Not implemented yet.

L<https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#compare-two-commits>

=item * repos/create-attestation

C<POST /repos/{owner}/{repo}/attestations>. Create an attestation. Not implemented yet.

L<https://docs.github.com/rest/repos/attestations?apiVersion=2026-03-10#create-an-attestation>

=item * repos/create-autolink

C<POST /repos/{owner}/{repo}/autolinks>. Create an autolink reference for a repository. Not implemented yet.

L<https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#create-an-autolink-reference-for-a-repository>

=item * repos/create-commit-comment

C<POST /repos/{owner}/{repo}/commits/{commit_sha}/comments>. Create a commit comment. Not implemented yet.

L<https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#create-a-commit-comment>

=item * repos/create-commit-signature-protection

C<POST /repos/{owner}/{repo}/branches/{branch}/protection/required_signatures>. Create commit signature protection. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#create-commit-signature-protection>

=item * repos/create-commit-status

C<POST /repos/{owner}/{repo}/statuses/{sha}>. Create a commit status. Not implemented yet.

L<https://docs.github.com/rest/commits/statuses?apiVersion=2026-03-10#create-a-commit-status>

=item * repos/create-deploy-key

C<POST /repos/{owner}/{repo}/keys>. Create a deploy key. Not implemented yet.

L<https://docs.github.com/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10#create-a-deploy-key>

=item * repos/create-deployment

C<POST /repos/{owner}/{repo}/deployments>. Create a deployment. Not implemented yet.

L<https://docs.github.com/rest/deployments/deployments?apiVersion=2026-03-10#create-a-deployment>

=item * repos/create-deployment-branch-policy

C<POST /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies>. Create a deployment branch policy. Not implemented yet.

L<https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#create-a-deployment-branch-policy>

=item * repos/create-deployment-protection-rule

C<POST /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules>. Create a custom deployment protection rule on an environment. Not implemented yet.

L<https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#create-a-custom-deployment-protection-rule-on-an-environment>

=item * repos/create-deployment-status

C<POST /repos/{owner}/{repo}/deployments/{deployment_id}/statuses>. Create a deployment status. Not implemented yet.

L<https://docs.github.com/rest/deployments/statuses?apiVersion=2026-03-10#create-a-deployment-status>

=item * repos/create-dispatch-event

C<POST /repos/{owner}/{repo}/dispatches>. Create a repository dispatch event. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#create-a-repository-dispatch-event>

=item * repos/create-for-authenticated-user

C<POST /user/repos>. Create a repository for the authenticated user. It
returns a L<Ghojo::Type::Repository>.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#create-a-repository-for-the-authenticated-user>

=item * repos/create-fork

C<POST /repos/{owner}/{repo}/forks>. Create a fork. Not implemented yet.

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
contents. It returns a L<Ghojo::Type::Repository::Content::FileCommit>.

L<https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#create-or-update-file-contents>

=item * repos/create-org-ruleset

C<POST /orgs/{org}/rulesets>. Create an organization repository ruleset. Not implemented yet.

L<https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#create-an-organization-repository-ruleset>

=item * repos/create-pages-deployment

C<POST /repos/{owner}/{repo}/pages/deployments>. Create a GitHub Pages deployment. Not implemented yet.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#create-a-github-pages-deployment>

=item * repos/create-pages-site

C<POST /repos/{owner}/{repo}/pages>. Create a GitHub Pages site. Not implemented yet.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#create-a-apiname-pages-site>

=item * repos/create-release

C<POST /repos/{owner}/{repo}/releases>. Create a release. Not implemented yet.

L<https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#create-a-release>

=item * repos/create-repo-ruleset

C<POST /repos/{owner}/{repo}/rulesets>. Create a repository ruleset. Not implemented yet.

L<https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#create-a-repository-ruleset>

=item * repos/create-using-template

C<POST /repos/{template_owner}/{template_repo}/generate>. Create a repository using a template. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#create-a-repository-using-a-template>

=item * repos/create-webhook

C<POST /repos/{owner}/{repo}/hooks>. Create a repository webhook. Not implemented yet.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#create-a-repository-webhook>

=item * repos/custom-properties-for-repos-create-or-update-repository-values

C<PATCH /repos/{owner}/{repo}/properties/values>. Create or update custom property values for a repository. Not implemented yet.

L<https://docs.github.com/rest/repos/custom-properties?apiVersion=2026-03-10#create-or-update-custom-property-values-for-a-repository>

=item * repos/custom-properties-for-repos-get-repository-values

C<GET /repos/{owner}/{repo}/properties/values>. Get all custom property values for a repository. Not implemented yet.

L<https://docs.github.com/rest/repos/custom-properties?apiVersion=2026-03-10#get-all-custom-property-values-for-a-repository>

=item * repos/decline-invitation-for-authenticated-user

C<DELETE /user/repository_invitations/{invitation_id}>. Decline a repository invitation. Not implemented yet.

L<https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#decline-a-repository-invitation>

=item * repos/delete

C<DELETE /repos/{owner}/{repo}>. Delete a repository. GitHub's answer has
no body.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#delete-a-repository>

=item * repos/delete-access-restrictions

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions>. Delete access restrictions. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-access-restrictions>

=item * repos/delete-admin-branch-protection

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins>. Delete admin branch protection. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-admin-branch-protection>

=item * repos/delete-an-environment

C<DELETE /repos/{owner}/{repo}/environments/{environment_name}>. Delete an
environment. GitHub's answer has no body.

L<https://docs.github.com/rest/deployments/environments?apiVersion=2026-03-10#delete-an-environment>

=item * repos/delete-autolink

C<DELETE /repos/{owner}/{repo}/autolinks/{autolink_id}>. Delete an autolink reference from a repository. Not implemented yet.

L<https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#delete-an-autolink-reference-from-a-repository>

=item * repos/delete-branch-protection

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection>. Delete branch protection. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-branch-protection>

=item * repos/delete-commit-comment

C<DELETE /repos/{owner}/{repo}/comments/{comment_id}>. Delete a commit comment. Not implemented yet.

L<https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#delete-a-commit-comment>

=item * repos/delete-commit-signature-protection

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_signatures>. Delete commit signature protection. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-commit-signature-protection>

=item * repos/delete-deploy-key

C<DELETE /repos/{owner}/{repo}/keys/{key_id}>. Delete a deploy key. Not implemented yet.

L<https://docs.github.com/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10#delete-a-deploy-key>

=item * repos/delete-deployment

C<DELETE /repos/{owner}/{repo}/deployments/{deployment_id}>. Delete a deployment. Not implemented yet.

L<https://docs.github.com/rest/deployments/deployments?apiVersion=2026-03-10#delete-a-deployment>

=item * repos/delete-deployment-branch-policy

C<DELETE /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}>. Delete a deployment branch policy. Not implemented yet.

L<https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#delete-a-deployment-branch-policy>

=item * repos/delete-file

C<DELETE /repos/{owner}/{repo}/contents/{path}>. Delete a file. It returns
a L<Ghojo::Type::Repository::Content::FileCommit>.

L<https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#delete-a-file>

=item * repos/delete-invitation

C<DELETE /repos/{owner}/{repo}/invitations/{invitation_id}>. Delete a repository invitation. Not implemented yet.

L<https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#delete-a-repository-invitation>

=item * repos/delete-org-ruleset

C<DELETE /orgs/{org}/rulesets/{ruleset_id}>. Delete an organization repository ruleset. Not implemented yet.

L<https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#delete-an-organization-repository-ruleset>

=item * repos/delete-pages-site

C<DELETE /repos/{owner}/{repo}/pages>. Delete a GitHub Pages site. Not implemented yet.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#delete-a-apiname-pages-site>

=item * repos/delete-pull-request-review-protection

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews>. Delete pull request review protection. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#delete-pull-request-review-protection>

=item * repos/delete-release

C<DELETE /repos/{owner}/{repo}/releases/{release_id}>. Delete a release. Not implemented yet.

L<https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#delete-a-release>

=item * repos/delete-release-asset

C<DELETE /repos/{owner}/{repo}/releases/assets/{asset_id}>. Delete a release asset. Not implemented yet.

L<https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#delete-a-release-asset>

=item * repos/delete-repo-ruleset

C<DELETE /repos/{owner}/{repo}/rulesets/{ruleset_id}>. Delete a repository ruleset. Not implemented yet.

L<https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#delete-a-repository-ruleset>

=item * repos/delete-webhook

C<DELETE /repos/{owner}/{repo}/hooks/{hook_id}>. Delete a repository webhook. Not implemented yet.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#delete-a-repository-webhook>

=item * repos/disable-automated-security-fixes

C<DELETE /repos/{owner}/{repo}/automated-security-fixes>. Disable Dependabot security updates. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#disable-dependabot-security-updates>

=item * repos/disable-deployment-protection-rule

C<DELETE /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/{protection_rule_id}>. Disable a custom protection rule for an environment. Not implemented yet.

L<https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#disable-a-custom-protection-rule-for-an-environment>

=item * repos/disable-immutable-releases

C<DELETE /repos/{owner}/{repo}/immutable-releases>. Disable immutable releases. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#disable-immutable-releases>

=item * repos/disable-private-vulnerability-reporting

C<DELETE /repos/{owner}/{repo}/private-vulnerability-reporting>. Disable private vulnerability reporting for a repository. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#disable-private-vulnerability-reporting-for-a-repository>

=item * repos/disable-vulnerability-alerts

C<DELETE /repos/{owner}/{repo}/vulnerability-alerts>. Disable vulnerability alerts. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#disable-vulnerability-alerts>

=item * repos/download-tarball-archive

C<GET /repos/{owner}/{repo}/tarball/{ref}>. Download a repository archive (tar). Not implemented yet.

L<https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#download-a-repository-archive-tar>

=item * repos/download-zipball-archive

C<GET /repos/{owner}/{repo}/zipball/{ref}>. Download a repository archive (zip). Not implemented yet.

L<https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#download-a-repository-archive-zip>

=item * repos/enable-automated-security-fixes

C<PUT /repos/{owner}/{repo}/automated-security-fixes>. Enable Dependabot security updates. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#enable-dependabot-security-updates>

=item * repos/enable-immutable-releases

C<PUT /repos/{owner}/{repo}/immutable-releases>. Enable immutable releases. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#enable-immutable-releases>

=item * repos/enable-private-vulnerability-reporting

C<PUT /repos/{owner}/{repo}/private-vulnerability-reporting>. Enable private vulnerability reporting for a repository. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#enable-private-vulnerability-reporting-for-a-repository>

=item * repos/enable-vulnerability-alerts

C<PUT /repos/{owner}/{repo}/vulnerability-alerts>. Enable vulnerability alerts. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#enable-vulnerability-alerts>

=item * repos/generate-release-notes

C<POST /repos/{owner}/{repo}/releases/generate-notes>. Generate release notes content for a release. Not implemented yet.

L<https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#generate-release-notes-content-for-a-release>

=item * repos/get

C<GET /repos/{owner}/{repo}>. Get a repository. It returns a
L<Ghojo::Type::Repository>.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#get-a-repository>

=item * repos/get-access-restrictions

C<GET /repos/{owner}/{repo}/branches/{branch}/protection/restrictions>. Get access restrictions. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-access-restrictions>

=item * repos/get-admin-branch-protection

C<GET /repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins>. Get admin branch protection. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-admin-branch-protection>

=item * repos/get-all-deployment-protection-rules

C<GET /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules>. Get all deployment protection rules for an environment. Not implemented yet.

L<https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#get-all-deployment-protection-rules-for-an-environment>

=item * repos/get-all-environments

C<GET /repos/{owner}/{repo}/environments>. List environments. It returns
L<Ghojo::Type::Repository::Environment> objects, which GitHub sends in
pages under C<environments>.

L<https://docs.github.com/rest/deployments/environments?apiVersion=2026-03-10#list-environments>

=item * repos/get-all-status-check-contexts

C<GET /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts>. Get all status check contexts. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-all-status-check-contexts>

=item * repos/get-all-topics

C<GET /repos/{owner}/{repo}/topics>. Get all repository topics. It
returns a L<Ghojo::Type::Repository::Topic>.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#get-all-repository-topics>

=item * repos/get-apps-with-access-to-protected-branch

C<GET /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps>. Get apps with access to the protected branch. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-apps-with-access-to-the-protected-branch>

=item * repos/get-autolink

C<GET /repos/{owner}/{repo}/autolinks/{autolink_id}>. Get an autolink reference of a repository. Not implemented yet.

L<https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#get-an-autolink-reference-of-a-repository>

=item * repos/get-branch

C<GET /repos/{owner}/{repo}/branches/{branch}>. Get a branch. Not implemented yet.

L<https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#get-a-branch>

=item * repos/get-branch-protection

C<GET /repos/{owner}/{repo}/branches/{branch}/protection>. Get branch protection. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-branch-protection>

=item * repos/get-branch-rules

C<GET /repos/{owner}/{repo}/rules/branches/{branch}>. Get rules for a branch. Not implemented yet.

L<https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-rules-for-a-branch>

=item * repos/get-clones

C<GET /repos/{owner}/{repo}/traffic/clones>. Get repository clones. Not implemented yet.

L<https://docs.github.com/rest/metrics/traffic?apiVersion=2026-03-10#get-repository-clones>

=item * repos/get-code-frequency-stats

C<GET /repos/{owner}/{repo}/stats/code_frequency>. Get the weekly commit activity. Not implemented yet.

L<https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-weekly-commit-activity>

=item * repos/get-collaborator-permission-level

C<GET /repos/{owner}/{repo}/collaborators/{username}/permission>. Get repository permissions for a user. Not implemented yet.

L<https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#get-repository-permissions-for-a-user>

=item * repos/get-combined-status-for-ref

C<GET /repos/{owner}/{repo}/commits/{ref}/status>. Get the combined status for a specific reference. Not implemented yet.

L<https://docs.github.com/rest/commits/statuses?apiVersion=2026-03-10#get-the-combined-status-for-a-specific-reference>

=item * repos/get-commit

C<GET /repos/{owner}/{repo}/commits/{ref}>. Get a commit. It returns a
L<Ghojo::Type::Repository::Commit>.

L<https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#get-a-commit>

=item * repos/get-commit-activity-stats

C<GET /repos/{owner}/{repo}/stats/commit_activity>. Get the last year of commit activity. Not implemented yet.

L<https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-last-year-of-commit-activity>

=item * repos/get-commit-comment

C<GET /repos/{owner}/{repo}/comments/{comment_id}>. Get a commit comment. Not implemented yet.

L<https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#get-a-commit-comment>

=item * repos/get-commit-signature-protection

C<GET /repos/{owner}/{repo}/branches/{branch}/protection/required_signatures>. Get commit signature protection. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-commit-signature-protection>

=item * repos/get-community-profile-metrics

C<GET /repos/{owner}/{repo}/community/profile>. Get community profile metrics. Not implemented yet.

L<https://docs.github.com/rest/metrics/community?apiVersion=2026-03-10#get-community-profile-metrics>

=item * repos/get-content

C<GET /repos/{owner}/{repo}/contents/{path}>. Get repository content. It
returns a L<Ghojo::Type::Repository::Content> of the kind the path is.

L<https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#get-repository-content>

=item * repos/get-contributors-stats

C<GET /repos/{owner}/{repo}/stats/contributors>. Get all contributor commit activity. Not implemented yet.

L<https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-all-contributor-commit-activity>

=item * repos/get-custom-deployment-protection-rule

C<GET /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/{protection_rule_id}>. Get a custom deployment protection rule. Not implemented yet.

L<https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#get-a-custom-deployment-protection-rule>

=item * repos/get-deploy-key

C<GET /repos/{owner}/{repo}/keys/{key_id}>. Get a deploy key. Not implemented yet.

L<https://docs.github.com/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10#get-a-deploy-key>

=item * repos/get-deployment

C<GET /repos/{owner}/{repo}/deployments/{deployment_id}>. Get a deployment. Not implemented yet.

L<https://docs.github.com/rest/deployments/deployments?apiVersion=2026-03-10#get-a-deployment>

=item * repos/get-deployment-branch-policy

C<GET /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}>. Get a deployment branch policy. Not implemented yet.

L<https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#get-a-deployment-branch-policy>

=item * repos/get-deployment-status

C<GET /repos/{owner}/{repo}/deployments/{deployment_id}/statuses/{status_id}>. Get a deployment status. Not implemented yet.

L<https://docs.github.com/rest/deployments/statuses?apiVersion=2026-03-10#get-a-deployment-status>

=item * repos/get-environment

C<GET /repos/{owner}/{repo}/environments/{environment_name}>. Get an
environment. It returns a L<Ghojo::Type::Repository::Environment>.

L<https://docs.github.com/rest/deployments/environments?apiVersion=2026-03-10#get-an-environment>

=item * repos/get-hash-algorithm

C<GET /repos/{owner}/{repo}/hash-algorithm>. Get the hash algorithm for a repository. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#get-the-hash-algorithm-for-a-repository>

=item * repos/get-latest-pages-build

C<GET /repos/{owner}/{repo}/pages/builds/latest>. Get latest Pages build. Not implemented yet.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-latest-pages-build>

=item * repos/get-latest-release

C<GET /repos/{owner}/{repo}/releases/latest>. Get the latest release. Not implemented yet.

L<https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#get-the-latest-release>

=item * repos/get-org-rule-suite

C<GET /orgs/{org}/rulesets/rule-suites/{rule_suite_id}>. Get an organization rule suite. Not implemented yet.

L<https://docs.github.com/rest/orgs/rule-suites?apiVersion=2026-03-10#get-an-organization-rule-suite>

=item * repos/get-org-rule-suites

C<GET /orgs/{org}/rulesets/rule-suites>. List organization rule suites. Not implemented yet.

L<https://docs.github.com/rest/orgs/rule-suites?apiVersion=2026-03-10#list-organization-rule-suites>

=item * repos/get-org-ruleset

C<GET /orgs/{org}/rulesets/{ruleset_id}>. Get an organization repository ruleset. Not implemented yet.

L<https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-an-organization-repository-ruleset>

=item * repos/get-org-rulesets

C<GET /orgs/{org}/rulesets>. Get all organization repository rulesets. Not implemented yet.

L<https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#get-all-organization-repository-rulesets>

=item * repos/get-pages

C<GET /repos/{owner}/{repo}/pages>. Get a GitHub Pages site. Not implemented yet.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-a-apiname-pages-site>

=item * repos/get-pages-build

C<GET /repos/{owner}/{repo}/pages/builds/{build_id}>. Get GitHub Pages build. Not implemented yet.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-apiname-pages-build>

=item * repos/get-pages-deployment

C<GET /repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}>. Get the status of a GitHub Pages deployment. Not implemented yet.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-the-status-of-a-github-pages-deployment>

=item * repos/get-pages-health-check

C<GET /repos/{owner}/{repo}/pages/health>. Get a DNS health check for GitHub Pages. Not implemented yet.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-a-dns-health-check-for-github-pages>

=item * repos/get-participation-stats

C<GET /repos/{owner}/{repo}/stats/participation>. Get the weekly commit count. Not implemented yet.

L<https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-weekly-commit-count>

=item * repos/get-pull-request-review-protection

C<GET /repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews>. Get pull request review protection. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-pull-request-review-protection>

=item * repos/get-punch-card-stats

C<GET /repos/{owner}/{repo}/stats/punch_card>. Get the hourly commit count for each day. Not implemented yet.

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

C<GET /repos/{owner}/{repo}/releases/{release_id}>. Get a release. Not implemented yet.

L<https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#get-a-release>

=item * repos/get-release-asset

C<GET /repos/{owner}/{repo}/releases/assets/{asset_id}>. Get a release asset. Not implemented yet.

L<https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#get-a-release-asset>

=item * repos/get-release-by-tag

C<GET /repos/{owner}/{repo}/releases/tags/{tag}>. Get a release by tag name. Not implemented yet.

L<https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#get-a-release-by-tag-name>

=item * repos/get-repo-rule-suite

C<GET /repos/{owner}/{repo}/rulesets/rule-suites/{rule_suite_id}>. Get a repository rule suite. Not implemented yet.

L<https://docs.github.com/rest/repos/rule-suites?apiVersion=2026-03-10#get-a-repository-rule-suite>

=item * repos/get-repo-rule-suites

C<GET /repos/{owner}/{repo}/rulesets/rule-suites>. List repository rule suites. Not implemented yet.

L<https://docs.github.com/rest/repos/rule-suites?apiVersion=2026-03-10#list-repository-rule-suites>

=item * repos/get-repo-ruleset

C<GET /repos/{owner}/{repo}/rulesets/{ruleset_id}>. Get a repository ruleset. Not implemented yet.

L<https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-a-repository-ruleset>

=item * repos/get-repo-ruleset-history

C<GET /repos/{owner}/{repo}/rulesets/{ruleset_id}/history>. Get repository ruleset history. Not implemented yet.

L<https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-repository-ruleset-history>

=item * repos/get-repo-ruleset-version

C<GET /repos/{owner}/{repo}/rulesets/{ruleset_id}/history/{version_id}>. Get repository ruleset version. Not implemented yet.

L<https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-repository-ruleset-version>

=item * repos/get-repo-rulesets

C<GET /repos/{owner}/{repo}/rulesets>. Get all repository rulesets. Not implemented yet.

L<https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-all-repository-rulesets>

=item * repos/get-status-checks-protection

C<GET /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks>. Get status checks protection. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-status-checks-protection>

=item * repos/get-teams-with-access-to-protected-branch

C<GET /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams>. Get teams with access to the protected branch. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-teams-with-access-to-the-protected-branch>

=item * repos/get-top-paths

C<GET /repos/{owner}/{repo}/traffic/popular/paths>. Get top referral paths. Not implemented yet.

L<https://docs.github.com/rest/metrics/traffic?apiVersion=2026-03-10#get-top-referral-paths>

=item * repos/get-top-referrers

C<GET /repos/{owner}/{repo}/traffic/popular/referrers>. Get top referral sources. Not implemented yet.

L<https://docs.github.com/rest/metrics/traffic?apiVersion=2026-03-10#get-top-referral-sources>

=item * repos/get-users-with-access-to-protected-branch

C<GET /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users>. Get users with access to the protected branch. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#get-users-with-access-to-the-protected-branch>

=item * repos/get-views

C<GET /repos/{owner}/{repo}/traffic/views>. Get page views. Not implemented yet.

L<https://docs.github.com/rest/metrics/traffic?apiVersion=2026-03-10#get-page-views>

=item * repos/get-webhook

C<GET /repos/{owner}/{repo}/hooks/{hook_id}>. Get a repository webhook. Not implemented yet.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#get-a-repository-webhook>

=item * repos/get-webhook-config-for-repo

C<GET /repos/{owner}/{repo}/hooks/{hook_id}/config>. Get a webhook configuration for a repository. Not implemented yet.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#get-a-webhook-configuration-for-a-repository>

=item * repos/get-webhook-delivery

C<GET /repos/{owner}/{repo}/hooks/{hook_id}/deliveries/{delivery_id}>. Get a delivery for a repository webhook. Not implemented yet.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#get-a-delivery-for-a-repository-webhook>

=item * repos/list-activities

C<GET /repos/{owner}/{repo}/activity>. List repository activities. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-activities>

=item * repos/list-attestations

C<GET /repos/{owner}/{repo}/attestations/{subject_digest}>. List attestations. Not implemented yet.

L<https://docs.github.com/rest/repos/attestations?apiVersion=2026-03-10#list-attestations>

=item * repos/list-autolinks

C<GET /repos/{owner}/{repo}/autolinks>. Get all autolinks of a repository. Not implemented yet.

L<https://docs.github.com/rest/repos/autolinks?apiVersion=2026-03-10#get-all-autolinks-of-a-repository>

=item * repos/list-branches

C<GET /repos/{owner}/{repo}/branches>. List branches. Not implemented yet.

L<https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#list-branches>

=item * repos/list-branches-for-head-commit

C<GET /repos/{owner}/{repo}/commits/{commit_sha}/branches-where-head>. List branches for HEAD commit. Not implemented yet.

L<https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#list-branches-for-head-commit>

=item * repos/list-collaborators

C<GET /repos/{owner}/{repo}/collaborators>. List repository collaborators. Not implemented yet.

L<https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#list-repository-collaborators>

=item * repos/list-comments-for-commit

C<GET /repos/{owner}/{repo}/commits/{commit_sha}/comments>. List commit comments. Not implemented yet.

L<https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#list-commit-comments>

=item * repos/list-commit-comments-for-repo

C<GET /repos/{owner}/{repo}/comments>. List commit comments for a repository. Not implemented yet.

L<https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#list-commit-comments-for-a-repository>

=item * repos/list-commit-statuses-for-ref

C<GET /repos/{owner}/{repo}/commits/{ref}/statuses>. List commit statuses for a reference. Not implemented yet.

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

C<GET /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/apps>. List custom deployment rule integrations available for an environment. Not implemented yet.

L<https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#list-custom-deployment-rule-integrations-available-for-an-environment>

=item * repos/list-deploy-keys

C<GET /repos/{owner}/{repo}/keys>. List deploy keys. Not implemented yet.

L<https://docs.github.com/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10#list-deploy-keys>

=item * repos/list-deployment-branch-policies

C<GET /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies>. List deployment branch policies. Not implemented yet.

L<https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#list-deployment-branch-policies>

=item * repos/list-deployment-statuses

C<GET /repos/{owner}/{repo}/deployments/{deployment_id}/statuses>. List deployment statuses. Not implemented yet.

L<https://docs.github.com/rest/deployments/statuses?apiVersion=2026-03-10#list-deployment-statuses>

=item * repos/list-deployments

C<GET /repos/{owner}/{repo}/deployments>. List deployments. Not implemented yet.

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

C<GET /repos/{owner}/{repo}/forks>. List forks. Not implemented yet.

L<https://docs.github.com/rest/repos/forks?apiVersion=2026-03-10#list-forks>

=item * repos/list-invitations

C<GET /repos/{owner}/{repo}/invitations>. List repository invitations. Not implemented yet.

L<https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#list-repository-invitations>

=item * repos/list-invitations-for-authenticated-user

C<GET /user/repository_invitations>. List repository invitations for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#list-repository-invitations-for-the-authenticated-user>

=item * repos/list-issue-types

C<GET /repos/{owner}/{repo}/issue-types>. List issue types for a repository. Not implemented yet.

L<https://docs.github.com/rest/repos/issue-types?apiVersion=2026-03-10#list-issue-types-for-a-repository>

=item * repos/list-languages

C<GET /repos/{owner}/{repo}/languages>. List repository languages. It
returns a L<Ghojo::Type::Repository::Language>.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-languages>

=item * repos/list-pages-builds

C<GET /repos/{owner}/{repo}/pages/builds>. List GitHub Pages builds. Not implemented yet.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#list-apiname-pages-builds>

=item * repos/list-planning-statuses

C<GET /repos/{owner}/{repo}/planning-statuses>. List planning statuses for a repository. Not implemented yet.

L<https://docs.github.com/rest/repos/planning-statuses?apiVersion=2026-03-10#list-planning-statuses-for-a-repository>

=item * repos/list-public

C<GET /repositories>. List public repositories. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-public-repositories>

=item * repos/list-pull-requests-associated-with-commit

C<GET /repos/{owner}/{repo}/commits/{commit_sha}/pulls>. List pull requests associated with a commit. Not implemented yet.

L<https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#list-pull-requests-associated-with-a-commit>

=item * repos/list-release-assets

C<GET /repos/{owner}/{repo}/releases/{release_id}/assets>. List release assets. Not implemented yet.

L<https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#list-release-assets>

=item * repos/list-releases

C<GET /repos/{owner}/{repo}/releases>. List releases. Not implemented yet.

L<https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#list-releases>

=item * repos/list-tags

C<GET /repos/{owner}/{repo}/tags>. List repository tags. It returns
L<Ghojo::Type::Repository::Tag> objects, which GitHub sends in pages.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-tags>

=item * repos/list-teams

C<GET /repos/{owner}/{repo}/teams>. List repository teams. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-teams>

=item * repos/list-webhook-deliveries

C<GET /repos/{owner}/{repo}/hooks/{hook_id}/deliveries>. List deliveries for a repository webhook. Not implemented yet.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#list-deliveries-for-a-repository-webhook>

=item * repos/list-webhooks

C<GET /repos/{owner}/{repo}/hooks>. List repository webhooks. Not implemented yet.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#list-repository-webhooks>

=item * repos/merge

C<POST /repos/{owner}/{repo}/merges>. Merge a branch. Not implemented yet.

L<https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#merge-a-branch>

=item * repos/merge-upstream

C<POST /repos/{owner}/{repo}/merge-upstream>. Sync a fork branch with the upstream repository. Not implemented yet.

L<https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#sync-a-fork-branch-with-the-upstream-repository>

=item * repos/ping-webhook

C<POST /repos/{owner}/{repo}/hooks/{hook_id}/pings>. Ping a repository webhook. Not implemented yet.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#ping-a-repository-webhook>

=item * repos/redeliver-webhook-delivery

C<POST /repos/{owner}/{repo}/hooks/{hook_id}/deliveries/{delivery_id}/attempts>. Redeliver a delivery for a repository webhook. Not implemented yet.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#redeliver-a-delivery-for-a-repository-webhook>

=item * repos/remove-app-access-restrictions

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps>. Remove app access restrictions. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-app-access-restrictions>

=item * repos/remove-collaborator

C<DELETE /repos/{owner}/{repo}/collaborators/{username}>. Remove a repository collaborator. Not implemented yet.

L<https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#remove-a-repository-collaborator>

=item * repos/remove-status-check-contexts

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts>. Remove status check contexts. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-status-check-contexts>

=item * repos/remove-status-check-protection

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks>. Remove status check protection. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-status-check-protection>

=item * repos/remove-team-access-restrictions

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams>. Remove team access restrictions. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-team-access-restrictions>

=item * repos/remove-user-access-restrictions

C<DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users>. Remove user access restrictions. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#remove-user-access-restrictions>

=item * repos/rename-branch

C<POST /repos/{owner}/{repo}/branches/{branch}/rename>. Rename a branch. Not implemented yet.

L<https://docs.github.com/rest/branches/branches?apiVersion=2026-03-10#rename-a-branch>

=item * repos/replace-all-topics

C<PUT /repos/{owner}/{repo}/topics>. Replace all repository topics. It
returns a L<Ghojo::Type::Repository::Topic>.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#replace-all-repository-topics>

=item * repos/request-pages-build

C<POST /repos/{owner}/{repo}/pages/builds>. Request a GitHub Pages build. Not implemented yet.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#request-a-apiname-pages-build>

=item * repos/set-admin-branch-protection

C<POST /repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins>. Set admin branch protection. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-admin-branch-protection>

=item * repos/set-app-access-restrictions

C<PUT /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps>. Set app access restrictions. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-app-access-restrictions>

=item * repos/set-status-check-contexts

C<PUT /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts>. Set status check contexts. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-status-check-contexts>

=item * repos/set-team-access-restrictions

C<PUT /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams>. Set team access restrictions. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-team-access-restrictions>

=item * repos/set-user-access-restrictions

C<PUT /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users>. Set user access restrictions. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#set-user-access-restrictions>

=item * repos/test-push-webhook

C<POST /repos/{owner}/{repo}/hooks/{hook_id}/tests>. Test the push repository webhook. Not implemented yet.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#test-the-push-repository-webhook>

=item * repos/transfer

C<POST /repos/{owner}/{repo}/transfer>. Transfer a repository. Not implemented yet.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#transfer-a-repository>

=item * repos/update

C<PATCH /repos/{owner}/{repo}>. Update a repository. It returns a
L<Ghojo::Type::Repository>.

L<https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#update-a-repository>

=item * repos/update-branch-protection

C<PUT /repos/{owner}/{repo}/branches/{branch}/protection>. Update branch protection. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#update-branch-protection>

=item * repos/update-commit-comment

C<PATCH /repos/{owner}/{repo}/comments/{comment_id}>. Update a commit comment. Not implemented yet.

L<https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#update-a-commit-comment>

=item * repos/update-deployment-branch-policy

C<PUT /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}>. Update a deployment branch policy. Not implemented yet.

L<https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#update-a-deployment-branch-policy>

=item * repos/update-information-about-pages-site

C<PUT /repos/{owner}/{repo}/pages>. Update information about a GitHub Pages site. Not implemented yet.

L<https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#update-information-about-a-apiname-pages-site>

=item * repos/update-invitation

C<PATCH /repos/{owner}/{repo}/invitations/{invitation_id}>. Update a repository invitation. Not implemented yet.

L<https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#update-a-repository-invitation>

=item * repos/update-org-ruleset

C<PUT /orgs/{org}/rulesets/{ruleset_id}>. Update an organization repository ruleset. Not implemented yet.

L<https://docs.github.com/rest/orgs/rules?apiVersion=2026-03-10#update-an-organization-repository-ruleset>

=item * repos/update-pull-request-review-protection

C<PATCH /repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews>. Update pull request review protection. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#update-pull-request-review-protection>

=item * repos/update-release

C<PATCH /repos/{owner}/{repo}/releases/{release_id}>. Update a release. Not implemented yet.

L<https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#update-a-release>

=item * repos/update-release-asset

C<PATCH /repos/{owner}/{repo}/releases/assets/{asset_id}>. Update a release asset. Not implemented yet.

L<https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#update-a-release-asset>

=item * repos/update-repo-ruleset

C<PUT /repos/{owner}/{repo}/rulesets/{ruleset_id}>. Update a repository ruleset. Not implemented yet.

L<https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#update-a-repository-ruleset>

=item * repos/update-status-check-protection

C<PATCH /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks>. Update status check protection. Not implemented yet.

L<https://docs.github.com/rest/branches/branch-protection?apiVersion=2026-03-10#update-status-check-protection>

=item * repos/update-webhook

C<PATCH /repos/{owner}/{repo}/hooks/{hook_id}>. Update a repository webhook. Not implemented yet.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#update-a-repository-webhook>

=item * repos/update-webhook-config-for-repo

C<PATCH /repos/{owner}/{repo}/hooks/{hook_id}/config>. Update a webhook configuration for a repository. Not implemented yet.

L<https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#update-a-webhook-configuration-for-a-repository>

=item * repos/upload-release-asset

C<POST /repos/{owner}/{repo}/releases/{release_id}/assets>. Upload a release asset. Not implemented yet.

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
