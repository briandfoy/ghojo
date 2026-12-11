#!perl

=encoding utf8

=head1 NAME

actions.t - test Ghojo::Plumbing::Actions

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Actions>,
then read a repository's Actions secrets setup from GitHub, and send
each POST and DELETE operation to an organization or repository that
doesn't exist.

The tests that contact GitHub use the real test repository that
C<GHOJO_TEST_OWNER> and C<GHOJO_TEST_REPO> name (see F<t-v2/.env>) and
the token from L<Local::TestUtils/api_token>, and fail if there is no
token. Nothing they do creates, changes, or deletes anything.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Actions';
my $owner = $ENV{GHOJO_TEST_OWNER};
my $repo  = $ENV{GHOJO_TEST_REPO};

my $secret     = 'Ghojo::Type::Secret';  # nosecret
my $public_key = 'Ghojo::Type::Secret::PublicKey';
my $label      = 'Ghojo::Type::Runner::Label';
my $token_type = 'Ghojo::Type::App::Installation::Token';
my $policy     = 'Ghojo::Type::Actions::Policy';
my $jit        = 'Ghojo::Type::Runner::JitConfig';

my $missing_org = 'ghojo-no-such-org';
my @missing_repo = ( owner => 'briandfoy', repo => 'ghojo-no-such-repo' );

my %implemented = (
	'actions/add-custom-labels-to-self-hosted-runner-for-org'  => [ 'POST /orgs/{org}/actions/runners/{runner_id}/labels', $label, 200 ],
	'actions/add-custom-labels-to-self-hosted-runner-for-repo' => [ 'POST /repos/{owner}/{repo}/actions/runners/{runner_id}/labels', $label, 200 ],
	'actions/approve-workflow-run'                    => [ 'POST /repos/{owner}/{repo}/actions/runs/{run_id}/approve', 'empty_object', 201 ],
	'actions/cancel-workflow-run'                     => [ 'POST /repos/{owner}/{repo}/actions/runs/{run_id}/cancel', 'empty_object', 202 ],
	'actions/create-environment-variable'             => [ 'POST /repos/{owner}/{repo}/environments/{environment_name}/variables', 'empty_object', 201 ],
	'actions/create-hosted-runner-for-org'            => [ 'POST /orgs/{org}/actions/hosted-runners', 'Ghojo::Type::Organization::HostedRunner', 201 ],
	'actions/create-org-actions-policy'               => [ 'POST /orgs/{org}/actions/policies', $policy, 201 ],
	'actions/create-org-variable'                     => [ 'POST /orgs/{org}/actions/variables', 'empty_object', 201 ],
	'actions/create-registration-token-for-org'       => [ 'POST /orgs/{org}/actions/runners/registration-token', $token_type, 201 ],
	'actions/create-registration-token-for-repo'      => [ 'POST /repos/{owner}/{repo}/actions/runners/registration-token', $token_type, 201 ],
	'actions/create-remove-token-for-org'             => [ 'POST /orgs/{org}/actions/runners/remove-token', $token_type, 201 ],
	'actions/create-remove-token-for-repo'            => [ 'POST /repos/{owner}/{repo}/actions/runners/remove-token', $token_type, 201 ],
	'actions/create-repo-actions-policy'              => [ 'POST /repos/{owner}/{repo}/actions/policies', $policy, 201 ],
	'actions/create-repo-variable'                    => [ 'POST /repos/{owner}/{repo}/actions/variables', 'empty_object', 201 ],
	'actions/create-self-hosted-runner-group-for-org' => [ 'POST /orgs/{org}/actions/runner-groups', 'Ghojo::Type::Organization::RunnerGroup', 201 ],
	'actions/create-workflow-dispatch'                => [ 'POST /repos/{owner}/{repo}/actions/workflows/{workflow_id}/dispatches', 'Ghojo::Type::Repository::Workflow::DispatchResponse', 200 ],
	'actions/force-cancel-workflow-run'               => [ 'POST /repos/{owner}/{repo}/actions/runs/{run_id}/force-cancel', 'empty_object', 202 ],
	'actions/generate-runner-jitconfig-for-org'       => [ 'POST /orgs/{org}/actions/runners/generate-jitconfig', $jit, 201 ],
	'actions/generate-runner-jitconfig-for-repo'      => [ 'POST /repos/{owner}/{repo}/actions/runners/generate-jitconfig', $jit, 201 ],
	'actions/re-run-job-for-workflow-run'             => [ 'POST /repos/{owner}/{repo}/actions/jobs/{job_id}/rerun', 'empty_object', 201 ],
	'actions/re-run-workflow'                         => [ 'POST /repos/{owner}/{repo}/actions/runs/{run_id}/rerun', 'empty_object', 201 ],
	'actions/re-run-workflow-failed-jobs'             => [ 'POST /repos/{owner}/{repo}/actions/runs/{run_id}/rerun-failed-jobs', 'empty_object', 201 ],
	'actions/review-custom-gates-for-run'             => [ 'POST /repos/{owner}/{repo}/actions/runs/{run_id}/deployment_protection_rule', undef, 204 ],
	'actions/review-pending-deployments-for-run'      => [ 'POST /repos/{owner}/{repo}/actions/runs/{run_id}/pending_deployments', 'Ghojo::Type::Repository::Deployment', 200 ],

	'actions/delete-actions-cache-by-id'                                   => [ 'DELETE /repos/{owner}/{repo}/actions/caches/{cache_id}', undef, 204 ],
	'actions/delete-actions-cache-by-key'                                  => [ 'DELETE /repos/{owner}/{repo}/actions/caches', 'Ghojo::Type::Repository::ActionsCache', 200 ],
	'actions/delete-artifact'                                              => [ 'DELETE /repos/{owner}/{repo}/actions/artifacts/{artifact_id}', undef, 204 ],
	'actions/delete-custom-image-from-org'                                 => [ 'DELETE /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}', undef, 204 ],
	'actions/delete-custom-image-version-from-org'                         => [ 'DELETE /orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions/{version}', undef, 204 ],
	'actions/delete-environment-variable'                                  => [ 'DELETE /repos/{owner}/{repo}/environments/{environment_name}/variables/{name}', undef, 204 ],
	'actions/delete-hosted-runner-for-org'                                 => [ 'DELETE /orgs/{org}/actions/hosted-runners/{hosted_runner_id}', 'Ghojo::Type::Organization::HostedRunner', 202 ],
	'actions/delete-org-actions-policy'                                    => [ 'DELETE /orgs/{org}/actions/policies/{policy_id}', undef, 204 ],
	'actions/delete-org-variable'                                          => [ 'DELETE /orgs/{org}/actions/variables/{name}', undef, 204 ],
	'actions/delete-repo-actions-policy'                                   => [ 'DELETE /repos/{owner}/{repo}/actions/policies/{policy_id}', undef, 204 ],
	'actions/delete-repo-variable'                                         => [ 'DELETE /repos/{owner}/{repo}/actions/variables/{name}', undef, 204 ],
	'actions/delete-self-hosted-runner-from-org'                           => [ 'DELETE /orgs/{org}/actions/runners/{runner_id}', undef, 204 ],
	'actions/delete-self-hosted-runner-from-repo'                          => [ 'DELETE /repos/{owner}/{repo}/actions/runners/{runner_id}', undef, 204 ],
	'actions/delete-self-hosted-runner-group-from-org'                     => [ 'DELETE /orgs/{org}/actions/runner-groups/{runner_group_id}', undef, 204 ],
	'actions/delete-workflow-run'                                          => [ 'DELETE /repos/{owner}/{repo}/actions/runs/{run_id}', undef, 204 ],
	'actions/delete-workflow-run-logs'                                     => [ 'DELETE /repos/{owner}/{repo}/actions/runs/{run_id}/logs', undef, 204 ],
	'actions/disable-selected-repository-github-actions-organization'      => [ 'DELETE /orgs/{org}/actions/permissions/repositories/{repository_id}', undef, 204 ],
	'actions/disable-selected-repository-self-hosted-runners-organization' => [ 'DELETE /orgs/{org}/actions/permissions/self-hosted-runners/repositories/{repository_id}', undef, 204 ],
	'actions/remove-all-custom-labels-from-self-hosted-runner-for-org'     => [ 'DELETE /orgs/{org}/actions/runners/{runner_id}/labels', $label, 200 ],
	'actions/remove-all-custom-labels-from-self-hosted-runner-for-repo'    => [ 'DELETE /repos/{owner}/{repo}/actions/runners/{runner_id}/labels', $label, 200 ],
	'actions/remove-custom-label-from-self-hosted-runner-for-org'          => [ 'DELETE /orgs/{org}/actions/runners/{runner_id}/labels/{name}', $label, 200 ],
	'actions/remove-custom-label-from-self-hosted-runner-for-repo'         => [ 'DELETE /repos/{owner}/{repo}/actions/runners/{runner_id}/labels/{name}', $label, 200 ],
	'actions/remove-repo-access-to-self-hosted-runner-group-in-org'        => [ 'DELETE /orgs/{org}/actions/runner-groups/{runner_group_id}/repositories/{repository_id}', undef, 204 ],
	'actions/remove-selected-repo-from-org-variable'                       => [ 'DELETE /orgs/{org}/actions/variables/{name}/repositories/{repository_id}', undef, 204 ],
	'actions/remove-self-hosted-runner-from-group-for-org'                 => [ 'DELETE /orgs/{org}/actions/runner-groups/{runner_group_id}/runners/{runner_id}', undef, 204 ],

	'actions/add-selected-repo-to-org-secret'     => [ 'PUT /orgs/{org}/actions/secrets/{secret_name}/repositories/{repository_id}', undef, 204 ],
	'actions/create-or-update-environment-secret' => [ 'PUT /repos/{owner}/{repo}/environments/{environment_name}/secrets/{secret_name}', undef, 201 ],
	'actions/create-or-update-org-secret'         => [ 'PUT /orgs/{org}/actions/secrets/{secret_name}', undef, 201 ],
	'actions/create-or-update-repo-secret'        => [ 'PUT /repos/{owner}/{repo}/actions/secrets/{secret_name}', undef, 201 ],
	'actions/delete-environment-secret'           => [ 'DELETE /repos/{owner}/{repo}/environments/{environment_name}/secrets/{secret_name}', undef, 204 ],
	'actions/delete-org-secret'                   => [ 'DELETE /orgs/{org}/actions/secrets/{secret_name}', undef, 204 ],
	'actions/delete-repo-secret'                  => [ 'DELETE /repos/{owner}/{repo}/actions/secrets/{secret_name}', undef, 204 ],
	'actions/get-environment-public-key'          => [ 'GET /repos/{owner}/{repo}/environments/{environment_name}/secrets/public-key', $public_key, 200 ],
	'actions/get-environment-secret'              => [ 'GET /repos/{owner}/{repo}/environments/{environment_name}/secrets/{secret_name}', $secret, 200 ],
	'actions/get-org-public-key'                  => [ 'GET /orgs/{org}/actions/secrets/public-key', $public_key, 200 ],
	'actions/get-org-secret'                      => [ 'GET /orgs/{org}/actions/secrets/{secret_name}', $secret, 200 ],
	'actions/get-repo-public-key'                 => [ 'GET /repos/{owner}/{repo}/actions/secrets/public-key', $public_key, 200 ],
	'actions/get-repo-secret'                     => [ 'GET /repos/{owner}/{repo}/actions/secrets/{secret_name}', $secret, 200 ],
	'actions/list-environment-secrets'            => [ 'GET /repos/{owner}/{repo}/environments/{environment_name}/secrets', $secret, 200 ],
	'actions/list-org-secrets'                    => [ 'GET /orgs/{org}/actions/secrets', $secret, 200 ],
	'actions/list-repo-organization-secrets'      => [ 'GET /repos/{owner}/{repo}/actions/organization-secrets', $secret, 200 ],
	'actions/list-repo-secrets'                   => [ 'GET /repos/{owner}/{repo}/actions/secrets', $secret, 200 ],
	'actions/remove-selected-repo-from-org-secret' => [ 'DELETE /orgs/{org}/actions/secrets/{secret_name}/repositories/{repository_id}', undef, 204 ],
	'actions/set-selected-repos-for-org-secret'   => [ 'PUT /orgs/{org}/actions/secrets/{secret_name}/repositories', undef, 204 ],
	);

my @lists = qw(
	actions/list-environment-secrets
	actions/list-org-secrets
	actions/list-repo-organization-secrets
	actions/list-repo-secrets
	);

my @creates = qw(
	actions/create-or-update-environment-secret
	actions/create-or-update-org-secret
	actions/create-or-update-repo-secret
	);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

my %listed = map { $_ => 1 } qw(
	actions/get-hosted-runners-platforms-for-org
	);

my %any_of = (
	'actions/review-custom-gates-for-run' => [ [ 'environment_name', 'comment' ], [ 'environment_name', 'state' ] ],
	);

my %private_scopes = map { $_ => [ 'repo' ] } qw(
	actions/add-selected-repo-to-org-secret
	actions/add-selected-repo-to-org-variable
	actions/create-or-update-org-secret
	actions/create-org-variable
	actions/create-registration-token-for-org
	actions/create-remove-token-for-org
	actions/delete-org-secret
	actions/delete-org-variable
	actions/delete-self-hosted-runner-from-org
	actions/delete-workflow-run
	actions/download-job-logs-for-workflow-run
	actions/download-step-logs-for-workflow-run-job
	actions/download-workflow-run-attempt-logs
	actions/download-workflow-run-logs
	actions/generate-runner-jitconfig-for-org
	actions/get-actions-cache-usage
	actions/get-artifact
	actions/get-concurrency-group-for-repository
	actions/get-environment-public-key
	actions/get-job-for-workflow-run
	actions/get-org-public-key
	actions/get-org-secret
	actions/get-org-variable
	actions/get-pending-deployments-for-run
	actions/get-repo-public-key
	actions/get-reviews-for-run
	actions/get-self-hosted-runner-for-org
	actions/get-workflow
	actions/get-workflow-run
	actions/get-workflow-run-attempt
	actions/get-workflow-run-usage
	actions/get-workflow-usage
	actions/list-artifacts-for-repo
	actions/list-concurrency-groups-for-repository
	actions/list-concurrency-groups-for-workflow-run
	actions/list-jobs-for-workflow-run
	actions/list-jobs-for-workflow-run-attempt
	actions/list-labels-for-self-hosted-runner-for-org
	actions/list-org-secrets
	actions/list-org-variables
	actions/list-repo-workflows
	actions/list-runner-applications-for-org
	actions/list-selected-repos-for-org-secret
	actions/list-selected-repos-for-org-variable
	actions/list-self-hosted-runners-for-org
	actions/list-workflow-run-artifacts
	actions/list-workflow-runs
	actions/list-workflow-runs-for-repo
	actions/remove-all-custom-labels-from-self-hosted-runner-for-org
	actions/remove-custom-label-from-self-hosted-runner-for-org
	actions/remove-selected-repo-from-org-secret
	actions/remove-selected-repo-from-org-variable
	actions/review-custom-gates-for-run
	actions/set-custom-labels-for-self-hosted-runner-for-org
	actions/set-selected-repos-for-org-secret
	actions/set-selected-repos-for-org-variable
	actions/update-org-variable
	);

my %list_key = (
	( map { $_ => 'secrets' } @lists ),
	'actions/add-custom-labels-to-self-hosted-runner-for-org'  => 'labels',
	'actions/add-custom-labels-to-self-hosted-runner-for-repo' => 'labels',
	'actions/delete-actions-cache-by-key'                      => 'actions_caches',
	( map { $_ => 'labels' } qw(
		actions/remove-all-custom-labels-from-self-hosted-runner-for-org
		actions/remove-all-custom-labels-from-self-hosted-runner-for-repo
		actions/remove-custom-label-from-self-hosted-runner-for-org
		actions/remove-custom-label-from-self-hosted-runner-for-repo
		) ),
	);

# What the POST and DELETE operations expect: success statuses, body
# parameters, the required body parameters, and scopes
my %sends = (
	'actions/add-custom-labels-to-self-hosted-runner-for-org'  => [ [ 200 ], [ qw(labels) ], [ qw(labels) ], [ 'admin:org' ] ],
	'actions/add-custom-labels-to-self-hosted-runner-for-repo' => [ [ 200 ], [ qw(labels) ], [ qw(labels) ], [ 'repo' ] ],
	'actions/approve-workflow-run'                    => [ [ 201 ], [], [], [ 'repo' ] ],
	'actions/cancel-workflow-run'                     => [ [ 202 ], [], [], [ 'repo' ] ],
	'actions/create-environment-variable'             => [ [ 201 ], [ qw(name value) ], [ qw(name value) ], [ 'repo' ] ],
	'actions/create-hosted-runner-for-org'            => [ [ 201 ], [ qw(name image size runner_group_id maximum_runners enable_static_ip image_gen) ], [ qw(name image size runner_group_id) ], [ 'manage_runners:org' ] ],
	'actions/create-org-actions-policy'               => [ [ 201 ], [ qw(name enforcement conditions rules) ], [ qw(name enforcement) ], [] ],
	'actions/create-org-variable'                     => [ [ 201 ], [ qw(name value visibility selected_repository_ids) ], [ qw(name value visibility) ], [ 'admin:org' ] ],
	'actions/create-registration-token-for-org'       => [ [ 201 ], [], [], [ 'admin:org' ] ],
	'actions/create-registration-token-for-repo'      => [ [ 201 ], [], [], [ 'repo' ] ],
	'actions/create-remove-token-for-org'             => [ [ 201 ], [], [], [ 'admin:org' ] ],
	'actions/create-remove-token-for-repo'            => [ [ 201 ], [], [], [ 'repo' ] ],
	'actions/create-repo-actions-policy'              => [ [ 201 ], [ qw(name enforcement conditions rules) ], [ qw(name enforcement) ], [] ],
	'actions/create-repo-variable'                    => [ [ 201 ], [ qw(name value) ], [ qw(name value) ], [ 'repo' ] ],
	'actions/create-self-hosted-runner-group-for-org' => [ [ 201 ], [ qw(name visibility selected_repository_ids runners allows_public_repositories restricted_to_workflows selected_workflows network_configuration_id) ], [ qw(name) ], [ 'admin:org' ] ],
	'actions/create-workflow-dispatch'                => [ [ 200 ], [ qw(ref inputs) ], [ qw(ref) ], [ 'repo' ] ],
	'actions/force-cancel-workflow-run'               => [ [ 202 ], [], [], [ 'repo' ] ],
	'actions/generate-runner-jitconfig-for-org'       => [ [ 201 ], [ qw(name runner_group_id labels work_folder) ], [ qw(name runner_group_id labels) ], [ 'admin:org' ] ],
	'actions/generate-runner-jitconfig-for-repo'      => [ [ 201 ], [ qw(name runner_group_id labels work_folder) ], [ qw(name runner_group_id labels) ], [ 'repo' ] ],
	'actions/re-run-job-for-workflow-run'             => [ [ 201 ], [ qw(enable_debug_logging enable_debugger) ], [], [ 'repo' ] ],
	'actions/re-run-workflow'                         => [ [ 201 ], [ qw(enable_debug_logging) ], [], [ 'repo' ] ],
	'actions/re-run-workflow-failed-jobs'             => [ [ 201 ], [ qw(enable_debug_logging) ], [], [ 'repo' ] ],
	'actions/review-custom-gates-for-run'             => [ [ 204 ], [ qw(environment_name state comment) ], [ qw(environment_name) ], [] ],
	'actions/review-pending-deployments-for-run'      => [ [ 200 ], [ qw(environment_ids state comment) ], [ qw(environment_ids state comment) ], [ 'repo' ] ],

	'actions/delete-actions-cache-by-id'                                   => [ [ 204 ], [], [], [ 'repo' ] ],
	'actions/delete-actions-cache-by-key'                                  => [ [ 200 ], [], [], [ 'repo' ] ],
	'actions/delete-artifact'                                              => [ [ 204 ], [], [], [ 'repo' ] ],
	'actions/delete-custom-image-from-org'                                 => [ [ 204 ], [], [], [ 'manage_runners:org' ] ],
	'actions/delete-custom-image-version-from-org'                         => [ [ 204 ], [], [], [ 'manage_runners:org' ] ],
	'actions/delete-environment-variable'                                  => [ [ 204 ], [], [], [ 'repo' ] ],
	'actions/delete-hosted-runner-for-org'                                 => [ [ 202 ], [], [], [] ],
	'actions/delete-org-actions-policy'                                    => [ [ 204 ], [], [], [] ],
	'actions/delete-org-variable'                                          => [ [ 204 ], [], [], [ 'admin:org' ] ],
	'actions/delete-repo-actions-policy'                                   => [ [ 204 ], [], [], [] ],
	'actions/delete-repo-variable'                                         => [ [ 204 ], [], [], [ 'repo' ] ],
	'actions/delete-self-hosted-runner-from-org'                           => [ [ 204 ], [], [], [ 'admin:org' ] ],
	'actions/delete-self-hosted-runner-from-repo'                          => [ [ 204 ], [], [], [ 'repo' ] ],
	'actions/delete-self-hosted-runner-group-from-org'                     => [ [ 204 ], [], [], [ 'admin:org' ] ],
	'actions/delete-workflow-run'                                          => [ [ 204 ], [], [], [] ],
	'actions/delete-workflow-run-logs'                                     => [ [ 204 ], [], [], [ 'repo' ] ],
	'actions/disable-selected-repository-github-actions-organization'      => [ [ 204 ], [], [], [ 'admin:org' ] ],
	'actions/disable-selected-repository-self-hosted-runners-organization' => [ [ 204 ], [], [], [ 'admin:org' ] ],
	'actions/remove-all-custom-labels-from-self-hosted-runner-for-org'     => [ [ 200 ], [], [], [ 'admin:org' ] ],
	'actions/remove-all-custom-labels-from-self-hosted-runner-for-repo'    => [ [ 200 ], [], [], [ 'repo' ] ],
	'actions/remove-custom-label-from-self-hosted-runner-for-org'          => [ [ 200 ], [], [], [ 'admin:org' ] ],
	'actions/remove-custom-label-from-self-hosted-runner-for-repo'         => [ [ 200 ], [], [], [ 'repo' ] ],
	'actions/remove-repo-access-to-self-hosted-runner-group-in-org'        => [ [ 204 ], [], [], [ 'admin:org' ] ],
	'actions/remove-selected-repo-from-org-variable'                       => [ [ 204 ], [], [], [ 'admin:org' ] ],
	'actions/remove-self-hosted-runner-from-group-for-org'                 => [ [ 204 ], [], [], [ 'admin:org' ] ],
	);

# Arguments for each POST method that GitHub would accept, sent to an
# organization or repository that doesn't exist
my %live = (
	actions_add_custom_labels_to_self_hosted_runner_for_org  => { org => $missing_org, runner_id => 1, labels => [ 'ghojo' ] },
	actions_add_custom_labels_to_self_hosted_runner_for_repo => { @missing_repo, runner_id => 1, labels => [ 'ghojo' ] },
	actions_approve_workflow_run                    => { @missing_repo, run_id => 1 },
	actions_cancel_workflow_run                     => { @missing_repo, run_id => 1 },
	actions_create_environment_variable             => { @missing_repo, environment_name => 'ghojo', name => 'GHOJO', value => 'ghojo' },
	actions_create_hosted_runner_for_org            => { org => $missing_org, name => 'ghojo', image => { id => 'ubuntu-latest', source => 'github' }, size => '4-core', runner_group_id => 1 },
	actions_create_org_actions_policy               => { org => $missing_org, name => 'ghojo', enforcement => 'disabled' },
	actions_create_org_variable                     => { org => $missing_org, name => 'GHOJO', value => 'ghojo', visibility => 'private' },
	actions_create_registration_token_for_org       => { org => $missing_org },
	actions_create_registration_token_for_repo      => { @missing_repo },
	actions_create_remove_token_for_org             => { org => $missing_org },
	actions_create_remove_token_for_repo            => { @missing_repo },
	actions_create_repo_actions_policy              => { @missing_repo, name => 'ghojo', enforcement => 'disabled' },
	actions_create_repo_variable                    => { @missing_repo, name => 'GHOJO', value => 'ghojo' },
	actions_create_self_hosted_runner_group_for_org => { org => $missing_org, name => 'ghojo' },
	actions_create_workflow_dispatch                => { @missing_repo, workflow_id => 'ghojo.yml', ref => 'main' },
	actions_force_cancel_workflow_run               => { @missing_repo, run_id => 1 },
	actions_generate_runner_jitconfig_for_org       => { org => $missing_org, name => 'ghojo', runner_group_id => 1, labels => [ 'self-hosted' ] },
	actions_generate_runner_jitconfig_for_repo      => { @missing_repo, name => 'ghojo', runner_group_id => 1, labels => [ 'self-hosted' ] },
	actions_re_run_job_for_workflow_run             => { @missing_repo, job_id => 1 },
	actions_re_run_workflow                         => { @missing_repo, run_id => 1 },
	actions_re_run_workflow_failed_jobs             => { @missing_repo, run_id => 1 },
	actions_review_custom_gates_for_run             => { @missing_repo, run_id => 1, environment_name => 'ghojo', state => 'rejected' },
	actions_review_pending_deployments_for_run      => { @missing_repo, run_id => 1, environment_ids => [ 1 ], state => 'rejected', comment => 'ghojo' },

	actions_delete_actions_cache_by_id                                   => { @missing_repo, cache_id => 1 },
	actions_delete_actions_cache_by_key                                  => { @missing_repo, key => 'ghojo' },
	actions_delete_artifact                                              => { @missing_repo, artifact_id => 1 },
	actions_delete_custom_image_from_org                                 => { org => $missing_org, image_definition_id => 1 },
	actions_delete_custom_image_version_from_org                         => { org => $missing_org, image_definition_id => 1, version => '1.0.0' },
	actions_delete_environment_variable                                  => { @missing_repo, environment_name => 'ghojo', name => 'GHOJO' },
	actions_delete_hosted_runner_for_org                                 => { org => $missing_org, hosted_runner_id => 1 },
	actions_delete_org_actions_policy                                    => { org => $missing_org, policy_id => 1 },
	actions_delete_org_variable                                          => { org => $missing_org, name => 'GHOJO' },
	actions_delete_repo_actions_policy                                   => { @missing_repo, policy_id => 1 },
	actions_delete_repo_variable                                         => { @missing_repo, name => 'GHOJO' },
	actions_delete_self_hosted_runner_from_org                           => { org => $missing_org, runner_id => 1 },
	actions_delete_self_hosted_runner_from_repo                          => { @missing_repo, runner_id => 1 },
	actions_delete_self_hosted_runner_group_from_org                     => { org => $missing_org, runner_group_id => 1 },
	actions_delete_workflow_run                                          => { @missing_repo, run_id => 1 },
	actions_delete_workflow_run_logs                                     => { @missing_repo, run_id => 1 },
	actions_disable_selected_repository_github_actions_organization      => { org => $missing_org, repository_id => 1 },
	actions_disable_selected_repository_self_hosted_runners_organization => { org => $missing_org, repository_id => 1 },
	actions_remove_all_custom_labels_from_self_hosted_runner_for_org     => { org => $missing_org, runner_id => 1 },
	actions_remove_all_custom_labels_from_self_hosted_runner_for_repo    => { @missing_repo, runner_id => 1 },
	actions_remove_custom_label_from_self_hosted_runner_for_org          => { org => $missing_org, runner_id => 1, name => 'ghojo' },
	actions_remove_custom_label_from_self_hosted_runner_for_repo         => { @missing_repo, runner_id => 1, name => 'ghojo' },
	actions_remove_repo_access_to_self_hosted_runner_group_in_org        => { org => $missing_org, runner_group_id => 1, repository_id => 1 },
	actions_remove_selected_repo_from_org_variable                       => { org => $missing_org, name => 'GHOJO', repository_id => 1 },
	actions_remove_self_hosted_runner_from_group_for_org                 => { org => $missing_org, runner_group_id => 1, runner_id => 1 },
	);

# A required body or query value to leave out of each method's arguments
my %drop = (
	actions_add_custom_labels_to_self_hosted_runner_for_org  => 'labels',
	actions_add_custom_labels_to_self_hosted_runner_for_repo => 'labels',
	actions_delete_actions_cache_by_key                      => 'key',
	actions_create_environment_variable             => 'value',
	actions_create_hosted_runner_for_org            => 'size',
	actions_create_org_actions_policy               => 'enforcement',
	actions_create_org_variable                     => 'visibility',
	actions_create_repo_actions_policy              => 'enforcement',
	actions_create_repo_variable                    => 'value',
	actions_create_self_hosted_runner_group_for_org => 'name',
	actions_create_workflow_dispatch                => 'ref',
	actions_generate_runner_jitconfig_for_org       => 'labels',
	actions_generate_runner_jitconfig_for_repo      => 'labels',
	actions_review_custom_gates_for_run             => 'environment_name',
	actions_review_pending_deployments_for_run      => 'comment',
	);

=item * sanity

The module loads.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * operations

The table has all 200 operations whose ids start with C<actions/>. The
C<actions> category's 8 C<oidc/> operations are in
L<Ghojo::Plumbing::Oidc>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 200, 'has 200 operations';
	is scalar( grep { ! m{\Aactions/} } @operations ), 0, 'every one is an actions operation';
	};

=item * implemented

Each of the 68 implemented operations has its method and path, every
key of a full entry, the scopes a private repository needs as well
(only where GitHub names them), the sets of body values it needs (only
for reviewing a run's custom deployment protection rules), what it
returns, the key of a list GitHub wraps in an object, one of its
success statuses, and an C<actions> doc link pinned to the API
version. It lists each placeholder in its path as a required path
parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns, $status ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, ( $any_of{$id} ? 'any_of' : () ), ( $private_scopes{$id} ? 'private_scopes' : () ) ], "$id has every key";
		is_deeply $endpoint->{private_scopes}, $private_scopes{$id}, "$id private_scopes";
		is_deeply $endpoint->{any_of}, $any_of{$id}, "$id any_of";
		is $endpoint->{returns}, $returns, "$id returns";
		is $endpoint->{list_key}, $list_key{$id}, "$id list_key";
		ok scalar( grep { $_ == $status } $endpoint->{success}->@* ), "$id succeeds with $status";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/actions/[\w-]+\?apiVersion=2026-03-10#}a, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * lists

Each operation that lists secrets comes in pages, keeps the list under
C<secrets>, and takes C<per_page> and C<page> as query parameters.

=cut

subtest 'lists' => sub {
	foreach my $id ( @lists ) {
		my $endpoint = $class->endpoints->{$id};
		ok $endpoint->{pages}, "$id comes in pages";
		is $endpoint->{list_key}, 'secrets', "$id list key";
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'query' } $endpoint->{parameters}->@* ],
			[ qw(per_page page) ],
			"$id query parameters";
		}
	};

=item * creates

Each operation that creates or updates a secret takes the encrypted
value and the key id as required body parameters, and succeeds with
201 when it creates and 204 when it updates.

=cut

subtest 'creates' => sub {
	foreach my $id ( @creates ) {
		my $endpoint = $class->endpoints->{$id};
		my %body = map { $_->{name} => $_ } grep { $_->{in} eq 'body' } $endpoint->{parameters}->@*;
		ok $body{encrypted_value}{required}, "$id requires encrypted_value";
		ok $body{key_id}{required}, "$id requires key_id";
		is_deeply $endpoint->{success}, [ 201, 204 ], "$id success statuses";
		}

	my $org = $class->endpoints->{'actions/create-or-update-org-secret'};
	my %body = map { $_->{name} => $_ } grep { $_->{in} eq 'body' } $org->{parameters}->@*;
	ok $body{visibility}{required}, 'org secret requires visibility';
	ok ! $body{selected_repository_ids}{required}, 'org secret does not require selected_repository_ids';
	};

=item * success

Each POST and DELETE operation succeeds with the statuses GitHub
lists. A POST succeeds with 200 or 201 for most, 202 for canceling a
run, which GitHub does later, and 204 for reviewing a run's custom
deployment protection rules. A DELETE succeeds with 204 for most, 200
for the ones that answer with the deleted caches or a runner's
remaining labels, and 202 for deleting a GitHub-hosted runner, which
GitHub does later.

=cut

subtest 'success' => sub {
	foreach my $id ( sort keys %sends ) {
		is_deeply $class->endpoints->{$id}{success}, $sends{$id}[0], "$id success statuses";
		}
	};

=item * body parameters

Each POST and DELETE operation lists what goes in its body, in
GitHub's order, and which of those it requires. No DELETE sends a
body.

=cut

subtest 'body parameters' => sub {
	foreach my $id ( sort keys %sends ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $sends{$id}[1], "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $sends{$id}[2], "$id required body parameters";
		}
	};

=item * scopes

Each POST and DELETE operation lists the classic token scopes GitHub
names for it. The Actions policy operations, reviewing a run's custom
deployment protection rules, deleting a GitHub-hosted runner, and
deleting a workflow run name none for every call.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %sends ) {
		is_deeply $class->endpoints->{$id}{scopes}, $sends{$id}[3], "$id scopes";
		}
	};

=item * validation

Without contacting GitHub, each POST method that leaves out a required
body value fails with L<Ghojo::Error::Validation>, as does deleting
caches by key without the C<key> query value, and so does
reviewing a run's custom deployment protection rules with neither a
C<state> nor a C<comment>.

=cut

subtest 'validation' => sub {
	require_ok 'Ghojo::Porcelain::Actions';
	my $tester = Local::Test::Ghojo->new->ghojo_ok;

	foreach my $method ( sort keys %drop ) {
		my %args = $live{$method}->%*;
		delete $args{ $drop{$method} };

		$tester
			->call_ok( $method => %args )
			->error_isa_ok( 'Ghojo::Error::Validation', "$method without $drop{$method}" );
		}

	my %args = $live{actions_review_custom_gates_for_run}->%*;
	delete $args{state};
	$tester
		->call_ok( actions_review_custom_gates_for_run => %args )
		->error_isa_ok( 'Ghojo::Error::Validation', 'actions_review_custom_gates_for_run without state or comment' );
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry
and C<stub>, and it lists each placeholder in its path as a required
path parameter. Only the hosted runner platforms are a C<list>, and
none has C<any_of>. An operation that needs C<repo> only for a private
repository has C<private_scopes>.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 132, 'has 132 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub', ( $listed{$id} ? 'list' : () ), ( $any_of{$id} ? 'any_of' : () ), ( $private_scopes{$id} ? 'private_scopes' : () ) ], "$id has every key and stub";
		is_deeply $endpoint->{any_of}, $any_of{$id}, "$id any_of";
		is_deeply $endpoint->{private_scopes}, $private_scopes{$id}, "$id private_scopes";
		ok $endpoint->{stub}, "$id is a stub";
		is !! $endpoint->{list}, !! $listed{$id}, "$id list";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * argument names

No operation has two parameters with the same name. The update-variable
operations take C<current_name> for the path and C<new_name>, sent to
GitHub as C<name>, for the body.

=cut

subtest 'argument names' => sub {
	foreach my $id ( sort keys $class->endpoints->%* ) {
		my %seen;
		my @repeated = grep { $seen{$_}++ } map { $_->{name} } $class->endpoints->{$id}{parameters}->@*;
		is_deeply \@repeated, [], "$id has no repeated parameter name";
		}

	foreach my $id ( qw(actions/update-environment-variable actions/update-org-variable actions/update-repo-variable) ) {
		my %parameters = map { $_->{name} => $_ } $class->endpoints->{$id}{parameters}->@*;
		is $parameters{current_name}{in}, 'path', "$id current_name is in the path";
		is $parameters{new_name}{in}, 'body', "$id new_name is in the body";
		is $parameters{new_name}{field}, 'name', "$id new_name goes as name";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Actions';
	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( actions_get_workflow => owner => 'octocat', repo => 'Hello-World', workflow_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * authenticated

With the token, Ghojo gets the test repository's public key for
Actions secrets, and can't find a secret that doesn't exist. Each POST
and DELETE method, sent to an organization or repository that doesn't
exist, gets a 404, so it changes nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	my $tester = Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'actions_get_repo_public_key' )
		->call_ok( actions_get_repo_public_key => owner => $owner, repo => $repo )
		->success_isa_ok( 'Ghojo::Type::Secret::PublicKey' )
		->objects_can_ok( [ qw(key key_id) ] )

		->can_call_ok( 'actions_get_repo_secret' )
		->call_ok( actions_get_repo_secret => owner => $owner, repo => $repo, secret_name => 'GHOJO_NO_SUCH_SECRET_' . time )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );

	foreach my $method ( sort keys %live ) {
		$tester
			->can_call_ok( $method )
			->call_ok( $method => $live{$method}->%* )
			->error_isa_ok( 'Ghojo::Error::NotFound', "$method finds nothing" )
			->http_status_is( 404, "$method HTTP status is 404" );
		}
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Actions>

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
