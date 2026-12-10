package Ghojo::Plumbing::Actions;
use v5.40;

my %Endpoints = (
	'actions/add-custom-labels-to-self-hosted-runner-for-org' => {
		method  => 'POST',
		path    => '/orgs/{org}/actions/runners/{runner_id}/labels',
		stub    => true,
		summary => 'Add custom labels to a self-hosted runner for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#add-custom-labels-to-a-self-hosted-runner-for-an-organization',
		},
	'actions/add-custom-labels-to-self-hosted-runner-for-repo' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/actions/runners/{runner_id}/labels',
		stub    => true,
		summary => 'Add custom labels to a self-hosted runner for a repository',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#add-custom-labels-to-a-self-hosted-runner-for-a-repository',
		},
	'actions/add-repo-access-to-self-hosted-runner-group-in-org' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/runner-groups/{runner_group_id}/repositories/{repository_id}',
		stub    => true,
		summary => 'Add repository access to a self-hosted runner group in an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#add-repository-access-to-a-self-hosted-runner-group-in-an-organization',
		},
	'actions/add-selected-repo-to-org-secret' => {
		method      => 'PUT',
		path        => '/orgs/{org}/actions/secrets/{secret_name}/repositories/{repository_id}',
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
		docs        => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#add-selected-repository-to-an-organization-secret',
		},
	'actions/add-selected-repo-to-org-variable' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/variables/{name}/repositories/{repository_id}',
		stub    => true,
		summary => 'Add selected repository to an organization variable',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#add-selected-repository-to-an-organization-variable',
		},
	'actions/add-self-hosted-runner-to-group-for-org' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/runner-groups/{runner_group_id}/runners/{runner_id}',
		stub    => true,
		summary => 'Add a self-hosted runner to a group for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#add-a-self-hosted-runner-to-a-group-for-an-organization',
		},
	'actions/approve-workflow-run' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}/approve',
		stub    => true,
		summary => 'Approve a workflow run for a fork pull request',
		docs    => 'https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#approve-a-workflow-run-for-a-fork-pull-request',
		},
	'actions/cancel-workflow-run' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}/cancel',
		stub    => true,
		summary => 'Cancel a workflow run',
		docs    => 'https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#cancel-a-workflow-run',
		},
	'actions/create-environment-variable' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/environments/{environment_name}/variables',
		stub    => true,
		summary => 'Create an environment variable',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#create-an-environment-variable',
		},
	'actions/create-hosted-runner-for-org' => {
		method  => 'POST',
		path    => '/orgs/{org}/actions/hosted-runners',
		stub    => true,
		summary => 'Create a GitHub-hosted runner for an organization',
		docs    => 'https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#create-a-github-hosted-runner-for-an-organization',
		},
	'actions/create-or-update-environment-secret' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/environments/{environment_name}/secrets/{secret_name}',
		parameters  => [
			{ name => 'owner',            in => 'path', type => 'string', required => true },
			{ name => 'repo',             in => 'path', type => 'string', required => true },
			{ name => 'environment_name', in => 'path', type => 'string', required => true },
			{ name => 'secret_name',      in => 'path', type => 'string', required => true },
			{ name => 'encrypted_value',  in => 'body', type => 'string', required => true },
			{ name => 'key_id',           in => 'body', type => 'string', required => true },
			],
		success     => [ 201, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Create or update an environment secret',
		docs        => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#create-or-update-an-environment-secret',
		},
	'actions/create-or-update-org-secret' => {
		method      => 'PUT',
		path        => '/orgs/{org}/actions/secrets/{secret_name}',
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
		media_types => [ 'application/json' ],
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Create or update an organization secret',
		docs        => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#create-or-update-an-organization-secret',
		},
	'actions/create-or-update-repo-secret' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/actions/secrets/{secret_name}',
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
		media_types => [ 'application/json' ],
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Create or update a repository secret',
		docs        => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#create-or-update-a-repository-secret',
		},
	'actions/create-org-actions-policy' => {
		method  => 'POST',
		path    => '/orgs/{org}/actions/policies',
		stub    => true,
		summary => 'Create an organization Actions policy',
		docs    => 'https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#create-an-organization-actions-policy',
		},
	'actions/create-org-variable' => {
		method  => 'POST',
		path    => '/orgs/{org}/actions/variables',
		stub    => true,
		summary => 'Create an organization variable',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#create-an-organization-variable',
		},
	'actions/create-registration-token-for-org' => {
		method  => 'POST',
		path    => '/orgs/{org}/actions/runners/registration-token',
		stub    => true,
		summary => 'Create a registration token for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#create-a-registration-token-for-an-organization',
		},
	'actions/create-registration-token-for-repo' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/actions/runners/registration-token',
		stub    => true,
		summary => 'Create a registration token for a repository',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#create-a-registration-token-for-a-repository',
		},
	'actions/create-remove-token-for-org' => {
		method  => 'POST',
		path    => '/orgs/{org}/actions/runners/remove-token',
		stub    => true,
		summary => 'Create a remove token for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#create-a-remove-token-for-an-organization',
		},
	'actions/create-remove-token-for-repo' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/actions/runners/remove-token',
		stub    => true,
		summary => 'Create a remove token for a repository',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#create-a-remove-token-for-a-repository',
		},
	'actions/create-repo-actions-policy' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/actions/policies',
		stub    => true,
		summary => 'Create a repository Actions policy',
		docs    => 'https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#create-a-repository-actions-policy',
		},
	'actions/create-repo-variable' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/actions/variables',
		stub    => true,
		summary => 'Create a repository variable',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#create-a-repository-variable',
		},
	'actions/create-self-hosted-runner-group-for-org' => {
		method  => 'POST',
		path    => '/orgs/{org}/actions/runner-groups',
		stub    => true,
		summary => 'Create a self-hosted runner group for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#create-a-self-hosted-runner-group-for-an-organization',
		},
	'actions/create-workflow-dispatch' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/actions/workflows/{workflow_id}/dispatches',
		stub    => true,
		summary => 'Create a workflow dispatch event',
		docs    => 'https://docs.github.com/rest/actions/workflows?apiVersion=2026-03-10#create-a-workflow-dispatch-event',
		},
	'actions/delete-actions-cache-by-id' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/actions/caches/{cache_id}',
		stub    => true,
		summary => 'Delete a GitHub Actions cache for a repository (using a cache ID)',
		docs    => 'https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#delete-a-github-actions-cache-for-a-repository-using-a-cache-id',
		},
	'actions/delete-actions-cache-by-key' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/actions/caches',
		stub    => true,
		summary => 'Delete GitHub Actions caches for a repository (using a cache key)',
		docs    => 'https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#delete-github-actions-caches-for-a-repository-using-a-cache-key',
		},
	'actions/delete-artifact' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/actions/artifacts/{artifact_id}',
		stub    => true,
		summary => 'Delete an artifact',
		docs    => 'https://docs.github.com/rest/actions/artifacts?apiVersion=2026-03-10#delete-an-artifact',
		},
	'actions/delete-custom-image-from-org' => {
		method  => 'DELETE',
		path    => '/orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}',
		stub    => true,
		summary => 'Delete a custom image from the organization',
		docs    => 'https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#delete-a-custom-image-from-the-organization',
		},
	'actions/delete-custom-image-version-from-org' => {
		method  => 'DELETE',
		path    => '/orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions/{version}',
		stub    => true,
		summary => 'Delete an image version of custom image from the organization',
		docs    => 'https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#delete-an-image-version-of-custom-image-from-the-organization',
		},
	'actions/delete-environment-secret' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/environments/{environment_name}/secrets/{secret_name}',
		parameters  => [
			{ name => 'owner',            in => 'path', type => 'string', required => true },
			{ name => 'repo',             in => 'path', type => 'string', required => true },
			{ name => 'environment_name', in => 'path', type => 'string', required => true },
			{ name => 'secret_name',      in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Delete an environment secret',
		docs        => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#delete-an-environment-secret',
		},
	'actions/delete-environment-variable' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/environments/{environment_name}/variables/{name}',
		stub    => true,
		summary => 'Delete an environment variable',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#delete-an-environment-variable',
		},
	'actions/delete-hosted-runner-for-org' => {
		method  => 'DELETE',
		path    => '/orgs/{org}/actions/hosted-runners/{hosted_runner_id}',
		stub    => true,
		summary => 'Delete a GitHub-hosted runner for an organization',
		docs    => 'https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#delete-a-github-hosted-runner-for-an-organization',
		},
	'actions/delete-org-actions-policy' => {
		method  => 'DELETE',
		path    => '/orgs/{org}/actions/policies/{policy_id}',
		stub    => true,
		summary => 'Delete an organization Actions policy',
		docs    => 'https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#delete-an-organization-actions-policy',
		},
	'actions/delete-org-secret' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/actions/secrets/{secret_name}',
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
		docs        => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#delete-an-organization-secret',
		},
	'actions/delete-org-variable' => {
		method  => 'DELETE',
		path    => '/orgs/{org}/actions/variables/{name}',
		stub    => true,
		summary => 'Delete an organization variable',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#delete-an-organization-variable',
		},
	'actions/delete-repo-actions-policy' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/actions/policies/{policy_id}',
		stub    => true,
		summary => 'Delete a repository Actions policy',
		docs    => 'https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#delete-a-repository-actions-policy',
		},
	'actions/delete-repo-secret' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/actions/secrets/{secret_name}',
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
		docs        => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#delete-a-repository-secret',
		},
	'actions/delete-repo-variable' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/actions/variables/{name}',
		stub    => true,
		summary => 'Delete a repository variable',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#delete-a-repository-variable',
		},
	'actions/delete-self-hosted-runner-from-org' => {
		method  => 'DELETE',
		path    => '/orgs/{org}/actions/runners/{runner_id}',
		stub    => true,
		summary => 'Delete a self-hosted runner from an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#delete-a-self-hosted-runner-from-an-organization',
		},
	'actions/delete-self-hosted-runner-from-repo' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/actions/runners/{runner_id}',
		stub    => true,
		summary => 'Delete a self-hosted runner from a repository',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#delete-a-self-hosted-runner-from-a-repository',
		},
	'actions/delete-self-hosted-runner-group-from-org' => {
		method  => 'DELETE',
		path    => '/orgs/{org}/actions/runner-groups/{runner_group_id}',
		stub    => true,
		summary => 'Delete a self-hosted runner group from an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#delete-a-self-hosted-runner-group-from-an-organization',
		},
	'actions/delete-workflow-run' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}',
		stub    => true,
		summary => 'Delete a workflow run',
		docs    => 'https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#delete-a-workflow-run',
		},
	'actions/delete-workflow-run-logs' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}/logs',
		stub    => true,
		summary => 'Delete workflow run logs',
		docs    => 'https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#delete-workflow-run-logs',
		},
	'actions/disable-selected-repository-github-actions-organization' => {
		method  => 'DELETE',
		path    => '/orgs/{org}/actions/permissions/repositories/{repository_id}',
		stub    => true,
		summary => 'Disable a selected repository for GitHub Actions in an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#disable-a-selected-repository-for-github-actions-in-an-organization',
		},
	'actions/disable-selected-repository-self-hosted-runners-organization' => {
		method  => 'DELETE',
		path    => '/orgs/{org}/actions/permissions/self-hosted-runners/repositories/{repository_id}',
		stub    => true,
		summary => 'Remove a repository from the list of repositories allowed to use self-hosted runners in an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#remove-a-repository-from-the-list-of-repositories-allowed-to-use-self-hosted-runners-in-an-organization',
		},
	'actions/disable-workflow' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/actions/workflows/{workflow_id}/disable',
		stub    => true,
		summary => 'Disable a workflow',
		docs    => 'https://docs.github.com/rest/actions/workflows?apiVersion=2026-03-10#disable-a-workflow',
		},
	'actions/download-artifact' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/artifacts/{artifact_id}/{archive_format}',
		stub    => true,
		summary => 'Download an artifact',
		docs    => 'https://docs.github.com/rest/actions/artifacts?apiVersion=2026-03-10#download-an-artifact',
		},
	'actions/download-job-logs-for-workflow-run' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/jobs/{job_id}/logs',
		stub    => true,
		summary => 'Download job logs for a workflow run',
		docs    => 'https://docs.github.com/rest/actions/workflow-jobs?apiVersion=2026-03-10#download-job-logs-for-a-workflow-run',
		},
	'actions/download-step-logs-for-workflow-run-job' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/jobs/{job_id}/steps/{step_number}/logs',
		stub    => true,
		summary => 'Download step logs for a workflow run job',
		docs    => 'https://docs.github.com/rest/actions/workflow-jobs?apiVersion=2026-03-10#download-step-logs-for-a-workflow-run-job',
		},
	'actions/download-workflow-run-attempt-logs' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}/logs',
		stub    => true,
		summary => 'Download workflow run attempt logs',
		docs    => 'https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#download-workflow-run-attempt-logs',
		},
	'actions/download-workflow-run-logs' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}/logs',
		stub    => true,
		summary => 'Download workflow run logs',
		docs    => 'https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#download-workflow-run-logs',
		},
	'actions/enable-selected-repository-github-actions-organization' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/permissions/repositories/{repository_id}',
		stub    => true,
		summary => 'Enable a selected repository for GitHub Actions in an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#enable-a-selected-repository-for-github-actions-in-an-organization',
		},
	'actions/enable-selected-repository-self-hosted-runners-organization' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/permissions/self-hosted-runners/repositories/{repository_id}',
		stub    => true,
		summary => 'Add a repository to the list of repositories allowed to use self-hosted runners in an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#add-a-repository-to-the-list-of-repositories-allowed-to-use-self-hosted-runners-in-an-organization',
		},
	'actions/enable-workflow' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/actions/workflows/{workflow_id}/enable',
		stub    => true,
		summary => 'Enable a workflow',
		docs    => 'https://docs.github.com/rest/actions/workflows?apiVersion=2026-03-10#enable-a-workflow',
		},
	'actions/force-cancel-workflow-run' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}/force-cancel',
		stub    => true,
		summary => 'Force cancel a workflow run',
		docs    => 'https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#force-cancel-a-workflow-run',
		},
	'actions/generate-runner-jitconfig-for-org' => {
		method  => 'POST',
		path    => '/orgs/{org}/actions/runners/generate-jitconfig',
		stub    => true,
		summary => 'Create configuration for a just-in-time runner for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#create-configuration-for-a-just-in-time-runner-for-an-organization',
		},
	'actions/generate-runner-jitconfig-for-repo' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/actions/runners/generate-jitconfig',
		stub    => true,
		summary => 'Create configuration for a just-in-time runner for a repository',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#create-configuration-for-a-just-in-time-runner-for-a-repository',
		},
	'actions/get-actions-cache-list' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/caches',
		stub    => true,
		summary => 'List GitHub Actions caches for a repository',
		docs    => 'https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#list-github-actions-caches-for-a-repository',
		},
	'actions/get-actions-cache-retention-limit-for-enterprise' => {
		method  => 'GET',
		path    => '/enterprises/{enterprise}/actions/cache/retention-limit',
		stub    => true,
		summary => 'Get GitHub Actions cache retention limit for an enterprise',
		docs    => 'https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-retention-limit-for-an-enterprise',
		},
	'actions/get-actions-cache-retention-limit-for-organization' => {
		method  => 'GET',
		path    => '/organizations/{org}/actions/cache/retention-limit',
		stub    => true,
		summary => 'Get GitHub Actions cache retention limit for an organization',
		docs    => 'https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-retention-limit-for-an-organization',
		},
	'actions/get-actions-cache-retention-limit-for-repository' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/cache/retention-limit',
		stub    => true,
		summary => 'Get GitHub Actions cache retention limit for a repository',
		docs    => 'https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-retention-limit-for-a-repository',
		},
	'actions/get-actions-cache-storage-limit-for-enterprise' => {
		method  => 'GET',
		path    => '/enterprises/{enterprise}/actions/cache/storage-limit',
		stub    => true,
		summary => 'Get GitHub Actions cache storage limit for an enterprise',
		docs    => 'https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-storage-limit-for-an-enterprise',
		},
	'actions/get-actions-cache-storage-limit-for-organization' => {
		method  => 'GET',
		path    => '/organizations/{org}/actions/cache/storage-limit',
		stub    => true,
		summary => 'Get GitHub Actions cache storage limit for an organization',
		docs    => 'https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-storage-limit-for-an-organization',
		},
	'actions/get-actions-cache-storage-limit-for-repository' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/cache/storage-limit',
		stub    => true,
		summary => 'Get GitHub Actions cache storage limit for a repository',
		docs    => 'https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-storage-limit-for-a-repository',
		},
	'actions/get-actions-cache-usage' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/cache/usage',
		stub    => true,
		summary => 'Get GitHub Actions cache usage for a repository',
		docs    => 'https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-usage-for-a-repository',
		},
	'actions/get-actions-cache-usage-by-repo-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/cache/usage-by-repository',
		stub    => true,
		summary => 'List repositories with GitHub Actions cache usage for an organization',
		docs    => 'https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#list-repositories-with-github-actions-cache-usage-for-an-organization',
		},
	'actions/get-actions-cache-usage-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/cache/usage',
		stub    => true,
		summary => 'Get GitHub Actions cache usage for an organization',
		docs    => 'https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-usage-for-an-organization',
		},
	'actions/get-allowed-actions-organization' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/permissions/selected-actions',
		stub    => true,
		summary => 'Get allowed actions and reusable workflows for an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-allowed-actions-and-reusable-workflows-for-an-organization',
		},
	'actions/get-allowed-actions-repository' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/permissions/selected-actions',
		stub    => true,
		summary => 'Get allowed actions and reusable workflows for a repository',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-allowed-actions-and-reusable-workflows-for-a-repository',
		},
	'actions/get-artifact' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/artifacts/{artifact_id}',
		stub    => true,
		summary => 'Get an artifact',
		docs    => 'https://docs.github.com/rest/actions/artifacts?apiVersion=2026-03-10#get-an-artifact',
		},
	'actions/get-artifact-and-log-retention-settings-organization' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/permissions/artifact-and-log-retention',
		stub    => true,
		summary => 'Get artifact and log retention settings for an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-artifact-and-log-retention-settings-for-an-organization',
		},
	'actions/get-artifact-and-log-retention-settings-repository' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/permissions/artifact-and-log-retention',
		stub    => true,
		summary => 'Get artifact and log retention settings for a repository',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-artifact-and-log-retention-settings-for-a-repository',
		},
	'actions/get-concurrency-group-for-repository' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/concurrency_groups/{concurrency_group_name}',
		stub    => true,
		summary => 'Get a concurrency group for a repository',
		docs    => 'https://docs.github.com/rest/actions/concurrency-groups?apiVersion=2026-03-10#get-a-concurrency-group-for-a-repository',
		},
	'actions/get-custom-image-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}',
		stub    => true,
		summary => 'Get a custom image definition for GitHub Actions Hosted Runners',
		docs    => 'https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-a-custom-image-definition-for-github-actions-hosted-runners',
		},
	'actions/get-custom-image-version-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions/{version}',
		stub    => true,
		summary => 'Get an image version of a custom image for GitHub Actions Hosted Runners',
		docs    => 'https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-an-image-version-of-a-custom-image-for-github-actions-hosted-runners',
		},
	'actions/get-custom-oidc-sub-claim-for-repo' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/oidc/customization/sub',
		stub    => true,
		summary => 'Get the customization template for an OIDC subject claim for a repository',
		docs    => 'https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#get-the-customization-template-for-an-oidc-subject-claim-for-a-repository',
		},
	'actions/get-environment-public-key' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/environments/{environment_name}/secrets/public-key',
		parameters  => [
			{ name => 'owner',            in => 'path', type => 'string', required => true },
			{ name => 'repo',             in => 'path', type => 'string', required => true },
			{ name => 'environment_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Secret::PublicKey',
		scopes      => [ 'repo' ],
		summary     => 'Get an environment public key',
		docs        => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#get-an-environment-public-key',
		},
	'actions/get-environment-secret' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/environments/{environment_name}/secrets/{secret_name}',
		parameters  => [
			{ name => 'owner',            in => 'path', type => 'string', required => true },
			{ name => 'repo',             in => 'path', type => 'string', required => true },
			{ name => 'environment_name', in => 'path', type => 'string', required => true },
			{ name => 'secret_name',      in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Secret',
		scopes      => [ 'repo' ],
		summary     => 'Get an environment secret',
		docs        => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#get-an-environment-secret',
		},
	'actions/get-environment-variable' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/environments/{environment_name}/variables/{name}',
		stub    => true,
		summary => 'Get an environment variable',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#get-an-environment-variable',
		},
	'actions/get-fork-pr-contributor-approval-permissions-organization' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/permissions/fork-pr-contributor-approval',
		stub    => true,
		summary => 'Get fork PR contributor approval permissions for an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-fork-pr-contributor-approval-permissions-for-an-organization',
		},
	'actions/get-fork-pr-contributor-approval-permissions-repository' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/permissions/fork-pr-contributor-approval',
		stub    => true,
		summary => 'Get fork PR contributor approval permissions for a repository',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-fork-pr-contributor-approval-permissions-for-a-repository',
		},
	'actions/get-github-actions-default-workflow-permissions-organization' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/permissions/workflow',
		stub    => true,
		summary => 'Get default workflow permissions for an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-default-workflow-permissions-for-an-organization',
		},
	'actions/get-github-actions-default-workflow-permissions-repository' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/permissions/workflow',
		stub    => true,
		summary => 'Get default workflow permissions for a repository',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-default-workflow-permissions-for-a-repository',
		},
	'actions/get-github-actions-permissions-organization' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/permissions',
		stub    => true,
		summary => 'Get GitHub Actions permissions for an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-github-actions-permissions-for-an-organization',
		},
	'actions/get-github-actions-permissions-repository' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/permissions',
		stub    => true,
		summary => 'Get GitHub Actions permissions for a repository',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-github-actions-permissions-for-a-repository',
		},
	'actions/get-hosted-runner-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/hosted-runners/{hosted_runner_id}',
		stub    => true,
		summary => 'Get a GitHub-hosted runner for an organization',
		docs    => 'https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-a-github-hosted-runner-for-an-organization',
		},
	'actions/get-hosted-runners-github-owned-images-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/hosted-runners/images/github-owned',
		stub    => true,
		summary => 'Get GitHub-owned images for GitHub-hosted runners in an organization',
		docs    => 'https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-github-owned-images-for-github-hosted-runners-in-an-organization',
		},
	'actions/get-hosted-runners-limits-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/hosted-runners/limits',
		stub    => true,
		summary => 'Get limits on GitHub-hosted runners for an organization',
		docs    => 'https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-limits-on-github-hosted-runners-for-an-organization',
		},
	'actions/get-hosted-runners-machine-specs-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/hosted-runners/machine-sizes',
		stub    => true,
		summary => 'Get GitHub-hosted runners machine specs for an organization',
		docs    => 'https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-github-hosted-runners-machine-specs-for-an-organization',
		},
	'actions/get-hosted-runners-partner-images-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/hosted-runners/images/partner',
		stub    => true,
		summary => 'Get partner images for GitHub-hosted runners in an organization',
		docs    => 'https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-partner-images-for-github-hosted-runners-in-an-organization',
		},
	'actions/get-hosted-runners-platforms-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/hosted-runners/platforms',
		stub    => true,
		summary => 'Get platforms for GitHub-hosted runners in an organization',
		docs    => 'https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-platforms-for-github-hosted-runners-in-an-organization',
		},
	'actions/get-job-for-workflow-run' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/jobs/{job_id}',
		stub    => true,
		summary => 'Get a job for a workflow run',
		docs    => 'https://docs.github.com/rest/actions/workflow-jobs?apiVersion=2026-03-10#get-a-job-for-a-workflow-run',
		},
	'actions/get-org-actions-policies' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/policies',
		stub    => true,
		summary => 'List organization Actions policies',
		docs    => 'https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#list-organization-actions-policies',
		},
	'actions/get-org-actions-policy' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/policies/{policy_id}',
		stub    => true,
		summary => 'Get an organization Actions policy',
		docs    => 'https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#get-an-organization-actions-policy',
		},
	'actions/get-org-public-key' => {
		method      => 'GET',
		path        => '/orgs/{org}/actions/secrets/public-key',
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
		docs        => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#get-an-organization-public-key',
		},
	'actions/get-org-secret' => {
		method      => 'GET',
		path        => '/orgs/{org}/actions/secrets/{secret_name}',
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
		docs        => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#get-an-organization-secret',
		},
	'actions/get-org-variable' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/variables/{name}',
		stub    => true,
		summary => 'Get an organization variable',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#get-an-organization-variable',
		},
	'actions/get-pending-deployments-for-run' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}/pending_deployments',
		stub    => true,
		summary => 'Get pending deployments for a workflow run',
		docs    => 'https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#get-pending-deployments-for-a-workflow-run',
		},
	'actions/get-private-repo-fork-pr-workflows-settings-organization' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/permissions/fork-pr-workflows-private-repos',
		stub    => true,
		summary => 'Get private repo fork PR workflow settings for an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-private-repo-fork-pr-workflow-settings-for-an-organization',
		},
	'actions/get-private-repo-fork-pr-workflows-settings-repository' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/permissions/fork-pr-workflows-private-repos',
		stub    => true,
		summary => 'Get private repo fork PR workflow settings for a repository',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-private-repo-fork-pr-workflow-settings-for-a-repository',
		},
	'actions/get-repo-actions-policies' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/policies',
		stub    => true,
		summary => 'List repository Actions policies',
		docs    => 'https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#list-repository-actions-policies',
		},
	'actions/get-repo-actions-policy' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/policies/{policy_id}',
		stub    => true,
		summary => 'Get a repository Actions policy',
		docs    => 'https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#get-a-repository-actions-policy',
		},
	'actions/get-repo-public-key' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/actions/secrets/public-key',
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
		docs        => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#get-a-repository-public-key',
		},
	'actions/get-repo-secret' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/actions/secrets/{secret_name}',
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
		docs        => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#get-a-repository-secret',
		},
	'actions/get-repo-variable' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/variables/{name}',
		stub    => true,
		summary => 'Get a repository variable',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#get-a-repository-variable',
		},
	'actions/get-reviews-for-run' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}/approvals',
		stub    => true,
		summary => 'Get the review history for a workflow run',
		docs    => 'https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#get-the-review-history-for-a-workflow-run',
		},
	'actions/get-runner-version-deprecation-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/runners/deprecations/{version}',
		stub    => true,
		summary => 'Get runner version end-of-life schedule for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#get-runner-version-end-of-life-schedule-for-an-organization',
		},
	'actions/get-runner-version-deprecation-for-repo' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/runners/deprecations/{version}',
		stub    => true,
		summary => 'Get runner version end-of-life schedule for a repository',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#get-runner-version-end-of-life-schedule-for-a-repository',
		},
	'actions/get-self-hosted-runner-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/runners/{runner_id}',
		stub    => true,
		summary => 'Get a self-hosted runner for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#get-a-self-hosted-runner-for-an-organization',
		},
	'actions/get-self-hosted-runner-for-repo' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/runners/{runner_id}',
		stub    => true,
		summary => 'Get a self-hosted runner for a repository',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#get-a-self-hosted-runner-for-a-repository',
		},
	'actions/get-self-hosted-runner-group-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/runner-groups/{runner_group_id}',
		stub    => true,
		summary => 'Get a self-hosted runner group for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#get-a-self-hosted-runner-group-for-an-organization',
		},
	'actions/get-self-hosted-runners-permissions-organization' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/permissions/self-hosted-runners',
		stub    => true,
		summary => 'Get self-hosted runners settings for an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-self-hosted-runners-settings-for-an-organization',
		},
	'actions/get-workflow' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/workflows/{workflow_id}',
		stub    => true,
		summary => 'Get a workflow',
		docs    => 'https://docs.github.com/rest/actions/workflows?apiVersion=2026-03-10#get-a-workflow',
		},
	'actions/get-workflow-access-to-repository' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/permissions/access',
		stub    => true,
		summary => 'Get the level of access for workflows outside of the repository',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-the-level-of-access-for-workflows-outside-of-the-repository',
		},
	'actions/get-workflow-run' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}',
		stub    => true,
		summary => 'Get a workflow run',
		docs    => 'https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#get-a-workflow-run',
		},
	'actions/get-workflow-run-attempt' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}',
		stub    => true,
		summary => 'Get a workflow run attempt',
		docs    => 'https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#get-a-workflow-run-attempt',
		},
	'actions/get-workflow-run-usage' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}/timing',
		stub    => true,
		summary => 'Get workflow run usage',
		docs    => 'https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#get-workflow-run-usage',
		},
	'actions/get-workflow-usage' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/workflows/{workflow_id}/timing',
		stub    => true,
		summary => 'Get workflow usage',
		docs    => 'https://docs.github.com/rest/actions/workflows?apiVersion=2026-03-10#get-workflow-usage',
		},
	'actions/list-artifacts-for-repo' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/artifacts',
		stub    => true,
		summary => 'List artifacts for a repository',
		docs    => 'https://docs.github.com/rest/actions/artifacts?apiVersion=2026-03-10#list-artifacts-for-a-repository',
		},
	'actions/list-concurrency-groups-for-repository' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/concurrency_groups',
		stub    => true,
		summary => 'List concurrency groups for a repository',
		docs    => 'https://docs.github.com/rest/actions/concurrency-groups?apiVersion=2026-03-10#list-concurrency-groups-for-a-repository',
		},
	'actions/list-concurrency-groups-for-workflow-run' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}/concurrency_groups',
		stub    => true,
		summary => 'List concurrency groups for a workflow run',
		docs    => 'https://docs.github.com/rest/actions/concurrency-groups?apiVersion=2026-03-10#list-concurrency-groups-for-a-workflow-run',
		},
	'actions/list-custom-image-versions-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions',
		stub    => true,
		summary => 'List image versions of a custom image for an organization',
		docs    => 'https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#list-image-versions-of-a-custom-image-for-an-organization',
		},
	'actions/list-custom-images-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/hosted-runners/images/custom',
		stub    => true,
		summary => 'List custom images for an organization',
		docs    => 'https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#list-custom-images-for-an-organization',
		},
	'actions/list-environment-secrets' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/environments/{environment_name}/secrets',
		parameters  => [
			{ name => 'owner',            in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',             in => 'path',  type => 'string',  required => true  },
			{ name => 'environment_name', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',         in => 'query', type => 'integer', required => false },
			{ name => 'page',             in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'secrets',
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Secret',
		scopes      => [ 'repo' ],
		summary     => 'List environment secrets',
		docs        => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#list-environment-secrets',
		},
	'actions/list-environment-variables' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/environments/{environment_name}/variables',
		stub    => true,
		summary => 'List environment variables',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#list-environment-variables',
		},
	'actions/list-github-hosted-runners-in-group-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/runner-groups/{runner_group_id}/hosted-runners',
		stub    => true,
		summary => 'List GitHub-hosted runners in a group for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#list-github-hosted-runners-in-a-group-for-an-organization',
		},
	'actions/list-hosted-runners-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/hosted-runners',
		stub    => true,
		summary => 'List GitHub-hosted runners for an organization',
		docs    => 'https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#list-github-hosted-runners-for-an-organization',
		},
	'actions/list-jobs-for-workflow-run' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}/jobs',
		stub    => true,
		summary => 'List jobs for a workflow run',
		docs    => 'https://docs.github.com/rest/actions/workflow-jobs?apiVersion=2026-03-10#list-jobs-for-a-workflow-run',
		},
	'actions/list-jobs-for-workflow-run-attempt' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}/jobs',
		stub    => true,
		summary => 'List jobs for a workflow run attempt',
		docs    => 'https://docs.github.com/rest/actions/workflow-jobs?apiVersion=2026-03-10#list-jobs-for-a-workflow-run-attempt',
		},
	'actions/list-labels-for-self-hosted-runner-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/runners/{runner_id}/labels',
		stub    => true,
		summary => 'List labels for a self-hosted runner for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#list-labels-for-a-self-hosted-runner-for-an-organization',
		},
	'actions/list-labels-for-self-hosted-runner-for-repo' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/runners/{runner_id}/labels',
		stub    => true,
		summary => 'List labels for a self-hosted runner for a repository',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#list-labels-for-a-self-hosted-runner-for-a-repository',
		},
	'actions/list-org-secrets' => {
		method      => 'GET',
		path        => '/orgs/{org}/actions/secrets',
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
		docs        => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#list-organization-secrets',
		},
	'actions/list-org-variables' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/variables',
		stub    => true,
		summary => 'List organization variables',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#list-organization-variables',
		},
	'actions/list-repo-access-to-self-hosted-runner-group-in-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/runner-groups/{runner_group_id}/repositories',
		stub    => true,
		summary => 'List repository access to a self-hosted runner group in an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#list-repository-access-to-a-self-hosted-runner-group-in-an-organization',
		},
	'actions/list-repo-organization-secrets' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/actions/organization-secrets',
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
		summary     => 'List repository organization secrets',
		docs        => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#list-repository-organization-secrets',
		},
	'actions/list-repo-organization-variables' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/organization-variables',
		stub    => true,
		summary => 'List repository organization variables',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#list-repository-organization-variables',
		},
	'actions/list-repo-secrets' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/actions/secrets',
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
		docs        => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#list-repository-secrets',
		},
	'actions/list-repo-variables' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/variables',
		stub    => true,
		summary => 'List repository variables',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#list-repository-variables',
		},
	'actions/list-repo-workflows' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/workflows',
		stub    => true,
		summary => 'List repository workflows',
		docs    => 'https://docs.github.com/rest/actions/workflows?apiVersion=2026-03-10#list-repository-workflows',
		},
	'actions/list-runner-applications-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/runners/downloads',
		stub    => true,
		summary => 'List runner applications for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#list-runner-applications-for-an-organization',
		},
	'actions/list-runner-applications-for-repo' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/runners/downloads',
		stub    => true,
		summary => 'List runner applications for a repository',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#list-runner-applications-for-a-repository',
		},
	'actions/list-selected-repos-for-org-secret' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/secrets/{secret_name}/repositories',
		stub    => true,
		summary => 'List selected repositories for an organization secret',
		docs    => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#list-selected-repositories-for-an-organization-secret',
		},
	'actions/list-selected-repos-for-org-variable' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/variables/{name}/repositories',
		stub    => true,
		summary => 'List selected repositories for an organization variable',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#list-selected-repositories-for-an-organization-variable',
		},
	'actions/list-selected-repositories-enabled-github-actions-organization' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/permissions/repositories',
		stub    => true,
		summary => 'List selected repositories enabled for GitHub Actions in an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#list-selected-repositories-enabled-for-github-actions-in-an-organization',
		},
	'actions/list-selected-repositories-self-hosted-runners-organization' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/permissions/self-hosted-runners/repositories',
		stub    => true,
		summary => 'List repositories allowed to use self-hosted runners in an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#list-repositories-allowed-to-use-self-hosted-runners-in-an-organization',
		},
	'actions/list-self-hosted-runner-groups-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/runner-groups',
		stub    => true,
		summary => 'List self-hosted runner groups for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#list-self-hosted-runner-groups-for-an-organization',
		},
	'actions/list-self-hosted-runners-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/runners',
		stub    => true,
		summary => 'List self-hosted runners for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#list-self-hosted-runners-for-an-organization',
		},
	'actions/list-self-hosted-runners-for-repo' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/runners',
		stub    => true,
		summary => 'List self-hosted runners for a repository',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#list-self-hosted-runners-for-a-repository',
		},
	'actions/list-self-hosted-runners-in-group-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/runner-groups/{runner_group_id}/runners',
		stub    => true,
		summary => 'List self-hosted runners in a group for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#list-self-hosted-runners-in-a-group-for-an-organization',
		},
	'actions/list-workflow-run-artifacts' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}/artifacts',
		stub    => true,
		summary => 'List workflow run artifacts',
		docs    => 'https://docs.github.com/rest/actions/artifacts?apiVersion=2026-03-10#list-workflow-run-artifacts',
		},
	'actions/list-workflow-runs' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/workflows/{workflow_id}/runs',
		stub    => true,
		summary => 'List workflow runs for a workflow',
		docs    => 'https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#list-workflow-runs-for-a-workflow',
		},
	'actions/list-workflow-runs-for-repo' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/actions/runs',
		stub    => true,
		summary => 'List workflow runs for a repository',
		docs    => 'https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#list-workflow-runs-for-a-repository',
		},
	'actions/re-run-job-for-workflow-run' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/actions/jobs/{job_id}/rerun',
		stub    => true,
		summary => 'Re-run a job from a workflow run',
		docs    => 'https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#re-run-a-job-from-a-workflow-run',
		},
	'actions/re-run-workflow' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}/rerun',
		stub    => true,
		summary => 'Re-run a workflow',
		docs    => 'https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#re-run-a-workflow',
		},
	'actions/re-run-workflow-failed-jobs' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}/rerun-failed-jobs',
		stub    => true,
		summary => 'Re-run failed jobs from a workflow run',
		docs    => 'https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#re-run-failed-jobs-from-a-workflow-run',
		},
	'actions/remove-all-custom-labels-from-self-hosted-runner-for-org' => {
		method  => 'DELETE',
		path    => '/orgs/{org}/actions/runners/{runner_id}/labels',
		stub    => true,
		summary => 'Remove all custom labels from a self-hosted runner for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#remove-all-custom-labels-from-a-self-hosted-runner-for-an-organization',
		},
	'actions/remove-all-custom-labels-from-self-hosted-runner-for-repo' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/actions/runners/{runner_id}/labels',
		stub    => true,
		summary => 'Remove all custom labels from a self-hosted runner for a repository',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#remove-all-custom-labels-from-a-self-hosted-runner-for-a-repository',
		},
	'actions/remove-custom-label-from-self-hosted-runner-for-org' => {
		method  => 'DELETE',
		path    => '/orgs/{org}/actions/runners/{runner_id}/labels/{name}',
		stub    => true,
		summary => 'Remove a custom label from a self-hosted runner for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#remove-a-custom-label-from-a-self-hosted-runner-for-an-organization',
		},
	'actions/remove-custom-label-from-self-hosted-runner-for-repo' => {
		method  => 'DELETE',
		path    => '/repos/{owner}/{repo}/actions/runners/{runner_id}/labels/{name}',
		stub    => true,
		summary => 'Remove a custom label from a self-hosted runner for a repository',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#remove-a-custom-label-from-a-self-hosted-runner-for-a-repository',
		},
	'actions/remove-repo-access-to-self-hosted-runner-group-in-org' => {
		method  => 'DELETE',
		path    => '/orgs/{org}/actions/runner-groups/{runner_group_id}/repositories/{repository_id}',
		stub    => true,
		summary => 'Remove repository access to a self-hosted runner group in an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#remove-repository-access-to-a-self-hosted-runner-group-in-an-organization',
		},
	'actions/remove-selected-repo-from-org-secret' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/actions/secrets/{secret_name}/repositories/{repository_id}',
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
		docs        => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#remove-selected-repository-from-an-organization-secret',
		},
	'actions/remove-selected-repo-from-org-variable' => {
		method  => 'DELETE',
		path    => '/orgs/{org}/actions/variables/{name}/repositories/{repository_id}',
		stub    => true,
		summary => 'Remove selected repository from an organization variable',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#remove-selected-repository-from-an-organization-variable',
		},
	'actions/remove-self-hosted-runner-from-group-for-org' => {
		method  => 'DELETE',
		path    => '/orgs/{org}/actions/runner-groups/{runner_group_id}/runners/{runner_id}',
		stub    => true,
		summary => 'Remove a self-hosted runner from a group for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#remove-a-self-hosted-runner-from-a-group-for-an-organization',
		},
	'actions/review-custom-gates-for-run' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}/deployment_protection_rule',
		stub    => true,
		summary => 'Review custom deployment protection rules for a workflow run',
		docs    => 'https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#review-custom-deployment-protection-rules-for-a-workflow-run',
		},
	'actions/review-pending-deployments-for-run' => {
		method  => 'POST',
		path    => '/repos/{owner}/{repo}/actions/runs/{run_id}/pending_deployments',
		stub    => true,
		summary => 'Review pending deployments for a workflow run',
		docs    => 'https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#review-pending-deployments-for-a-workflow-run',
		},
	'actions/set-actions-cache-retention-limit-for-enterprise' => {
		method  => 'PUT',
		path    => '/enterprises/{enterprise}/actions/cache/retention-limit',
		stub    => true,
		summary => 'Set GitHub Actions cache retention limit for an enterprise',
		docs    => 'https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#set-github-actions-cache-retention-limit-for-an-enterprise',
		},
	'actions/set-actions-cache-retention-limit-for-organization' => {
		method  => 'PUT',
		path    => '/organizations/{org}/actions/cache/retention-limit',
		stub    => true,
		summary => 'Set GitHub Actions cache retention limit for an organization',
		docs    => 'https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#set-github-actions-cache-retention-limit-for-an-organization',
		},
	'actions/set-actions-cache-retention-limit-for-repository' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/actions/cache/retention-limit',
		stub    => true,
		summary => 'Set GitHub Actions cache retention limit for a repository',
		docs    => 'https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#set-github-actions-cache-retention-limit-for-a-repository',
		},
	'actions/set-actions-cache-storage-limit-for-enterprise' => {
		method  => 'PUT',
		path    => '/enterprises/{enterprise}/actions/cache/storage-limit',
		stub    => true,
		summary => 'Set GitHub Actions cache storage limit for an enterprise',
		docs    => 'https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#set-github-actions-cache-storage-limit-for-an-enterprise',
		},
	'actions/set-actions-cache-storage-limit-for-organization' => {
		method  => 'PUT',
		path    => '/organizations/{org}/actions/cache/storage-limit',
		stub    => true,
		summary => 'Set GitHub Actions cache storage limit for an organization',
		docs    => 'https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#set-github-actions-cache-storage-limit-for-an-organization',
		},
	'actions/set-actions-cache-storage-limit-for-repository' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/actions/cache/storage-limit',
		stub    => true,
		summary => 'Set GitHub Actions cache storage limit for a repository',
		docs    => 'https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#set-github-actions-cache-storage-limit-for-a-repository',
		},
	'actions/set-allowed-actions-organization' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/permissions/selected-actions',
		stub    => true,
		summary => 'Set allowed actions and reusable workflows for an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-allowed-actions-and-reusable-workflows-for-an-organization',
		},
	'actions/set-allowed-actions-repository' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/actions/permissions/selected-actions',
		stub    => true,
		summary => 'Set allowed actions and reusable workflows for a repository',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-allowed-actions-and-reusable-workflows-for-a-repository',
		},
	'actions/set-artifact-and-log-retention-settings-organization' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/permissions/artifact-and-log-retention',
		stub    => true,
		summary => 'Set artifact and log retention settings for an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-artifact-and-log-retention-settings-for-an-organization',
		},
	'actions/set-artifact-and-log-retention-settings-repository' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/actions/permissions/artifact-and-log-retention',
		stub    => true,
		summary => 'Set artifact and log retention settings for a repository',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-artifact-and-log-retention-settings-for-a-repository',
		},
	'actions/set-custom-labels-for-self-hosted-runner-for-org' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/runners/{runner_id}/labels',
		stub    => true,
		summary => 'Set custom labels for a self-hosted runner for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#set-custom-labels-for-a-self-hosted-runner-for-an-organization',
		},
	'actions/set-custom-labels-for-self-hosted-runner-for-repo' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/actions/runners/{runner_id}/labels',
		stub    => true,
		summary => 'Set custom labels for a self-hosted runner for a repository',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#set-custom-labels-for-a-self-hosted-runner-for-a-repository',
		},
	'actions/set-custom-oidc-sub-claim-for-repo' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/actions/oidc/customization/sub',
		stub    => true,
		summary => 'Set the customization template for an OIDC subject claim for a repository',
		docs    => 'https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#set-the-customization-template-for-an-oidc-subject-claim-for-a-repository',
		},
	'actions/set-fork-pr-contributor-approval-permissions-organization' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/permissions/fork-pr-contributor-approval',
		stub    => true,
		summary => 'Set fork PR contributor approval permissions for an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-fork-pr-contributor-approval-permissions-for-an-organization',
		},
	'actions/set-fork-pr-contributor-approval-permissions-repository' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/actions/permissions/fork-pr-contributor-approval',
		stub    => true,
		summary => 'Set fork PR contributor approval permissions for a repository',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-fork-pr-contributor-approval-permissions-for-a-repository',
		},
	'actions/set-github-actions-default-workflow-permissions-organization' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/permissions/workflow',
		stub    => true,
		summary => 'Set default workflow permissions for an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-default-workflow-permissions-for-an-organization',
		},
	'actions/set-github-actions-default-workflow-permissions-repository' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/actions/permissions/workflow',
		stub    => true,
		summary => 'Set default workflow permissions for a repository',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-default-workflow-permissions-for-a-repository',
		},
	'actions/set-github-actions-permissions-organization' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/permissions',
		stub    => true,
		summary => 'Set GitHub Actions permissions for an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-github-actions-permissions-for-an-organization',
		},
	'actions/set-github-actions-permissions-repository' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/actions/permissions',
		stub    => true,
		summary => 'Set GitHub Actions permissions for a repository',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-github-actions-permissions-for-a-repository',
		},
	'actions/set-private-repo-fork-pr-workflows-settings-organization' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/permissions/fork-pr-workflows-private-repos',
		stub    => true,
		summary => 'Set private repo fork PR workflow settings for an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-private-repo-fork-pr-workflow-settings-for-an-organization',
		},
	'actions/set-private-repo-fork-pr-workflows-settings-repository' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/actions/permissions/fork-pr-workflows-private-repos',
		stub    => true,
		summary => 'Set private repo fork PR workflow settings for a repository',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-private-repo-fork-pr-workflow-settings-for-a-repository',
		},
	'actions/set-repo-access-to-self-hosted-runner-group-in-org' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/runner-groups/{runner_group_id}/repositories',
		stub    => true,
		summary => 'Set repository access for a self-hosted runner group in an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#set-repository-access-for-a-self-hosted-runner-group-in-an-organization',
		},
	'actions/set-selected-repos-for-org-secret' => {
		method      => 'PUT',
		path        => '/orgs/{org}/actions/secrets/{secret_name}/repositories',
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
		docs        => 'https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#set-selected-repositories-for-an-organization-secret',
		},
	'actions/set-selected-repos-for-org-variable' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/variables/{name}/repositories',
		stub    => true,
		summary => 'Set selected repositories for an organization variable',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#set-selected-repositories-for-an-organization-variable',
		},
	'actions/set-selected-repositories-enabled-github-actions-organization' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/permissions/repositories',
		stub    => true,
		summary => 'Set selected repositories enabled for GitHub Actions in an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-selected-repositories-enabled-for-github-actions-in-an-organization',
		},
	'actions/set-selected-repositories-self-hosted-runners-organization' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/permissions/self-hosted-runners/repositories',
		stub    => true,
		summary => 'Set repositories allowed to use self-hosted runners in an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-repositories-allowed-to-use-self-hosted-runners-in-an-organization',
		},
	'actions/set-self-hosted-runners-in-group-for-org' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/runner-groups/{runner_group_id}/runners',
		stub    => true,
		summary => 'Set self-hosted runners in a group for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#set-self-hosted-runners-in-a-group-for-an-organization',
		},
	'actions/set-self-hosted-runners-permissions-organization' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/permissions/self-hosted-runners',
		stub    => true,
		summary => 'Set self-hosted runners settings for an organization',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-self-hosted-runners-settings-for-an-organization',
		},
	'actions/set-workflow-access-to-repository' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/actions/permissions/access',
		stub    => true,
		summary => 'Set the level of access for workflows outside of the repository',
		docs    => 'https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-the-level-of-access-for-workflows-outside-of-the-repository',
		},
	'actions/update-environment-variable' => {
		method  => 'PATCH',
		path    => '/repos/{owner}/{repo}/environments/{environment_name}/variables/{name}',
		stub    => true,
		summary => 'Update an environment variable',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#update-an-environment-variable',
		},
	'actions/update-hosted-runner-for-org' => {
		method  => 'PATCH',
		path    => '/orgs/{org}/actions/hosted-runners/{hosted_runner_id}',
		stub    => true,
		summary => 'Update a GitHub-hosted runner for an organization',
		docs    => 'https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#update-a-github-hosted-runner-for-an-organization',
		},
	'actions/update-org-actions-policy' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/policies/{policy_id}',
		stub    => true,
		summary => 'Update an organization Actions policy',
		docs    => 'https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#update-an-organization-actions-policy',
		},
	'actions/update-org-variable' => {
		method  => 'PATCH',
		path    => '/orgs/{org}/actions/variables/{name}',
		stub    => true,
		summary => 'Update an organization variable',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#update-an-organization-variable',
		},
	'actions/update-repo-actions-policy' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/actions/policies/{policy_id}',
		stub    => true,
		summary => 'Update a repository Actions policy',
		docs    => 'https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#update-a-repository-actions-policy',
		},
	'actions/update-repo-variable' => {
		method  => 'PATCH',
		path    => '/repos/{owner}/{repo}/actions/variables/{name}',
		stub    => true,
		summary => 'Update a repository variable',
		docs    => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#update-a-repository-variable',
		},
	'actions/update-self-hosted-runner-group-for-org' => {
		method  => 'PATCH',
		path    => '/orgs/{org}/actions/runner-groups/{runner_group_id}',
		stub    => true,
		summary => 'Update a self-hosted runner group for an organization',
		docs    => 'https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#update-a-self-hosted-runner-group-for-an-organization',
		},
	'oidc/create-oidc-custom-property-inclusion-for-enterprise' => {
		method  => 'POST',
		path    => '/enterprises/{enterprise}/actions/oidc/customization/properties/repo',
		stub    => true,
		summary => 'Create an OIDC custom property inclusion for an enterprise',
		docs    => 'https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#create-an-oidc-custom-property-inclusion-for-an-enterprise',
		},
	'oidc/create-oidc-custom-property-inclusion-for-org' => {
		method  => 'POST',
		path    => '/orgs/{org}/actions/oidc/customization/properties/repo',
		stub    => true,
		summary => 'Create an OIDC custom property inclusion for an organization',
		docs    => 'https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#create-an-oidc-custom-property-inclusion-for-an-organization',
		},
	'oidc/delete-oidc-custom-property-inclusion-for-enterprise' => {
		method  => 'DELETE',
		path    => '/enterprises/{enterprise}/actions/oidc/customization/properties/repo/{custom_property_name}',
		stub    => true,
		summary => 'Delete an OIDC custom property inclusion for an enterprise',
		docs    => 'https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#delete-an-oidc-custom-property-inclusion-for-an-enterprise',
		},
	'oidc/delete-oidc-custom-property-inclusion-for-org' => {
		method  => 'DELETE',
		path    => '/orgs/{org}/actions/oidc/customization/properties/repo/{custom_property_name}',
		stub    => true,
		summary => 'Delete an OIDC custom property inclusion for an organization',
		docs    => 'https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#delete-an-oidc-custom-property-inclusion-for-an-organization',
		},
	'oidc/get-oidc-custom-sub-template-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/oidc/customization/sub',
		stub    => true,
		summary => 'Get the customization template for an OIDC subject claim for an organization',
		docs    => 'https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#get-the-customization-template-for-an-oidc-subject-claim-for-an-organization',
		},
	'oidc/list-oidc-custom-property-inclusions-for-enterprise' => {
		method  => 'GET',
		path    => '/enterprises/{enterprise}/actions/oidc/customization/properties/repo',
		stub    => true,
		summary => 'List OIDC custom property inclusions for an enterprise',
		docs    => 'https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#list-oidc-custom-property-inclusions-for-an-enterprise',
		},
	'oidc/list-oidc-custom-property-inclusions-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/actions/oidc/customization/properties/repo',
		stub    => true,
		summary => 'List OIDC custom property inclusions for an organization',
		docs    => 'https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#list-oidc-custom-property-inclusions-for-an-organization',
		},
	'oidc/update-oidc-custom-sub-template-for-org' => {
		method  => 'PUT',
		path    => '/orgs/{org}/actions/oidc/customization/sub',
		stub    => true,
		summary => 'Set the customization template for an OIDC subject claim for an organization',
		docs    => 'https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#set-the-customization-template-for-an-oidc-subject-claim-for-an-organization',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Actions - the GitHub Actions operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Actions;

	my $endpoint = Ghojo::Plumbing::Actions->endpoints->{'actions/get-repo-secret'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /repos/{owner}/{repo}/actions/secrets/{secret_name}

=head1 DESCRIPTION

This is the table of operations in GitHub's C<actions> category. Most
of their C<operationId>s start with C<actions/>, but the eight OpenID
Connect operations for organizations and enterprises start with
C<oidc/>.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</repos/{owner}/{repo}/actions/secrets>.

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

=item * actions/add-custom-labels-to-self-hosted-runner-for-org

C<POST /orgs/{org}/actions/runners/{runner_id}/labels>. Add custom labels to a self-hosted runner for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#add-custom-labels-to-a-self-hosted-runner-for-an-organization>

=item * actions/add-custom-labels-to-self-hosted-runner-for-repo

C<POST /repos/{owner}/{repo}/actions/runners/{runner_id}/labels>. Add custom labels to a self-hosted runner for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#add-custom-labels-to-a-self-hosted-runner-for-a-repository>

=item * actions/add-repo-access-to-self-hosted-runner-group-in-org

C<PUT /orgs/{org}/actions/runner-groups/{runner_group_id}/repositories/{repository_id}>. Add repository access to a self-hosted runner group in an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#add-repository-access-to-a-self-hosted-runner-group-in-an-organization>

=item * actions/add-selected-repo-to-org-secret

C<PUT /orgs/{org}/actions/secrets/{secret_name}/repositories/{repository_id}>.
Add selected repository to an organization secret. It returns nothing.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#add-selected-repository-to-an-organization-secret>

=item * actions/add-selected-repo-to-org-variable

C<PUT /orgs/{org}/actions/variables/{name}/repositories/{repository_id}>. Add selected repository to an organization variable. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#add-selected-repository-to-an-organization-variable>

=item * actions/add-self-hosted-runner-to-group-for-org

C<PUT /orgs/{org}/actions/runner-groups/{runner_group_id}/runners/{runner_id}>. Add a self-hosted runner to a group for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#add-a-self-hosted-runner-to-a-group-for-an-organization>

=item * actions/approve-workflow-run

C<POST /repos/{owner}/{repo}/actions/runs/{run_id}/approve>. Approve a workflow run for a fork pull request. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#approve-a-workflow-run-for-a-fork-pull-request>

=item * actions/cancel-workflow-run

C<POST /repos/{owner}/{repo}/actions/runs/{run_id}/cancel>. Cancel a workflow run. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#cancel-a-workflow-run>

=item * actions/create-environment-variable

C<POST /repos/{owner}/{repo}/environments/{environment_name}/variables>. Create an environment variable. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#create-an-environment-variable>

=item * actions/create-hosted-runner-for-org

C<POST /orgs/{org}/actions/hosted-runners>. Create a GitHub-hosted runner for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#create-a-github-hosted-runner-for-an-organization>

=item * actions/create-or-update-environment-secret

C<PUT /repos/{owner}/{repo}/environments/{environment_name}/secrets/{secret_name}>.
Create or update an environment secret. It returns nothing.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#create-or-update-an-environment-secret>

=item * actions/create-or-update-org-secret

C<PUT /orgs/{org}/actions/secrets/{secret_name}>. Create or update an
organization secret. It returns nothing.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#create-or-update-an-organization-secret>

=item * actions/create-or-update-repo-secret

C<PUT /repos/{owner}/{repo}/actions/secrets/{secret_name}>. Create or
update a repository secret. It returns nothing.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#create-or-update-a-repository-secret>

=item * actions/create-org-actions-policy

C<POST /orgs/{org}/actions/policies>. Create an organization Actions policy. Not implemented yet.

L<https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#create-an-organization-actions-policy>

=item * actions/create-org-variable

C<POST /orgs/{org}/actions/variables>. Create an organization variable. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#create-an-organization-variable>

=item * actions/create-registration-token-for-org

C<POST /orgs/{org}/actions/runners/registration-token>. Create a registration token for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#create-a-registration-token-for-an-organization>

=item * actions/create-registration-token-for-repo

C<POST /repos/{owner}/{repo}/actions/runners/registration-token>. Create a registration token for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#create-a-registration-token-for-a-repository>

=item * actions/create-remove-token-for-org

C<POST /orgs/{org}/actions/runners/remove-token>. Create a remove token for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#create-a-remove-token-for-an-organization>

=item * actions/create-remove-token-for-repo

C<POST /repos/{owner}/{repo}/actions/runners/remove-token>. Create a remove token for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#create-a-remove-token-for-a-repository>

=item * actions/create-repo-actions-policy

C<POST /repos/{owner}/{repo}/actions/policies>. Create a repository Actions policy. Not implemented yet.

L<https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#create-a-repository-actions-policy>

=item * actions/create-repo-variable

C<POST /repos/{owner}/{repo}/actions/variables>. Create a repository variable. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#create-a-repository-variable>

=item * actions/create-self-hosted-runner-group-for-org

C<POST /orgs/{org}/actions/runner-groups>. Create a self-hosted runner group for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#create-a-self-hosted-runner-group-for-an-organization>

=item * actions/create-workflow-dispatch

C<POST /repos/{owner}/{repo}/actions/workflows/{workflow_id}/dispatches>. Create a workflow dispatch event. Not implemented yet.

L<https://docs.github.com/rest/actions/workflows?apiVersion=2026-03-10#create-a-workflow-dispatch-event>

=item * actions/delete-actions-cache-by-id

C<DELETE /repos/{owner}/{repo}/actions/caches/{cache_id}>. Delete a GitHub Actions cache for a repository (using a cache ID). Not implemented yet.

L<https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#delete-a-github-actions-cache-for-a-repository-using-a-cache-id>

=item * actions/delete-actions-cache-by-key

C<DELETE /repos/{owner}/{repo}/actions/caches>. Delete GitHub Actions caches for a repository (using a cache key). Not implemented yet.

L<https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#delete-github-actions-caches-for-a-repository-using-a-cache-key>

=item * actions/delete-artifact

C<DELETE /repos/{owner}/{repo}/actions/artifacts/{artifact_id}>. Delete an artifact. Not implemented yet.

L<https://docs.github.com/rest/actions/artifacts?apiVersion=2026-03-10#delete-an-artifact>

=item * actions/delete-custom-image-from-org

C<DELETE /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}>. Delete a custom image from the organization. Not implemented yet.

L<https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#delete-a-custom-image-from-the-organization>

=item * actions/delete-custom-image-version-from-org

C<DELETE /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions/{version}>. Delete an image version of custom image from the organization. Not implemented yet.

L<https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#delete-an-image-version-of-custom-image-from-the-organization>

=item * actions/delete-environment-secret

C<DELETE /repos/{owner}/{repo}/environments/{environment_name}/secrets/{secret_name}>.
Delete an environment secret. It returns nothing.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#delete-an-environment-secret>

=item * actions/delete-environment-variable

C<DELETE /repos/{owner}/{repo}/environments/{environment_name}/variables/{name}>. Delete an environment variable. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#delete-an-environment-variable>

=item * actions/delete-hosted-runner-for-org

C<DELETE /orgs/{org}/actions/hosted-runners/{hosted_runner_id}>. Delete a GitHub-hosted runner for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#delete-a-github-hosted-runner-for-an-organization>

=item * actions/delete-org-actions-policy

C<DELETE /orgs/{org}/actions/policies/{policy_id}>. Delete an organization Actions policy. Not implemented yet.

L<https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#delete-an-organization-actions-policy>

=item * actions/delete-org-secret

C<DELETE /orgs/{org}/actions/secrets/{secret_name}>. Delete an
organization secret. It returns nothing.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#delete-an-organization-secret>

=item * actions/delete-org-variable

C<DELETE /orgs/{org}/actions/variables/{name}>. Delete an organization variable. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#delete-an-organization-variable>

=item * actions/delete-repo-actions-policy

C<DELETE /repos/{owner}/{repo}/actions/policies/{policy_id}>. Delete a repository Actions policy. Not implemented yet.

L<https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#delete-a-repository-actions-policy>

=item * actions/delete-repo-secret

C<DELETE /repos/{owner}/{repo}/actions/secrets/{secret_name}>. Delete a
repository secret. It returns nothing.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#delete-a-repository-secret>

=item * actions/delete-repo-variable

C<DELETE /repos/{owner}/{repo}/actions/variables/{name}>. Delete a repository variable. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#delete-a-repository-variable>

=item * actions/delete-self-hosted-runner-from-org

C<DELETE /orgs/{org}/actions/runners/{runner_id}>. Delete a self-hosted runner from an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#delete-a-self-hosted-runner-from-an-organization>

=item * actions/delete-self-hosted-runner-from-repo

C<DELETE /repos/{owner}/{repo}/actions/runners/{runner_id}>. Delete a self-hosted runner from a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#delete-a-self-hosted-runner-from-a-repository>

=item * actions/delete-self-hosted-runner-group-from-org

C<DELETE /orgs/{org}/actions/runner-groups/{runner_group_id}>. Delete a self-hosted runner group from an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#delete-a-self-hosted-runner-group-from-an-organization>

=item * actions/delete-workflow-run

C<DELETE /repos/{owner}/{repo}/actions/runs/{run_id}>. Delete a workflow run. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#delete-a-workflow-run>

=item * actions/delete-workflow-run-logs

C<DELETE /repos/{owner}/{repo}/actions/runs/{run_id}/logs>. Delete workflow run logs. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#delete-workflow-run-logs>

=item * actions/disable-selected-repository-github-actions-organization

C<DELETE /orgs/{org}/actions/permissions/repositories/{repository_id}>. Disable a selected repository for GitHub Actions in an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#disable-a-selected-repository-for-github-actions-in-an-organization>

=item * actions/disable-selected-repository-self-hosted-runners-organization

C<DELETE /orgs/{org}/actions/permissions/self-hosted-runners/repositories/{repository_id}>. Remove a repository from the list of repositories allowed to use self-hosted runners in an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#remove-a-repository-from-the-list-of-repositories-allowed-to-use-self-hosted-runners-in-an-organization>

=item * actions/disable-workflow

C<PUT /repos/{owner}/{repo}/actions/workflows/{workflow_id}/disable>. Disable a workflow. Not implemented yet.

L<https://docs.github.com/rest/actions/workflows?apiVersion=2026-03-10#disable-a-workflow>

=item * actions/download-artifact

C<GET /repos/{owner}/{repo}/actions/artifacts/{artifact_id}/{archive_format}>. Download an artifact. Not implemented yet.

L<https://docs.github.com/rest/actions/artifacts?apiVersion=2026-03-10#download-an-artifact>

=item * actions/download-job-logs-for-workflow-run

C<GET /repos/{owner}/{repo}/actions/jobs/{job_id}/logs>. Download job logs for a workflow run. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-jobs?apiVersion=2026-03-10#download-job-logs-for-a-workflow-run>

=item * actions/download-step-logs-for-workflow-run-job

C<GET /repos/{owner}/{repo}/actions/jobs/{job_id}/steps/{step_number}/logs>. Download step logs for a workflow run job. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-jobs?apiVersion=2026-03-10#download-step-logs-for-a-workflow-run-job>

=item * actions/download-workflow-run-attempt-logs

C<GET /repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}/logs>. Download workflow run attempt logs. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#download-workflow-run-attempt-logs>

=item * actions/download-workflow-run-logs

C<GET /repos/{owner}/{repo}/actions/runs/{run_id}/logs>. Download workflow run logs. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#download-workflow-run-logs>

=item * actions/enable-selected-repository-github-actions-organization

C<PUT /orgs/{org}/actions/permissions/repositories/{repository_id}>. Enable a selected repository for GitHub Actions in an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#enable-a-selected-repository-for-github-actions-in-an-organization>

=item * actions/enable-selected-repository-self-hosted-runners-organization

C<PUT /orgs/{org}/actions/permissions/self-hosted-runners/repositories/{repository_id}>. Add a repository to the list of repositories allowed to use self-hosted runners in an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#add-a-repository-to-the-list-of-repositories-allowed-to-use-self-hosted-runners-in-an-organization>

=item * actions/enable-workflow

C<PUT /repos/{owner}/{repo}/actions/workflows/{workflow_id}/enable>. Enable a workflow. Not implemented yet.

L<https://docs.github.com/rest/actions/workflows?apiVersion=2026-03-10#enable-a-workflow>

=item * actions/force-cancel-workflow-run

C<POST /repos/{owner}/{repo}/actions/runs/{run_id}/force-cancel>. Force cancel a workflow run. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#force-cancel-a-workflow-run>

=item * actions/generate-runner-jitconfig-for-org

C<POST /orgs/{org}/actions/runners/generate-jitconfig>. Create configuration for a just-in-time runner for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#create-configuration-for-a-just-in-time-runner-for-an-organization>

=item * actions/generate-runner-jitconfig-for-repo

C<POST /repos/{owner}/{repo}/actions/runners/generate-jitconfig>. Create configuration for a just-in-time runner for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#create-configuration-for-a-just-in-time-runner-for-a-repository>

=item * actions/get-actions-cache-list

C<GET /repos/{owner}/{repo}/actions/caches>. List GitHub Actions caches for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#list-github-actions-caches-for-a-repository>

=item * actions/get-actions-cache-retention-limit-for-enterprise

C<GET /enterprises/{enterprise}/actions/cache/retention-limit>. Get GitHub Actions cache retention limit for an enterprise. Not implemented yet.

L<https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-retention-limit-for-an-enterprise>

=item * actions/get-actions-cache-retention-limit-for-organization

C<GET /organizations/{org}/actions/cache/retention-limit>. Get GitHub Actions cache retention limit for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-retention-limit-for-an-organization>

=item * actions/get-actions-cache-retention-limit-for-repository

C<GET /repos/{owner}/{repo}/actions/cache/retention-limit>. Get GitHub Actions cache retention limit for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-retention-limit-for-a-repository>

=item * actions/get-actions-cache-storage-limit-for-enterprise

C<GET /enterprises/{enterprise}/actions/cache/storage-limit>. Get GitHub Actions cache storage limit for an enterprise. Not implemented yet.

L<https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-storage-limit-for-an-enterprise>

=item * actions/get-actions-cache-storage-limit-for-organization

C<GET /organizations/{org}/actions/cache/storage-limit>. Get GitHub Actions cache storage limit for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-storage-limit-for-an-organization>

=item * actions/get-actions-cache-storage-limit-for-repository

C<GET /repos/{owner}/{repo}/actions/cache/storage-limit>. Get GitHub Actions cache storage limit for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-storage-limit-for-a-repository>

=item * actions/get-actions-cache-usage

C<GET /repos/{owner}/{repo}/actions/cache/usage>. Get GitHub Actions cache usage for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-usage-for-a-repository>

=item * actions/get-actions-cache-usage-by-repo-for-org

C<GET /orgs/{org}/actions/cache/usage-by-repository>. List repositories with GitHub Actions cache usage for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#list-repositories-with-github-actions-cache-usage-for-an-organization>

=item * actions/get-actions-cache-usage-for-org

C<GET /orgs/{org}/actions/cache/usage>. Get GitHub Actions cache usage for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-usage-for-an-organization>

=item * actions/get-allowed-actions-organization

C<GET /orgs/{org}/actions/permissions/selected-actions>. Get allowed actions and reusable workflows for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-allowed-actions-and-reusable-workflows-for-an-organization>

=item * actions/get-allowed-actions-repository

C<GET /repos/{owner}/{repo}/actions/permissions/selected-actions>. Get allowed actions and reusable workflows for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-allowed-actions-and-reusable-workflows-for-a-repository>

=item * actions/get-artifact

C<GET /repos/{owner}/{repo}/actions/artifacts/{artifact_id}>. Get an artifact. Not implemented yet.

L<https://docs.github.com/rest/actions/artifacts?apiVersion=2026-03-10#get-an-artifact>

=item * actions/get-artifact-and-log-retention-settings-organization

C<GET /orgs/{org}/actions/permissions/artifact-and-log-retention>. Get artifact and log retention settings for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-artifact-and-log-retention-settings-for-an-organization>

=item * actions/get-artifact-and-log-retention-settings-repository

C<GET /repos/{owner}/{repo}/actions/permissions/artifact-and-log-retention>. Get artifact and log retention settings for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-artifact-and-log-retention-settings-for-a-repository>

=item * actions/get-concurrency-group-for-repository

C<GET /repos/{owner}/{repo}/actions/concurrency_groups/{concurrency_group_name}>. Get a concurrency group for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/concurrency-groups?apiVersion=2026-03-10#get-a-concurrency-group-for-a-repository>

=item * actions/get-custom-image-for-org

C<GET /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}>. Get a custom image definition for GitHub Actions Hosted Runners. Not implemented yet.

L<https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-a-custom-image-definition-for-github-actions-hosted-runners>

=item * actions/get-custom-image-version-for-org

C<GET /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions/{version}>. Get an image version of a custom image for GitHub Actions Hosted Runners. Not implemented yet.

L<https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-an-image-version-of-a-custom-image-for-github-actions-hosted-runners>

=item * actions/get-custom-oidc-sub-claim-for-repo

C<GET /repos/{owner}/{repo}/actions/oidc/customization/sub>. Get the customization template for an OIDC subject claim for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#get-the-customization-template-for-an-oidc-subject-claim-for-a-repository>

=item * actions/get-environment-public-key

C<GET /repos/{owner}/{repo}/environments/{environment_name}/secrets/public-key>.
Get an environment public key. It returns a
L<Ghojo::Type::Secret::PublicKey>.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#get-an-environment-public-key>

=item * actions/get-environment-secret

C<GET /repos/{owner}/{repo}/environments/{environment_name}/secrets/{secret_name}>.
Get an environment secret. It returns a L<Ghojo::Type::Secret>.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#get-an-environment-secret>

=item * actions/get-environment-variable

C<GET /repos/{owner}/{repo}/environments/{environment_name}/variables/{name}>. Get an environment variable. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#get-an-environment-variable>

=item * actions/get-fork-pr-contributor-approval-permissions-organization

C<GET /orgs/{org}/actions/permissions/fork-pr-contributor-approval>. Get fork PR contributor approval permissions for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-fork-pr-contributor-approval-permissions-for-an-organization>

=item * actions/get-fork-pr-contributor-approval-permissions-repository

C<GET /repos/{owner}/{repo}/actions/permissions/fork-pr-contributor-approval>. Get fork PR contributor approval permissions for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-fork-pr-contributor-approval-permissions-for-a-repository>

=item * actions/get-github-actions-default-workflow-permissions-organization

C<GET /orgs/{org}/actions/permissions/workflow>. Get default workflow permissions for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-default-workflow-permissions-for-an-organization>

=item * actions/get-github-actions-default-workflow-permissions-repository

C<GET /repos/{owner}/{repo}/actions/permissions/workflow>. Get default workflow permissions for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-default-workflow-permissions-for-a-repository>

=item * actions/get-github-actions-permissions-organization

C<GET /orgs/{org}/actions/permissions>. Get GitHub Actions permissions for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-github-actions-permissions-for-an-organization>

=item * actions/get-github-actions-permissions-repository

C<GET /repos/{owner}/{repo}/actions/permissions>. Get GitHub Actions permissions for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-github-actions-permissions-for-a-repository>

=item * actions/get-hosted-runner-for-org

C<GET /orgs/{org}/actions/hosted-runners/{hosted_runner_id}>. Get a GitHub-hosted runner for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-a-github-hosted-runner-for-an-organization>

=item * actions/get-hosted-runners-github-owned-images-for-org

C<GET /orgs/{org}/actions/hosted-runners/images/github-owned>. Get GitHub-owned images for GitHub-hosted runners in an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-github-owned-images-for-github-hosted-runners-in-an-organization>

=item * actions/get-hosted-runners-limits-for-org

C<GET /orgs/{org}/actions/hosted-runners/limits>. Get limits on GitHub-hosted runners for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-limits-on-github-hosted-runners-for-an-organization>

=item * actions/get-hosted-runners-machine-specs-for-org

C<GET /orgs/{org}/actions/hosted-runners/machine-sizes>. Get GitHub-hosted runners machine specs for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-github-hosted-runners-machine-specs-for-an-organization>

=item * actions/get-hosted-runners-partner-images-for-org

C<GET /orgs/{org}/actions/hosted-runners/images/partner>. Get partner images for GitHub-hosted runners in an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-partner-images-for-github-hosted-runners-in-an-organization>

=item * actions/get-hosted-runners-platforms-for-org

C<GET /orgs/{org}/actions/hosted-runners/platforms>. Get platforms for GitHub-hosted runners in an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#get-platforms-for-github-hosted-runners-in-an-organization>

=item * actions/get-job-for-workflow-run

C<GET /repos/{owner}/{repo}/actions/jobs/{job_id}>. Get a job for a workflow run. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-jobs?apiVersion=2026-03-10#get-a-job-for-a-workflow-run>

=item * actions/get-org-actions-policies

C<GET /orgs/{org}/actions/policies>. List organization Actions policies. Not implemented yet.

L<https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#list-organization-actions-policies>

=item * actions/get-org-actions-policy

C<GET /orgs/{org}/actions/policies/{policy_id}>. Get an organization Actions policy. Not implemented yet.

L<https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#get-an-organization-actions-policy>

=item * actions/get-org-public-key

C<GET /orgs/{org}/actions/secrets/public-key>. Get an organization public
key. It returns a L<Ghojo::Type::Secret::PublicKey>.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#get-an-organization-public-key>

=item * actions/get-org-secret

C<GET /orgs/{org}/actions/secrets/{secret_name}>. Get an organization
secret. It returns a L<Ghojo::Type::Secret>.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#get-an-organization-secret>

=item * actions/get-org-variable

C<GET /orgs/{org}/actions/variables/{name}>. Get an organization variable. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#get-an-organization-variable>

=item * actions/get-pending-deployments-for-run

C<GET /repos/{owner}/{repo}/actions/runs/{run_id}/pending_deployments>. Get pending deployments for a workflow run. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#get-pending-deployments-for-a-workflow-run>

=item * actions/get-private-repo-fork-pr-workflows-settings-organization

C<GET /orgs/{org}/actions/permissions/fork-pr-workflows-private-repos>. Get private repo fork PR workflow settings for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-private-repo-fork-pr-workflow-settings-for-an-organization>

=item * actions/get-private-repo-fork-pr-workflows-settings-repository

C<GET /repos/{owner}/{repo}/actions/permissions/fork-pr-workflows-private-repos>. Get private repo fork PR workflow settings for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-private-repo-fork-pr-workflow-settings-for-a-repository>

=item * actions/get-repo-actions-policies

C<GET /repos/{owner}/{repo}/actions/policies>. List repository Actions policies. Not implemented yet.

L<https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#list-repository-actions-policies>

=item * actions/get-repo-actions-policy

C<GET /repos/{owner}/{repo}/actions/policies/{policy_id}>. Get a repository Actions policy. Not implemented yet.

L<https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#get-a-repository-actions-policy>

=item * actions/get-repo-public-key

C<GET /repos/{owner}/{repo}/actions/secrets/public-key>. Get a
repository public key. It returns a L<Ghojo::Type::Secret::PublicKey>.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#get-a-repository-public-key>

=item * actions/get-repo-secret

C<GET /repos/{owner}/{repo}/actions/secrets/{secret_name}>. Get a
repository secret. It returns a L<Ghojo::Type::Secret>.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#get-a-repository-secret>

=item * actions/get-repo-variable

C<GET /repos/{owner}/{repo}/actions/variables/{name}>. Get a repository variable. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#get-a-repository-variable>

=item * actions/get-reviews-for-run

C<GET /repos/{owner}/{repo}/actions/runs/{run_id}/approvals>. Get the review history for a workflow run. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#get-the-review-history-for-a-workflow-run>

=item * actions/get-runner-version-deprecation-for-org

C<GET /orgs/{org}/actions/runners/deprecations/{version}>. Get runner version end-of-life schedule for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#get-runner-version-end-of-life-schedule-for-an-organization>

=item * actions/get-runner-version-deprecation-for-repo

C<GET /repos/{owner}/{repo}/actions/runners/deprecations/{version}>. Get runner version end-of-life schedule for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#get-runner-version-end-of-life-schedule-for-a-repository>

=item * actions/get-self-hosted-runner-for-org

C<GET /orgs/{org}/actions/runners/{runner_id}>. Get a self-hosted runner for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#get-a-self-hosted-runner-for-an-organization>

=item * actions/get-self-hosted-runner-for-repo

C<GET /repos/{owner}/{repo}/actions/runners/{runner_id}>. Get a self-hosted runner for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#get-a-self-hosted-runner-for-a-repository>

=item * actions/get-self-hosted-runner-group-for-org

C<GET /orgs/{org}/actions/runner-groups/{runner_group_id}>. Get a self-hosted runner group for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#get-a-self-hosted-runner-group-for-an-organization>

=item * actions/get-self-hosted-runners-permissions-organization

C<GET /orgs/{org}/actions/permissions/self-hosted-runners>. Get self-hosted runners settings for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-self-hosted-runners-settings-for-an-organization>

=item * actions/get-workflow

C<GET /repos/{owner}/{repo}/actions/workflows/{workflow_id}>. Get a workflow. Not implemented yet.

L<https://docs.github.com/rest/actions/workflows?apiVersion=2026-03-10#get-a-workflow>

=item * actions/get-workflow-access-to-repository

C<GET /repos/{owner}/{repo}/actions/permissions/access>. Get the level of access for workflows outside of the repository. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-the-level-of-access-for-workflows-outside-of-the-repository>

=item * actions/get-workflow-run

C<GET /repos/{owner}/{repo}/actions/runs/{run_id}>. Get a workflow run. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#get-a-workflow-run>

=item * actions/get-workflow-run-attempt

C<GET /repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}>. Get a workflow run attempt. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#get-a-workflow-run-attempt>

=item * actions/get-workflow-run-usage

C<GET /repos/{owner}/{repo}/actions/runs/{run_id}/timing>. Get workflow run usage. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#get-workflow-run-usage>

=item * actions/get-workflow-usage

C<GET /repos/{owner}/{repo}/actions/workflows/{workflow_id}/timing>. Get workflow usage. Not implemented yet.

L<https://docs.github.com/rest/actions/workflows?apiVersion=2026-03-10#get-workflow-usage>

=item * actions/list-artifacts-for-repo

C<GET /repos/{owner}/{repo}/actions/artifacts>. List artifacts for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/artifacts?apiVersion=2026-03-10#list-artifacts-for-a-repository>

=item * actions/list-concurrency-groups-for-repository

C<GET /repos/{owner}/{repo}/actions/concurrency_groups>. List concurrency groups for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/concurrency-groups?apiVersion=2026-03-10#list-concurrency-groups-for-a-repository>

=item * actions/list-concurrency-groups-for-workflow-run

C<GET /repos/{owner}/{repo}/actions/runs/{run_id}/concurrency_groups>. List concurrency groups for a workflow run. Not implemented yet.

L<https://docs.github.com/rest/actions/concurrency-groups?apiVersion=2026-03-10#list-concurrency-groups-for-a-workflow-run>

=item * actions/list-custom-image-versions-for-org

C<GET /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions>. List image versions of a custom image for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#list-image-versions-of-a-custom-image-for-an-organization>

=item * actions/list-custom-images-for-org

C<GET /orgs/{org}/actions/hosted-runners/images/custom>. List custom images for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#list-custom-images-for-an-organization>

=item * actions/list-environment-secrets

C<GET /repos/{owner}/{repo}/environments/{environment_name}/secrets>.
List environment secrets. It returns a paged list of
L<Ghojo::Type::Secret>.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#list-environment-secrets>

=item * actions/list-environment-variables

C<GET /repos/{owner}/{repo}/environments/{environment_name}/variables>. List environment variables. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#list-environment-variables>

=item * actions/list-github-hosted-runners-in-group-for-org

C<GET /orgs/{org}/actions/runner-groups/{runner_group_id}/hosted-runners>. List GitHub-hosted runners in a group for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#list-github-hosted-runners-in-a-group-for-an-organization>

=item * actions/list-hosted-runners-for-org

C<GET /orgs/{org}/actions/hosted-runners>. List GitHub-hosted runners for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#list-github-hosted-runners-for-an-organization>

=item * actions/list-jobs-for-workflow-run

C<GET /repos/{owner}/{repo}/actions/runs/{run_id}/jobs>. List jobs for a workflow run. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-jobs?apiVersion=2026-03-10#list-jobs-for-a-workflow-run>

=item * actions/list-jobs-for-workflow-run-attempt

C<GET /repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}/jobs>. List jobs for a workflow run attempt. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-jobs?apiVersion=2026-03-10#list-jobs-for-a-workflow-run-attempt>

=item * actions/list-labels-for-self-hosted-runner-for-org

C<GET /orgs/{org}/actions/runners/{runner_id}/labels>. List labels for a self-hosted runner for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#list-labels-for-a-self-hosted-runner-for-an-organization>

=item * actions/list-labels-for-self-hosted-runner-for-repo

C<GET /repos/{owner}/{repo}/actions/runners/{runner_id}/labels>. List labels for a self-hosted runner for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#list-labels-for-a-self-hosted-runner-for-a-repository>

=item * actions/list-org-secrets

C<GET /orgs/{org}/actions/secrets>. List organization secrets. It returns
a paged list of L<Ghojo::Type::Secret>.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#list-organization-secrets>

=item * actions/list-org-variables

C<GET /orgs/{org}/actions/variables>. List organization variables. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#list-organization-variables>

=item * actions/list-repo-access-to-self-hosted-runner-group-in-org

C<GET /orgs/{org}/actions/runner-groups/{runner_group_id}/repositories>. List repository access to a self-hosted runner group in an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#list-repository-access-to-a-self-hosted-runner-group-in-an-organization>

=item * actions/list-repo-organization-secrets

C<GET /repos/{owner}/{repo}/actions/organization-secrets>. List
repository organization secrets, the organization secrets that the
repository can use. It returns a paged list of L<Ghojo::Type::Secret>.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#list-repository-organization-secrets>

=item * actions/list-repo-organization-variables

C<GET /repos/{owner}/{repo}/actions/organization-variables>. List repository organization variables. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#list-repository-organization-variables>

=item * actions/list-repo-secrets

C<GET /repos/{owner}/{repo}/actions/secrets>. List repository secrets.
It returns a paged list of L<Ghojo::Type::Secret>.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#list-repository-secrets>

=item * actions/list-repo-variables

C<GET /repos/{owner}/{repo}/actions/variables>. List repository variables. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#list-repository-variables>

=item * actions/list-repo-workflows

C<GET /repos/{owner}/{repo}/actions/workflows>. List repository workflows. Not implemented yet.

L<https://docs.github.com/rest/actions/workflows?apiVersion=2026-03-10#list-repository-workflows>

=item * actions/list-runner-applications-for-org

C<GET /orgs/{org}/actions/runners/downloads>. List runner applications for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#list-runner-applications-for-an-organization>

=item * actions/list-runner-applications-for-repo

C<GET /repos/{owner}/{repo}/actions/runners/downloads>. List runner applications for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#list-runner-applications-for-a-repository>

=item * actions/list-selected-repos-for-org-secret

C<GET /orgs/{org}/actions/secrets/{secret_name}/repositories>. List selected repositories for an organization secret. Not implemented yet.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#list-selected-repositories-for-an-organization-secret>

=item * actions/list-selected-repos-for-org-variable

C<GET /orgs/{org}/actions/variables/{name}/repositories>. List selected repositories for an organization variable. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#list-selected-repositories-for-an-organization-variable>

=item * actions/list-selected-repositories-enabled-github-actions-organization

C<GET /orgs/{org}/actions/permissions/repositories>. List selected repositories enabled for GitHub Actions in an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#list-selected-repositories-enabled-for-github-actions-in-an-organization>

=item * actions/list-selected-repositories-self-hosted-runners-organization

C<GET /orgs/{org}/actions/permissions/self-hosted-runners/repositories>. List repositories allowed to use self-hosted runners in an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#list-repositories-allowed-to-use-self-hosted-runners-in-an-organization>

=item * actions/list-self-hosted-runner-groups-for-org

C<GET /orgs/{org}/actions/runner-groups>. List self-hosted runner groups for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#list-self-hosted-runner-groups-for-an-organization>

=item * actions/list-self-hosted-runners-for-org

C<GET /orgs/{org}/actions/runners>. List self-hosted runners for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#list-self-hosted-runners-for-an-organization>

=item * actions/list-self-hosted-runners-for-repo

C<GET /repos/{owner}/{repo}/actions/runners>. List self-hosted runners for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#list-self-hosted-runners-for-a-repository>

=item * actions/list-self-hosted-runners-in-group-for-org

C<GET /orgs/{org}/actions/runner-groups/{runner_group_id}/runners>. List self-hosted runners in a group for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#list-self-hosted-runners-in-a-group-for-an-organization>

=item * actions/list-workflow-run-artifacts

C<GET /repos/{owner}/{repo}/actions/runs/{run_id}/artifacts>. List workflow run artifacts. Not implemented yet.

L<https://docs.github.com/rest/actions/artifacts?apiVersion=2026-03-10#list-workflow-run-artifacts>

=item * actions/list-workflow-runs

C<GET /repos/{owner}/{repo}/actions/workflows/{workflow_id}/runs>. List workflow runs for a workflow. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#list-workflow-runs-for-a-workflow>

=item * actions/list-workflow-runs-for-repo

C<GET /repos/{owner}/{repo}/actions/runs>. List workflow runs for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#list-workflow-runs-for-a-repository>

=item * actions/re-run-job-for-workflow-run

C<POST /repos/{owner}/{repo}/actions/jobs/{job_id}/rerun>. Re-run a job from a workflow run. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#re-run-a-job-from-a-workflow-run>

=item * actions/re-run-workflow

C<POST /repos/{owner}/{repo}/actions/runs/{run_id}/rerun>. Re-run a workflow. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#re-run-a-workflow>

=item * actions/re-run-workflow-failed-jobs

C<POST /repos/{owner}/{repo}/actions/runs/{run_id}/rerun-failed-jobs>. Re-run failed jobs from a workflow run. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#re-run-failed-jobs-from-a-workflow-run>

=item * actions/remove-all-custom-labels-from-self-hosted-runner-for-org

C<DELETE /orgs/{org}/actions/runners/{runner_id}/labels>. Remove all custom labels from a self-hosted runner for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#remove-all-custom-labels-from-a-self-hosted-runner-for-an-organization>

=item * actions/remove-all-custom-labels-from-self-hosted-runner-for-repo

C<DELETE /repos/{owner}/{repo}/actions/runners/{runner_id}/labels>. Remove all custom labels from a self-hosted runner for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#remove-all-custom-labels-from-a-self-hosted-runner-for-a-repository>

=item * actions/remove-custom-label-from-self-hosted-runner-for-org

C<DELETE /orgs/{org}/actions/runners/{runner_id}/labels/{name}>. Remove a custom label from a self-hosted runner for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#remove-a-custom-label-from-a-self-hosted-runner-for-an-organization>

=item * actions/remove-custom-label-from-self-hosted-runner-for-repo

C<DELETE /repos/{owner}/{repo}/actions/runners/{runner_id}/labels/{name}>. Remove a custom label from a self-hosted runner for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#remove-a-custom-label-from-a-self-hosted-runner-for-a-repository>

=item * actions/remove-repo-access-to-self-hosted-runner-group-in-org

C<DELETE /orgs/{org}/actions/runner-groups/{runner_group_id}/repositories/{repository_id}>. Remove repository access to a self-hosted runner group in an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#remove-repository-access-to-a-self-hosted-runner-group-in-an-organization>

=item * actions/remove-selected-repo-from-org-secret

C<DELETE /orgs/{org}/actions/secrets/{secret_name}/repositories/{repository_id}>.
Remove selected repository from an organization secret. It returns
nothing.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#remove-selected-repository-from-an-organization-secret>

=item * actions/remove-selected-repo-from-org-variable

C<DELETE /orgs/{org}/actions/variables/{name}/repositories/{repository_id}>. Remove selected repository from an organization variable. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#remove-selected-repository-from-an-organization-variable>

=item * actions/remove-self-hosted-runner-from-group-for-org

C<DELETE /orgs/{org}/actions/runner-groups/{runner_group_id}/runners/{runner_id}>. Remove a self-hosted runner from a group for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#remove-a-self-hosted-runner-from-a-group-for-an-organization>

=item * actions/review-custom-gates-for-run

C<POST /repos/{owner}/{repo}/actions/runs/{run_id}/deployment_protection_rule>. Review custom deployment protection rules for a workflow run. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#review-custom-deployment-protection-rules-for-a-workflow-run>

=item * actions/review-pending-deployments-for-run

C<POST /repos/{owner}/{repo}/actions/runs/{run_id}/pending_deployments>. Review pending deployments for a workflow run. Not implemented yet.

L<https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#review-pending-deployments-for-a-workflow-run>

=item * actions/set-actions-cache-retention-limit-for-enterprise

C<PUT /enterprises/{enterprise}/actions/cache/retention-limit>. Set GitHub Actions cache retention limit for an enterprise. Not implemented yet.

L<https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#set-github-actions-cache-retention-limit-for-an-enterprise>

=item * actions/set-actions-cache-retention-limit-for-organization

C<PUT /organizations/{org}/actions/cache/retention-limit>. Set GitHub Actions cache retention limit for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#set-github-actions-cache-retention-limit-for-an-organization>

=item * actions/set-actions-cache-retention-limit-for-repository

C<PUT /repos/{owner}/{repo}/actions/cache/retention-limit>. Set GitHub Actions cache retention limit for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#set-github-actions-cache-retention-limit-for-a-repository>

=item * actions/set-actions-cache-storage-limit-for-enterprise

C<PUT /enterprises/{enterprise}/actions/cache/storage-limit>. Set GitHub Actions cache storage limit for an enterprise. Not implemented yet.

L<https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#set-github-actions-cache-storage-limit-for-an-enterprise>

=item * actions/set-actions-cache-storage-limit-for-organization

C<PUT /organizations/{org}/actions/cache/storage-limit>. Set GitHub Actions cache storage limit for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#set-github-actions-cache-storage-limit-for-an-organization>

=item * actions/set-actions-cache-storage-limit-for-repository

C<PUT /repos/{owner}/{repo}/actions/cache/storage-limit>. Set GitHub Actions cache storage limit for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#set-github-actions-cache-storage-limit-for-a-repository>

=item * actions/set-allowed-actions-organization

C<PUT /orgs/{org}/actions/permissions/selected-actions>. Set allowed actions and reusable workflows for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-allowed-actions-and-reusable-workflows-for-an-organization>

=item * actions/set-allowed-actions-repository

C<PUT /repos/{owner}/{repo}/actions/permissions/selected-actions>. Set allowed actions and reusable workflows for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-allowed-actions-and-reusable-workflows-for-a-repository>

=item * actions/set-artifact-and-log-retention-settings-organization

C<PUT /orgs/{org}/actions/permissions/artifact-and-log-retention>. Set artifact and log retention settings for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-artifact-and-log-retention-settings-for-an-organization>

=item * actions/set-artifact-and-log-retention-settings-repository

C<PUT /repos/{owner}/{repo}/actions/permissions/artifact-and-log-retention>. Set artifact and log retention settings for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-artifact-and-log-retention-settings-for-a-repository>

=item * actions/set-custom-labels-for-self-hosted-runner-for-org

C<PUT /orgs/{org}/actions/runners/{runner_id}/labels>. Set custom labels for a self-hosted runner for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#set-custom-labels-for-a-self-hosted-runner-for-an-organization>

=item * actions/set-custom-labels-for-self-hosted-runner-for-repo

C<PUT /repos/{owner}/{repo}/actions/runners/{runner_id}/labels>. Set custom labels for a self-hosted runner for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#set-custom-labels-for-a-self-hosted-runner-for-a-repository>

=item * actions/set-custom-oidc-sub-claim-for-repo

C<PUT /repos/{owner}/{repo}/actions/oidc/customization/sub>. Set the customization template for an OIDC subject claim for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#set-the-customization-template-for-an-oidc-subject-claim-for-a-repository>

=item * actions/set-fork-pr-contributor-approval-permissions-organization

C<PUT /orgs/{org}/actions/permissions/fork-pr-contributor-approval>. Set fork PR contributor approval permissions for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-fork-pr-contributor-approval-permissions-for-an-organization>

=item * actions/set-fork-pr-contributor-approval-permissions-repository

C<PUT /repos/{owner}/{repo}/actions/permissions/fork-pr-contributor-approval>. Set fork PR contributor approval permissions for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-fork-pr-contributor-approval-permissions-for-a-repository>

=item * actions/set-github-actions-default-workflow-permissions-organization

C<PUT /orgs/{org}/actions/permissions/workflow>. Set default workflow permissions for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-default-workflow-permissions-for-an-organization>

=item * actions/set-github-actions-default-workflow-permissions-repository

C<PUT /repos/{owner}/{repo}/actions/permissions/workflow>. Set default workflow permissions for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-default-workflow-permissions-for-a-repository>

=item * actions/set-github-actions-permissions-organization

C<PUT /orgs/{org}/actions/permissions>. Set GitHub Actions permissions for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-github-actions-permissions-for-an-organization>

=item * actions/set-github-actions-permissions-repository

C<PUT /repos/{owner}/{repo}/actions/permissions>. Set GitHub Actions permissions for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-github-actions-permissions-for-a-repository>

=item * actions/set-private-repo-fork-pr-workflows-settings-organization

C<PUT /orgs/{org}/actions/permissions/fork-pr-workflows-private-repos>. Set private repo fork PR workflow settings for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-private-repo-fork-pr-workflow-settings-for-an-organization>

=item * actions/set-private-repo-fork-pr-workflows-settings-repository

C<PUT /repos/{owner}/{repo}/actions/permissions/fork-pr-workflows-private-repos>. Set private repo fork PR workflow settings for a repository. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-private-repo-fork-pr-workflow-settings-for-a-repository>

=item * actions/set-repo-access-to-self-hosted-runner-group-in-org

C<PUT /orgs/{org}/actions/runner-groups/{runner_group_id}/repositories>. Set repository access for a self-hosted runner group in an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#set-repository-access-for-a-self-hosted-runner-group-in-an-organization>

=item * actions/set-selected-repos-for-org-secret

C<PUT /orgs/{org}/actions/secrets/{secret_name}/repositories>. Set
selected repositories for an organization secret. It returns nothing.

L<https://docs.github.com/rest/actions/secrets?apiVersion=2026-03-10#set-selected-repositories-for-an-organization-secret>

=item * actions/set-selected-repos-for-org-variable

C<PUT /orgs/{org}/actions/variables/{name}/repositories>. Set selected repositories for an organization variable. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#set-selected-repositories-for-an-organization-variable>

=item * actions/set-selected-repositories-enabled-github-actions-organization

C<PUT /orgs/{org}/actions/permissions/repositories>. Set selected repositories enabled for GitHub Actions in an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-selected-repositories-enabled-for-github-actions-in-an-organization>

=item * actions/set-selected-repositories-self-hosted-runners-organization

C<PUT /orgs/{org}/actions/permissions/self-hosted-runners/repositories>. Set repositories allowed to use self-hosted runners in an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-repositories-allowed-to-use-self-hosted-runners-in-an-organization>

=item * actions/set-self-hosted-runners-in-group-for-org

C<PUT /orgs/{org}/actions/runner-groups/{runner_group_id}/runners>. Set self-hosted runners in a group for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#set-self-hosted-runners-in-a-group-for-an-organization>

=item * actions/set-self-hosted-runners-permissions-organization

C<PUT /orgs/{org}/actions/permissions/self-hosted-runners>. Set self-hosted runners settings for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-self-hosted-runners-settings-for-an-organization>

=item * actions/set-workflow-access-to-repository

C<PUT /repos/{owner}/{repo}/actions/permissions/access>. Set the level of access for workflows outside of the repository. Not implemented yet.

L<https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-the-level-of-access-for-workflows-outside-of-the-repository>

=item * actions/update-environment-variable

C<PATCH /repos/{owner}/{repo}/environments/{environment_name}/variables/{name}>. Update an environment variable. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#update-an-environment-variable>

=item * actions/update-hosted-runner-for-org

C<PATCH /orgs/{org}/actions/hosted-runners/{hosted_runner_id}>. Update a GitHub-hosted runner for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/hosted-runners?apiVersion=2026-03-10#update-a-github-hosted-runner-for-an-organization>

=item * actions/update-org-actions-policy

C<PUT /orgs/{org}/actions/policies/{policy_id}>. Update an organization Actions policy. Not implemented yet.

L<https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#update-an-organization-actions-policy>

=item * actions/update-org-variable

C<PATCH /orgs/{org}/actions/variables/{name}>. Update an organization variable. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#update-an-organization-variable>

=item * actions/update-repo-actions-policy

C<PUT /repos/{owner}/{repo}/actions/policies/{policy_id}>. Update a repository Actions policy. Not implemented yet.

L<https://docs.github.com/rest/actions/policies?apiVersion=2026-03-10#update-a-repository-actions-policy>

=item * actions/update-repo-variable

C<PATCH /repos/{owner}/{repo}/actions/variables/{name}>. Update a repository variable. Not implemented yet.

L<https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#update-a-repository-variable>

=item * actions/update-self-hosted-runner-group-for-org

C<PATCH /orgs/{org}/actions/runner-groups/{runner_group_id}>. Update a self-hosted runner group for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#update-a-self-hosted-runner-group-for-an-organization>

=item * oidc/create-oidc-custom-property-inclusion-for-enterprise

C<POST /enterprises/{enterprise}/actions/oidc/customization/properties/repo>. Create an OIDC custom property inclusion for an enterprise. Not implemented yet.

L<https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#create-an-oidc-custom-property-inclusion-for-an-enterprise>

=item * oidc/create-oidc-custom-property-inclusion-for-org

C<POST /orgs/{org}/actions/oidc/customization/properties/repo>. Create an OIDC custom property inclusion for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#create-an-oidc-custom-property-inclusion-for-an-organization>

=item * oidc/delete-oidc-custom-property-inclusion-for-enterprise

C<DELETE /enterprises/{enterprise}/actions/oidc/customization/properties/repo/{custom_property_name}>. Delete an OIDC custom property inclusion for an enterprise. Not implemented yet.

L<https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#delete-an-oidc-custom-property-inclusion-for-an-enterprise>

=item * oidc/delete-oidc-custom-property-inclusion-for-org

C<DELETE /orgs/{org}/actions/oidc/customization/properties/repo/{custom_property_name}>. Delete an OIDC custom property inclusion for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#delete-an-oidc-custom-property-inclusion-for-an-organization>

=item * oidc/get-oidc-custom-sub-template-for-org

C<GET /orgs/{org}/actions/oidc/customization/sub>. Get the customization template for an OIDC subject claim for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#get-the-customization-template-for-an-oidc-subject-claim-for-an-organization>

=item * oidc/list-oidc-custom-property-inclusions-for-enterprise

C<GET /enterprises/{enterprise}/actions/oidc/customization/properties/repo>. List OIDC custom property inclusions for an enterprise. Not implemented yet.

L<https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#list-oidc-custom-property-inclusions-for-an-enterprise>

=item * oidc/list-oidc-custom-property-inclusions-for-org

C<GET /orgs/{org}/actions/oidc/customization/properties/repo>. List OIDC custom property inclusions for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#list-oidc-custom-property-inclusions-for-an-organization>

=item * oidc/update-oidc-custom-sub-template-for-org

C<PUT /orgs/{org}/actions/oidc/customization/sub>. Set the customization template for an OIDC subject claim for an organization. Not implemented yet.

L<https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#set-the-customization-template-for-an-oidc-subject-claim-for-an-organization>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
