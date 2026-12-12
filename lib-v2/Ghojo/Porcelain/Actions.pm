package Ghojo::Porcelain::Actions;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Actions' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Actions - the friendly layer for GitHub Actions

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for GitHub Actions: the work that
takes several of the operations in L<Ghojo::Plumbing::Actions>.
L<Ghojo> loads it. It gives Ghojo a method for each operation in
L<Ghojo::Plumbing::Actions>, and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<actions_get_repo_secret_p>. The twin takes the same arguments and
returns a L<Mojo::Promise> that resolves to the same result. Every
method returns a result; see L<Ghojo::Engine> for the errors a result
can have.

=head2 Methods

=over 4

=item * actions_add_custom_labels_to_self_hosted_runner_for_org( org => ORG, runner_id => RUNNER_ID, labels => ARRAY_REF )

Add the custom labels in ARRAY_REF to an organization's self-hosted
runner. The success holds all of the runner's labels, as
L<Ghojo::Type::Runner::Label> objects.

=item * actions_add_custom_labels_to_self_hosted_runner_for_repo( owner => OWNER, repo => REPO, runner_id => RUNNER_ID, labels => ARRAY_REF )

Add the custom labels in ARRAY_REF to a repository's self-hosted
runner. The success holds all of the runner's labels, as
L<Ghojo::Type::Runner::Label> objects.

=item * actions_approve_workflow_run( owner => OWNER, repo => REPO, run_id => RUN_ID )

Approve a workflow run for a pull request from a fork. It succeeds
with no object.

=item * actions_cancel_workflow_run( owner => OWNER, repo => REPO, run_id => RUN_ID )

Cancel a workflow run. It succeeds with no object. GitHub cancels the
run later, so the run may still be going when this returns.

=item * actions_create_environment_variable( owner => OWNER, repo => REPO, environment_name => ENVIRONMENT, name => NAME, value => VALUE )

Create the environment's variable NAME with VALUE. It succeeds with no
object.

=item * actions_create_hosted_runner_for_org( org => ORG, name => NAME, image => HASH_REF, size => SIZE, runner_group_id => RUNNER_GROUP_ID [, maximum_runners => MAXIMUM_RUNNERS, enable_static_ip => BOOLEAN, image_gen => BOOLEAN ] )

Create a GitHub-hosted runner for an organization, as a
L<Ghojo::Type::Organization::HostedRunner>.

=item * actions_create_org_actions_policy( org => ORG, name => NAME, enforcement => ENFORCEMENT [, conditions => HASH_REF, rules => ARRAY_REF ] )

Create an Actions policy for an organization, as a
L<Ghojo::Type::Actions::Policy>.

=item * actions_create_org_variable( org => ORG, name => NAME, value => VALUE, visibility => VISIBILITY [, selected_repository_ids => ARRAY_REF ] )

Create the organization's variable NAME with VALUE. VISIBILITY says
which of the organization's repositories can use it. It succeeds with
no object.

=item * actions_create_registration_token_for_org( org => ORG )

Create a token to register a self-hosted runner with an organization,
as a L<Ghojo::Type::App::Installation::Token>. The token expires after
an hour.

=item * actions_create_registration_token_for_repo( owner => OWNER, repo => REPO )

Create a token to register a self-hosted runner with a repository, as
a L<Ghojo::Type::App::Installation::Token>. The token expires after an
hour.

=item * actions_create_remove_token_for_org( org => ORG )

Create a token to remove a self-hosted runner from an organization, as
a L<Ghojo::Type::App::Installation::Token>. The token expires after an
hour.

=item * actions_create_remove_token_for_repo( owner => OWNER, repo => REPO )

Create a token to remove a self-hosted runner from a repository, as a
L<Ghojo::Type::App::Installation::Token>. The token expires after an
hour.

=item * actions_create_repo_actions_policy( owner => OWNER, repo => REPO, name => NAME, enforcement => ENFORCEMENT [, conditions => HASH_REF, rules => ARRAY_REF ] )

Create an Actions policy for a repository, as a
L<Ghojo::Type::Actions::Policy>.

=item * actions_create_repo_variable( owner => OWNER, repo => REPO, name => NAME, value => VALUE )

Create the repository's variable NAME with VALUE. It succeeds with no
object.

=item * actions_create_self_hosted_runner_group_for_org( org => ORG, name => NAME [, visibility => VISIBILITY, selected_repository_ids => ARRAY_REF, runners => ARRAY_REF, allows_public_repositories => BOOLEAN, restricted_to_workflows => BOOLEAN, selected_workflows => ARRAY_REF, network_configuration_id => NETWORK_CONFIGURATION_ID ] )

Create a self-hosted runner group for an organization, as a
L<Ghojo::Type::Organization::RunnerGroup>.

=item * actions_create_workflow_dispatch( owner => OWNER, repo => REPO, workflow_id => WORKFLOW_ID, ref => REF [, inputs => HASH_REF ] )

Start a workflow on REF with a workflow dispatch event. WORKFLOW_ID is
the workflow's ID or its file name. The success holds a
L<Ghojo::Type::Repository::Workflow::DispatchResponse> with the new
run's ID and URLs.

=item * actions_delete_actions_cache_by_key( owner => OWNER, repo => REPO, key => KEY [, ref => REF ] )

Delete the repository's Actions caches with the cache key KEY, or only
those that also match REF, a full Git reference such as
C<refs/heads/main>. The success holds the deleted caches, as
L<Ghojo::Type::Repository::ActionsCache> objects.

=item * actions_delete_hosted_runner_for_org( org => ORG, hosted_runner_id => HOSTED_RUNNER_ID )

Delete one of an organization's GitHub-hosted runners. The success
holds the runner, as a L<Ghojo::Type::Organization::HostedRunner>.
GitHub deletes the runner later, so it may still exist when this
returns.

=item * actions_download_artifact( owner => OWNER, repo => REPO, artifact_id => ARTIFACT_ID, archive_format => ARCHIVE_FORMAT )

Download a workflow artifact. ARCHIVE_FORMAT must be C<zip>. The
success holds the file, as a L<Ghojo::Type::Download>.

=item * actions_download_job_logs_for_workflow_run( owner => OWNER, repo => REPO, job_id => JOB_ID )

Download the logs for a job in a workflow run. The success holds the
file, as a L<Ghojo::Type::Download>.

=item * actions_download_step_logs_for_workflow_run_job( owner => OWNER, repo => REPO, job_id => JOB_ID, step_number => STEP_NUMBER )

Download the logs for one step of a workflow run's job. The success
holds the file, as a L<Ghojo::Type::Download>.

=item * actions_download_workflow_run_attempt_logs( owner => OWNER, repo => REPO, run_id => RUN_ID, attempt_number => ATTEMPT_NUMBER )

Download the logs for one attempt of a workflow run. The success holds
the file, as a L<Ghojo::Type::Download>.

=item * actions_download_workflow_run_logs( owner => OWNER, repo => REPO, run_id => RUN_ID )

Download a workflow run's logs. The success holds the file, as a
L<Ghojo::Type::Download>.

=item * actions_force_cancel_workflow_run( owner => OWNER, repo => REPO, run_id => RUN_ID )

Force a workflow run to cancel, for a run that
C<actions_cancel_workflow_run> doesn't stop. It succeeds with no
object. GitHub cancels the run later, so the run may still be going
when this returns.

=item * actions_generate_runner_jitconfig_for_org( org => ORG, name => NAME, runner_group_id => RUNNER_GROUP_ID, labels => ARRAY_REF [, work_folder => WORK_FOLDER ] )

Create the configuration for a just-in-time runner for an
organization, as a L<Ghojo::Type::Runner::JitConfig>.

=item * actions_generate_runner_jitconfig_for_repo( owner => OWNER, repo => REPO, name => NAME, runner_group_id => RUNNER_GROUP_ID, labels => ARRAY_REF [, work_folder => WORK_FOLDER ] )

Create the configuration for a just-in-time runner for a repository,
as a L<Ghojo::Type::Runner::JitConfig>.

=item * actions_get_actions_cache_retention_limit_for_enterprise( enterprise => ENTERPRISE )

Get an enterprise's Actions cache retention limit, as a
L<Ghojo::Type::Enterprise::ActionsCacheRetentionLimit>.

=item * actions_get_actions_cache_retention_limit_for_organization( org => ORG )

Get an organization's Actions cache retention limit, as a
L<Ghojo::Type::Organization::ActionsCacheRetentionLimit>.

=item * actions_get_actions_cache_retention_limit_for_repository( owner => OWNER, repo => REPO )

Get a repository's Actions cache retention limit, as a
L<Ghojo::Type::Repository::ActionsCacheRetentionLimit>.

=item * actions_get_actions_cache_storage_limit_for_enterprise( enterprise => ENTERPRISE )

Get an enterprise's Actions cache storage limit, as a
L<Ghojo::Type::Enterprise::ActionsCacheStorageLimit>.

=item * actions_get_actions_cache_storage_limit_for_organization( org => ORG )

Get an organization's Actions cache storage limit, as a
L<Ghojo::Type::Organization::ActionsCacheStorageLimit>.

=item * actions_get_actions_cache_storage_limit_for_repository( owner => OWNER, repo => REPO )

Get a repository's Actions cache storage limit, as a
L<Ghojo::Type::Repository::ActionsCacheStorageLimit>.

=item * actions_get_actions_cache_usage( owner => OWNER, repo => REPO )

Get a repository's Actions cache usage, as a
L<Ghojo::Type::Repository::ActionsCacheUsage>.

=item * actions_get_actions_cache_usage_for_org( org => ORG )

Get an organization's Actions cache usage, as a
L<Ghojo::Type::Actions::CacheUsageOrgEnterprise>.

=item * actions_get_allowed_actions_organization( org => ORG )

Get the actions and reusable workflows an organization allows, as a
L<Ghojo::Type::Actions::SelectedActions>.

=item * actions_get_allowed_actions_repository( owner => OWNER, repo => REPO )

Get the actions and reusable workflows a repository allows, as a
L<Ghojo::Type::Actions::SelectedActions>.

=item * actions_get_artifact( owner => OWNER, repo => REPO, artifact_id => ARTIFACT_ID )

Get a workflow artifact, as a
L<Ghojo::Type::Repository::Workflow::Run::Artifact>.

=item * actions_get_artifact_and_log_retention_settings_organization( org => ORG )

Get an organization's artifact and log retention settings, as a
L<Ghojo::Type::Actions::ArtifactAndLogRetention>.

=item * actions_get_artifact_and_log_retention_settings_repository( owner => OWNER, repo => REPO )

Get a repository's artifact and log retention settings, as a
L<Ghojo::Type::Actions::ArtifactAndLogRetention>.

=item * actions_get_concurrency_group_for_repository( owner => OWNER, repo => REPO, concurrency_group_name => CONCURRENCY_GROUP_NAME [, ahead_of_run => AHEAD_OF_RUN, ahead_of_job => AHEAD_OF_JOB ] )

Get one of a repository's concurrency groups, with everything in its
queue, as a L<Ghojo::Type::Repository::ConcurrencyGroup>. Give
AHEAD_OF_RUN, a workflow run ID, or AHEAD_OF_JOB, a job ID, but not
both, to get only what is ahead of that run or job, and the run or job
itself last.

=item * actions_get_custom_image_for_org( org => ORG, image_definition_id => IMAGE_DEFINITION_ID )

Get one of an organization's custom runner images, as a
L<Ghojo::Type::Organization::HostedRunner::CustomImage>.

=item * actions_get_custom_image_version_for_org( org => ORG, image_definition_id => IMAGE_DEFINITION_ID, version => VERSION )

Get a version of one of an organization's custom runner images, as a
L<Ghojo::Type::Organization::HostedRunner::CustomImage::Version>.

=item * actions_get_custom_oidc_sub_claim_for_repo( owner => OWNER, repo => REPO )

Get a repository's customization template for the OIDC subject claim,
as a L<Ghojo::Type::Repository::OidcCustomSub>.

=item * actions_get_environment_public_key( owner => OWNER, repo => REPO, environment_name => ENVIRONMENT )

Get the key that encrypts the environment's Actions secrets, as a
L<Ghojo::Type::Secret::PublicKey>.

=item * actions_get_environment_secret( owner => OWNER, repo => REPO, environment_name => ENVIRONMENT, secret_name => NAME )

Get the environment's Actions secret NAME, without its value, as a
L<Ghojo::Type::Secret>.

=item * actions_get_environment_variable( owner => OWNER, repo => REPO, environment_name => ENVIRONMENT, name => NAME )

Get the environment's variable NAME, as a L<Ghojo::Type::Variable>.

=item * actions_get_fork_pr_contributor_approval_permissions_organization( org => ORG )

Get an organization's approval settings for workflow runs from fork
pull request contributors, as a
L<Ghojo::Type::Actions::ForkPrContributorApproval>.

=item * actions_get_fork_pr_contributor_approval_permissions_repository( owner => OWNER, repo => REPO )

Get a repository's approval settings for workflow runs from fork pull
request contributors, as a
L<Ghojo::Type::Actions::ForkPrContributorApproval>.

=item * actions_get_github_actions_default_workflow_permissions_organization( org => ORG )

Get an organization's default workflow permissions, as a
L<Ghojo::Type::Actions::DefaultWorkflowPermissions>.

=item * actions_get_github_actions_default_workflow_permissions_repository( owner => OWNER, repo => REPO )

Get a repository's default workflow permissions, as a
L<Ghojo::Type::Actions::DefaultWorkflowPermissions>.

=item * actions_get_github_actions_permissions_organization( org => ORG )

Get an organization's GitHub Actions permissions, as a
L<Ghojo::Type::Organization::ActionsPermissions>.

=item * actions_get_github_actions_permissions_repository( owner => OWNER, repo => REPO )

Get a repository's GitHub Actions permissions, as a
L<Ghojo::Type::Repository::ActionsPermissions>.

=item * actions_get_hosted_runner_for_org( org => ORG, hosted_runner_id => HOSTED_RUNNER_ID )

Get one of an organization's GitHub-hosted runners, as a
L<Ghojo::Type::Organization::HostedRunner>.

=item * actions_get_hosted_runners_github_owned_images_for_org( org => ORG )

Get the GitHub-owned images for an organization's GitHub-hosted
runners. The success holds the images, as
L<Ghojo::Type::Organization::HostedRunner::CuratedImage> objects.

=item * actions_get_hosted_runners_limits_for_org( org => ORG )

Get the limits on an organization's GitHub-hosted runners, as a
L<Ghojo::Type::Organization::HostedRunner::Limits>.

=item * actions_get_hosted_runners_machine_specs_for_org( org => ORG )

Get the machine specs for an organization's GitHub-hosted runners. The
success holds the specs, as
L<Ghojo::Type::Organization::HostedRunner::MachineSpec> objects.

=item * actions_get_hosted_runners_partner_images_for_org( org => ORG )

Get the partner images for an organization's GitHub-hosted runners.
The success holds the images, as
L<Ghojo::Type::Organization::HostedRunner::CuratedImage> objects.

=item * actions_get_hosted_runners_platforms_for_org( org => ORG )

Get the platforms for an organization's GitHub-hosted runners. The
success holds the platform names, as L<Ghojo::Type::Value::String>
objects.

=item * actions_get_job_for_workflow_run( owner => OWNER, repo => REPO, job_id => JOB_ID )

Get a job in a workflow run, as a
L<Ghojo::Type::Repository::Workflow::Run::Job>.

=item * actions_get_org_actions_policy( org => ORG, policy_id => POLICY_ID )

Get one of an organization's Actions policies, as a
L<Ghojo::Type::Actions::Policy>.

=item * actions_get_org_public_key( org => ORG )

Get the key that encrypts the organization's Actions secrets, as a
L<Ghojo::Type::Secret::PublicKey>.

=item * actions_get_org_secret( org => ORG, secret_name => NAME )

Get the organization's Actions secret NAME, without its value, as a
L<Ghojo::Type::Secret>.

=item * actions_get_org_variable( org => ORG, name => NAME )

Get the organization's variable NAME, as a L<Ghojo::Type::Variable>.

=item * actions_get_pending_deployments_for_run( owner => OWNER, repo => REPO, run_id => RUN_ID )

Get the deployments a workflow run is waiting on. The success holds
them, as L<Ghojo::Type::Repository::Workflow::Run::PendingDeployment>
objects.

=item * actions_get_private_repo_fork_pr_workflows_settings_organization( org => ORG )

Get an organization's settings for fork pull request workflows in
private repositories, as a
L<Ghojo::Type::Actions::ForkPrWorkflowsPrivateRepos>.

=item * actions_get_private_repo_fork_pr_workflows_settings_repository( owner => OWNER, repo => REPO )

Get a private repository's settings for fork pull request workflows,
as a L<Ghojo::Type::Actions::ForkPrWorkflowsPrivateRepos>.

=item * actions_get_repo_actions_policy( owner => OWNER, repo => REPO, policy_id => POLICY_ID )

Get one of a repository's Actions policies, as a
L<Ghojo::Type::Actions::Policy>.

=item * actions_get_repo_public_key( owner => OWNER, repo => REPO )

Get the key that encrypts the repository's Actions secrets, as a
L<Ghojo::Type::Secret::PublicKey>.

=item * actions_get_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME )

Get the repository's Actions secret NAME, without its value, as a
L<Ghojo::Type::Secret>.

=item * actions_get_repo_variable( owner => OWNER, repo => REPO, name => NAME )

Get the repository's variable NAME, as a L<Ghojo::Type::Variable>.

=item * actions_get_reviews_for_run( owner => OWNER, repo => REPO, run_id => RUN_ID )

Get a workflow run's review history. The success holds the reviews, as
L<Ghojo::Type::Repository::Workflow::Run::EnvironmentApproval>
objects.

=item * actions_get_runner_version_deprecation_for_org( org => ORG, version => VERSION )

Get the end-of-life schedule for a runner version in an organization,
as a L<Ghojo::Type::Runner::VersionDeprecation>.

=item * actions_get_runner_version_deprecation_for_repo( owner => OWNER, repo => REPO, version => VERSION )

Get the end-of-life schedule for a runner version in a repository, as
a L<Ghojo::Type::Runner::VersionDeprecation>.

=item * actions_get_self_hosted_runner_for_org( org => ORG, runner_id => RUNNER_ID )

Get one of an organization's self-hosted runners, as a
L<Ghojo::Type::Runner>.

=item * actions_get_self_hosted_runner_for_repo( owner => OWNER, repo => REPO, runner_id => RUNNER_ID )

Get one of a repository's self-hosted runners, as a
L<Ghojo::Type::Runner>.

=item * actions_get_self_hosted_runner_group_for_org( org => ORG, runner_group_id => RUNNER_GROUP_ID )

Get one of an organization's self-hosted runner groups, as a
L<Ghojo::Type::Organization::RunnerGroup>.

=item * actions_get_self_hosted_runners_permissions_organization( org => ORG )

Get an organization's self-hosted runner settings, as a
L<Ghojo::Type::Organization::SelfHostedRunnersSettings>.

=item * actions_get_workflow( owner => OWNER, repo => REPO, workflow_id => WORKFLOW_ID )

Get a workflow, as a L<Ghojo::Type::Repository::Workflow>.
WORKFLOW_ID is the workflow's ID or its file name.

=item * actions_get_workflow_access_to_repository( owner => OWNER, repo => REPO )

Get how much access workflows outside a repository have to it, as a
L<Ghojo::Type::Repository::WorkflowAccess>.

=item * actions_get_workflow_run( owner => OWNER, repo => REPO, run_id => RUN_ID [, exclude_pull_requests => BOOLEAN ] )

Get a workflow run, as a L<Ghojo::Type::Repository::Workflow::Run>.

=item * actions_get_workflow_run_attempt( owner => OWNER, repo => REPO, run_id => RUN_ID, attempt_number => ATTEMPT_NUMBER [, exclude_pull_requests => BOOLEAN ] )

Get one attempt of a workflow run, as a
L<Ghojo::Type::Repository::Workflow::Run>.

=item * actions_get_workflow_run_usage( owner => OWNER, repo => REPO, run_id => RUN_ID )

Get a workflow run's billable time and total time, as a
L<Ghojo::Type::Repository::Workflow::Run::Usage>. GitHub is closing
this operation down, so it may stop working.

=item * actions_get_workflow_usage( owner => OWNER, repo => REPO, workflow_id => WORKFLOW_ID )

Get a workflow's billable time in the current billing cycle, as a
L<Ghojo::Type::Repository::Workflow::Usage>. WORKFLOW_ID is the
workflow's ID or its file name. GitHub is closing this operation down,
so it may stop working.

=item * actions_list_custom_image_versions_for_org( org => ORG, image_definition_id => IMAGE_DEFINITION_ID )

List the versions of one of an organization's custom runner images,
as L<Ghojo::Type::Organization::HostedRunner::CustomImage::Version>
objects.

=item * actions_list_custom_images_for_org( org => ORG )

List an organization's custom runner images, as
L<Ghojo::Type::Organization::HostedRunner::CustomImage> objects.

=item * actions_list_environment_secrets( owner => OWNER, repo => REPO, environment_name => ENVIRONMENT [, per_page => COUNT, page => PAGE ] )

List the environment's Actions secrets, without their values, as a
list of L<Ghojo::Type::Secret> objects.

=item * actions_list_labels_for_self_hosted_runner_for_org( org => ORG, runner_id => RUNNER_ID )

List the labels on an organization's self-hosted runner, as
L<Ghojo::Type::Runner::Label> objects.

=item * actions_list_labels_for_self_hosted_runner_for_repo( owner => OWNER, repo => REPO, runner_id => RUNNER_ID )

List the labels on a repository's self-hosted runner, as
L<Ghojo::Type::Runner::Label> objects.

=item * actions_list_org_secrets( org => ORG [, per_page => COUNT, page => PAGE ] )

List the organization's Actions secrets, without their values, as a
list of L<Ghojo::Type::Secret> objects.

=item * actions_list_repo_organization_secrets( owner => OWNER, repo => REPO [, per_page => COUNT, page => PAGE ] )

List the organization Actions secrets the repository can use, without
their values, as a list of L<Ghojo::Type::Secret> objects.

=item * actions_list_repo_secrets( owner => OWNER, repo => REPO [, per_page => COUNT, page => PAGE ] )

List the repository's Actions secrets, without their values, as a
list of L<Ghojo::Type::Secret> objects.

=item * actions_list_runner_applications_for_org( org => ORG )

List the runner applications an organization can download, as
L<Ghojo::Type::Runner::Application> objects.

=item * actions_list_runner_applications_for_repo( owner => OWNER, repo => REPO )

List the runner applications a repository can download, as
L<Ghojo::Type::Runner::Application> objects.

=item * actions_re_run_job_for_workflow_run( owner => OWNER, repo => REPO, job_id => JOB_ID [, enable_debug_logging => BOOLEAN, enable_debugger => BOOLEAN ] )

Re-run a job, and the jobs that depend on it, in a workflow run. It
succeeds with no object.

=item * actions_re_run_workflow( owner => OWNER, repo => REPO, run_id => RUN_ID [, enable_debug_logging => BOOLEAN ] )

Re-run a workflow run. It succeeds with no object.

=item * actions_re_run_workflow_failed_jobs( owner => OWNER, repo => REPO, run_id => RUN_ID [, enable_debug_logging => BOOLEAN ] )

Re-run the failed jobs, and the jobs that depend on them, in a
workflow run. It succeeds with no object.

=item * actions_remove_all_custom_labels_from_self_hosted_runner_for_org( org => ORG, runner_id => RUNNER_ID )

Remove all custom labels from an organization's self-hosted runner.
The success holds the runner's remaining read-only labels, as
L<Ghojo::Type::Runner::Label> objects.

=item * actions_remove_all_custom_labels_from_self_hosted_runner_for_repo( owner => OWNER, repo => REPO, runner_id => RUNNER_ID )

Remove all custom labels from a repository's self-hosted runner. The
success holds the runner's remaining read-only labels, as
L<Ghojo::Type::Runner::Label> objects.

=item * actions_remove_custom_label_from_self_hosted_runner_for_org( org => ORG, runner_id => RUNNER_ID, name => NAME )

Remove the custom label NAME from an organization's self-hosted
runner. The success holds the runner's remaining labels, as
L<Ghojo::Type::Runner::Label> objects.

=item * actions_remove_custom_label_from_self_hosted_runner_for_repo( owner => OWNER, repo => REPO, runner_id => RUNNER_ID, name => NAME )

Remove the custom label NAME from a repository's self-hosted runner.
The success holds the runner's remaining labels, as
L<Ghojo::Type::Runner::Label> objects.

=item * actions_review_pending_deployments_for_run( owner => OWNER, repo => REPO, run_id => RUN_ID, environment_ids => ARRAY_REF, state => STATE, comment => COMMENT )

Approve or reject the deployments a workflow run is waiting on. STATE
is C<approved> or C<rejected>. The success holds the deployments, as
L<Ghojo::Type::Repository::Deployment> objects.

=item * actions_set_custom_labels_for_self_hosted_runner_for_org( org => ORG, runner_id => RUNNER_ID, labels => ARRAY_REF )

Replace the custom labels on an organization's self-hosted runner with
the labels in ARRAY_REF. An empty ARRAY_REF removes them all. The
success holds all of the runner's labels, as
L<Ghojo::Type::Runner::Label> objects.

=item * actions_set_custom_labels_for_self_hosted_runner_for_repo( owner => OWNER, repo => REPO, runner_id => RUNNER_ID, labels => ARRAY_REF )

Replace the custom labels on a repository's self-hosted runner with
the labels in ARRAY_REF. An empty ARRAY_REF removes them all. The
success holds all of the runner's labels, as
L<Ghojo::Type::Runner::Label> objects.

=item * actions_set_custom_oidc_sub_claim_for_repo( owner => OWNER, repo => REPO, use_default => BOOLEAN [, include_claim_keys => ARRAY_REF, use_immutable_subject => BOOLEAN ] )

Set a repository's customization template for the OIDC subject claim.
It succeeds with no object.

=item * actions_update_hosted_runner_for_org( org => ORG, hosted_runner_id => HOSTED_RUNNER_ID [, name => NAME, runner_group_id => RUNNER_GROUP_ID, maximum_runners => MAXIMUM_RUNNERS, enable_static_ip => BOOLEAN, size => SIZE, image_source => IMAGE_SOURCE, image_id => IMAGE_ID, image_version => IMAGE_VERSION, image_gen => BOOLEAN ] )

Update one of an organization's GitHub-hosted runners. The success
holds the runner, as a L<Ghojo::Type::Organization::HostedRunner>.

=item * actions_update_org_actions_policy( org => ORG, policy_id => POLICY_ID [, name => NAME, enforcement => ENFORCEMENT, conditions => HASH_REF, rules => ARRAY_REF ] )

Update one of an organization's Actions policies, as a
L<Ghojo::Type::Actions::Policy>.

=item * actions_update_repo_actions_policy( owner => OWNER, repo => REPO, policy_id => POLICY_ID [, name => NAME, enforcement => ENFORCEMENT, conditions => HASH_REF, rules => ARRAY_REF ] )

Update one of a repository's Actions policies, as a
L<Ghojo::Type::Actions::Policy>.

=item * actions_update_self_hosted_runner_group_for_org( org => ORG, runner_group_id => RUNNER_GROUP_ID, name => NAME [, visibility => VISIBILITY, allows_public_repositories => BOOLEAN, restricted_to_workflows => BOOLEAN, selected_workflows => ARRAY_REF, network_configuration_id => NETWORK_CONFIGURATION_ID ] )

Update one of an organization's self-hosted runner groups. The
success holds the group, as a L<Ghojo::Type::Organization::RunnerGroup>.

=back

Each of these succeeds with no object. This response returns no
message body.

=over 4

=item * actions_add_repo_access_to_self_hosted_runner_group_in_org( org => ORG, runner_group_id => RUNNER_GROUP_ID, repository_id => REPOSITORY_ID )

Give a repository access to an organization's self-hosted runner
group. The group's visibility must be C<selected>.

=item * actions_add_selected_repo_to_org_secret( org => ORG, secret_name => NAME, repository_id => ID )

Give the repository with ID access to the organization's Actions
secret NAME.

=item * actions_add_selected_repo_to_org_variable( org => ORG, name => NAME, repository_id => REPOSITORY_ID )

Give a repository access to the organization's variable NAME. The
variable's visibility must be C<selected>.

=item * actions_add_self_hosted_runner_to_group_for_org( org => ORG, runner_group_id => RUNNER_GROUP_ID, runner_id => RUNNER_ID )

Add a self-hosted runner to an organization's runner group.

=item * actions_create_or_update_environment_secret( owner => OWNER, repo => REPO, environment_name => ENVIRONMENT, secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID )

Create or update the environment's Actions secret NAME. VALUE must
already be encrypted with the environment's public key, and KEY_ID
names that key.

=item * actions_create_or_update_org_secret( org => ORG, secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID, visibility => VISIBILITY [, selected_repository_ids => ARRAY_REF ] )

Create or update the organization's Actions secret NAME. VALUE must
already be encrypted with the organization's public key, and KEY_ID
names that key. VISIBILITY says which of the organization's
repositories can use the secret.

=item * actions_create_or_update_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID )

Create or update the repository's Actions secret NAME. VALUE must
already be encrypted with the repository's public key, and KEY_ID
names that key.

=item * actions_delete_actions_cache_by_id( owner => OWNER, repo => REPO, cache_id => CACHE_ID )

Delete one of a repository's Actions caches by its ID.

=item * actions_delete_artifact( owner => OWNER, repo => REPO, artifact_id => ARTIFACT_ID )

Delete a workflow artifact.

=item * actions_delete_custom_image_from_org( org => ORG, image_definition_id => IMAGE_DEFINITION_ID )

Delete one of an organization's custom runner images.

=item * actions_delete_custom_image_version_from_org( org => ORG, image_definition_id => IMAGE_DEFINITION_ID, version => VERSION )

Delete a version of one of an organization's custom runner images.
VERSION looks like C<1.0.0>.

=item * actions_delete_environment_secret( owner => OWNER, repo => REPO, environment_name => ENVIRONMENT, secret_name => NAME )

Delete the environment's Actions secret NAME.

=item * actions_delete_environment_variable( owner => OWNER, repo => REPO, environment_name => ENVIRONMENT, name => NAME )

Delete the environment's variable NAME.

=item * actions_delete_org_actions_policy( org => ORG, policy_id => POLICY_ID )

Delete one of an organization's Actions policies.

=item * actions_delete_org_secret( org => ORG, secret_name => NAME )

Delete the organization's Actions secret NAME.

=item * actions_delete_org_variable( org => ORG, name => NAME )

Delete the organization's variable NAME.

=item * actions_delete_repo_actions_policy( owner => OWNER, repo => REPO, policy_id => POLICY_ID )

Delete one of a repository's Actions policies.

=item * actions_delete_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME )

Delete the repository's Actions secret NAME.

=item * actions_delete_repo_variable( owner => OWNER, repo => REPO, name => NAME )

Delete the repository's variable NAME.

=item * actions_delete_self_hosted_runner_from_org( org => ORG, runner_id => RUNNER_ID )

Remove a self-hosted runner from an organization, even when its
machine no longer exists.

=item * actions_delete_self_hosted_runner_from_repo( owner => OWNER, repo => REPO, runner_id => RUNNER_ID )

Remove a self-hosted runner from a repository, even when its machine
no longer exists.

=item * actions_delete_self_hosted_runner_group_from_org( org => ORG, runner_group_id => RUNNER_GROUP_ID )

Delete one of an organization's self-hosted runner groups.

=item * actions_delete_workflow_run( owner => OWNER, repo => REPO, run_id => RUN_ID )

Delete a workflow run.

=item * actions_delete_workflow_run_logs( owner => OWNER, repo => REPO, run_id => RUN_ID )

Delete all of a workflow run's logs.

=item * actions_disable_selected_repository_github_actions_organization( org => ORG, repository_id => REPOSITORY_ID )

Remove a repository from the ones that can use GitHub Actions in an
organization. The organization must allow Actions only in selected
repositories.

=item * actions_disable_selected_repository_self_hosted_runners_organization( org => ORG, repository_id => REPOSITORY_ID )

Remove a repository from the ones that can use an organization's
self-hosted runners.

=item * actions_disable_workflow( owner => OWNER, repo => REPO, workflow_id => WORKFLOW_ID )

Disable a workflow. WORKFLOW_ID is the workflow's ID or its file name.

=item * actions_enable_selected_repository_github_actions_organization( org => ORG, repository_id => REPOSITORY_ID )

Add a repository to the ones that can use GitHub Actions in an
organization. The organization must allow Actions only in selected
repositories.

=item * actions_enable_selected_repository_self_hosted_runners_organization( org => ORG, repository_id => REPOSITORY_ID )

Add a repository to the ones that can use an organization's
self-hosted runners.

=item * actions_enable_workflow( owner => OWNER, repo => REPO, workflow_id => WORKFLOW_ID )

Enable a workflow. WORKFLOW_ID is the workflow's ID or its file name.

=item * actions_remove_repo_access_to_self_hosted_runner_group_in_org( org => ORG, runner_group_id => RUNNER_GROUP_ID, repository_id => REPOSITORY_ID )

Take away a repository's access to an organization's self-hosted
runner group. The group's visibility must be C<selected>.

=item * actions_remove_selected_repo_from_org_secret( org => ORG, secret_name => NAME, repository_id => ID )

Take away the repository's access to the organization's Actions
secret NAME.

=item * actions_remove_selected_repo_from_org_variable( org => ORG, name => NAME, repository_id => REPOSITORY_ID )

Take away a repository's access to the organization's variable NAME.
The variable's visibility must be C<selected>.

=item * actions_remove_self_hosted_runner_from_group_for_org( org => ORG, runner_group_id => RUNNER_GROUP_ID, runner_id => RUNNER_ID )

Remove a self-hosted runner from an organization's runner group. The
runner goes back to the default group.

=item * actions_review_custom_gates_for_run( owner => OWNER, repo => REPO, run_id => RUN_ID, environment_name => ENVIRONMENT [, state => STATE, comment => COMMENT ] )

Review the custom deployment protection rules for a workflow run in
ENVIRONMENT. It needs at least one of STATE, C<approved> or
C<rejected>, and COMMENT.

=item * actions_set_actions_cache_retention_limit_for_enterprise( enterprise => ENTERPRISE [, max_cache_retention_days => MAX_CACHE_RETENTION_DAYS ] )

Set the most days an enterprise's repositories may keep Actions
caches.

=item * actions_set_actions_cache_retention_limit_for_organization( org => ORG [, max_cache_retention_days => MAX_CACHE_RETENTION_DAYS ] )

Set the most days an organization's repositories may keep Actions
caches.

=item * actions_set_actions_cache_retention_limit_for_repository( owner => OWNER, repo => REPO [, max_cache_retention_days => MAX_CACHE_RETENTION_DAYS ] )

Set the most days a repository keeps Actions caches.

=item * actions_set_actions_cache_storage_limit_for_enterprise( enterprise => ENTERPRISE [, max_cache_size_gb => MAX_CACHE_SIZE_GB ] )

Set the most gigabytes of Actions caches each of an enterprise's
repositories may keep.

=item * actions_set_actions_cache_storage_limit_for_organization( org => ORG [, max_cache_size_gb => MAX_CACHE_SIZE_GB ] )

Set the most gigabytes of Actions caches each of an organization's
repositories may keep.

=item * actions_set_actions_cache_storage_limit_for_repository( owner => OWNER, repo => REPO [, max_cache_size_gb => MAX_CACHE_SIZE_GB ] )

Set the most gigabytes of Actions caches a repository keeps.

=item * actions_set_allowed_actions_organization( org => ORG [, github_owned_allowed => BOOLEAN, verified_allowed => BOOLEAN, patterns_allowed => ARRAY_REF ] )

Set the actions and reusable workflows an organization allows. The
organization's C<allowed_actions> policy must be C<selected>.

=item * actions_set_allowed_actions_repository( owner => OWNER, repo => REPO [, github_owned_allowed => BOOLEAN, verified_allowed => BOOLEAN, patterns_allowed => ARRAY_REF ] )

Set the actions and reusable workflows a repository allows. The
repository's C<allowed_actions> policy must be C<selected>.

=item * actions_set_artifact_and_log_retention_settings_organization( org => ORG, days => DAYS )

Set how many days an organization keeps artifacts, logs, checks,
workflow runs and commit statuses.

=item * actions_set_artifact_and_log_retention_settings_repository( owner => OWNER, repo => REPO, days => DAYS )

Set how many days a repository keeps artifacts, logs, checks,
workflow runs and commit statuses.

=item * actions_set_fork_pr_contributor_approval_permissions_organization( org => ORG, approval_policy => APPROVAL_POLICY )

Set when workflow runs from fork pull request contributors in an
organization need a maintainer's approval.

=item * actions_set_fork_pr_contributor_approval_permissions_repository( owner => OWNER, repo => REPO, approval_policy => APPROVAL_POLICY )

Set when workflow runs from fork pull request contributors in a
repository need a maintainer's approval.

=item * actions_set_github_actions_default_workflow_permissions_organization( org => ORG [, default_workflow_permissions => DEFAULT_WORKFLOW_PERMISSIONS, can_approve_pull_request_reviews => BOOLEAN ] )

Set an organization's default permissions for the C<GITHUB_TOKEN>, and
whether GitHub Actions can approve pull requests.

=item * actions_set_github_actions_default_workflow_permissions_repository( owner => OWNER, repo => REPO [, default_workflow_permissions => DEFAULT_WORKFLOW_PERMISSIONS, can_approve_pull_request_reviews => BOOLEAN ] )

Set a repository's default permissions for the C<GITHUB_TOKEN>, and
whether GitHub Actions can approve pull requests.

=item * actions_set_github_actions_permissions_organization( org => ORG, enabled_repositories => ENABLED_REPOSITORIES [, allowed_actions => ALLOWED_ACTIONS, sha_pinning_required => BOOLEAN ] )

Set which of an organization's repositories can use GitHub Actions,
and which actions they may run.

=item * actions_set_github_actions_permissions_repository( owner => OWNER, repo => REPO, enabled => BOOLEAN [, allowed_actions => ALLOWED_ACTIONS, sha_pinning_required => BOOLEAN ] )

Set whether a repository can use GitHub Actions, and which actions it
may run.

=item * actions_set_private_repo_fork_pr_workflows_settings_organization( org => ORG, run_workflows_from_fork_pull_requests => BOOLEAN [, send_write_tokens_to_workflows => BOOLEAN, send_secrets_and_variables => BOOLEAN, require_approval_for_fork_pr_workflows => BOOLEAN ] )

Set an organization's settings for fork pull request workflows in
private repositories.

=item * actions_set_private_repo_fork_pr_workflows_settings_repository( owner => OWNER, repo => REPO, run_workflows_from_fork_pull_requests => BOOLEAN [, send_write_tokens_to_workflows => BOOLEAN, send_secrets_and_variables => BOOLEAN, require_approval_for_fork_pr_workflows => BOOLEAN ] )

Set a private repository's settings for fork pull request workflows.

=item * actions_set_repo_access_to_self_hosted_runner_group_in_org( org => ORG, runner_group_id => RUNNER_GROUP_ID, selected_repository_ids => ARRAY_REF )

Replace the list of repositories that can use an organization's
self-hosted runner group with the repositories with those IDs.

=item * actions_set_selected_repos_for_org_secret( org => ORG, secret_name => NAME, selected_repository_ids => ARRAY_REF )

Replace the list of repositories that can use the organization's
Actions secret NAME with the repositories with those IDs.

=item * actions_set_selected_repos_for_org_variable( org => ORG, name => NAME, selected_repository_ids => ARRAY_REF )

Replace the list of repositories that can use the organization's
variable NAME with the repositories with those IDs. The variable's
visibility must be C<selected>.

=item * actions_set_selected_repositories_enabled_github_actions_organization( org => ORG, selected_repository_ids => ARRAY_REF )

Replace the list of repositories that can use GitHub Actions in an
organization with the repositories with those IDs. The organization
must allow Actions only in selected repositories.

=item * actions_set_selected_repositories_self_hosted_runners_organization( org => ORG, selected_repository_ids => ARRAY_REF )

Replace the list of repositories that can use an organization's
self-hosted runners with the repositories with those IDs.

=item * actions_set_self_hosted_runners_in_group_for_org( org => ORG, runner_group_id => RUNNER_GROUP_ID, runners => ARRAY_REF )

Replace the self-hosted runners in an organization's runner group with
the runners whose IDs are in ARRAY_REF.

=item * actions_set_self_hosted_runners_permissions_organization( org => ORG, enabled_repositories => ENABLED_REPOSITORIES )

Set which of an organization's repositories can use self-hosted
runners: C<all>, C<selected> or C<none>.

=item * actions_set_workflow_access_to_repository( owner => OWNER, repo => REPO, access_level => ACCESS_LEVEL )

Set how much access workflows outside a private repository have to
its actions and reusable workflows: C<none>, C<user> or
C<organization>.

=item * actions_update_environment_variable( owner => OWNER, repo => REPO, environment_name => ENVIRONMENT, current_name => NAME [, new_name => NEW_NAME, value => VALUE ] )

Update the environment's variable NAME. NEW_NAME renames it.

=item * actions_update_org_variable( org => ORG, current_name => NAME [, new_name => NEW_NAME, value => VALUE, visibility => VISIBILITY, selected_repository_ids => ARRAY_REF ] )

Update the organization's variable NAME. NEW_NAME renames it.

=item * actions_update_repo_variable( owner => OWNER, repo => REPO, current_name => NAME [, new_name => NEW_NAME, value => VALUE ] )

Update the repository's variable NAME. NEW_NAME renames it.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * actions_get_actions_cache_list( owner => OWNER, repo => REPO [, per_page => COUNT, page => PAGE, ref => REF, key => KEY, sort => SORT, direction => DIRECTION ] )

List a repository's Actions caches.

=item * actions_get_actions_cache_usage_by_repo_for_org( org => ORG [, per_page => COUNT, page => PAGE ] )

List the Actions cache usage of each repository in an organization.

=item * actions_get_org_actions_policies( org => ORG [, per_page => COUNT, page => PAGE, has_parents => BOOLEAN ] )

List an organization's Actions policies.

=item * actions_get_repo_actions_policies( owner => OWNER, repo => REPO [, per_page => COUNT, page => PAGE, has_parents => BOOLEAN ] )

List a repository's Actions policies.

=item * actions_list_artifacts_for_repo( owner => OWNER, repo => REPO [, per_page => COUNT, page => PAGE, name => NAME ] )

List a repository's workflow artifacts.

=item * actions_list_concurrency_groups_for_repository( owner => OWNER, repo => REPO [, per_page => COUNT, after => AFTER ] )

List a repository's concurrency groups.

=item * actions_list_concurrency_groups_for_workflow_run( owner => OWNER, repo => REPO, run_id => RUN_ID [, per_page => COUNT, before => BEFORE, after => AFTER ] )

List a workflow run's concurrency groups.

=item * actions_list_environment_variables( owner => OWNER, repo => REPO, environment_name => ENVIRONMENT [, per_page => COUNT, page => PAGE ] )

List an environment's variables.

=item * actions_list_github_hosted_runners_in_group_for_org( org => ORG, runner_group_id => RUNNER_GROUP_ID [, per_page => COUNT, page => PAGE ] )

List the GitHub-hosted runners in an organization's runner group.

=item * actions_list_hosted_runners_for_org( org => ORG [, per_page => COUNT, page => PAGE ] )

List an organization's GitHub-hosted runners.

=item * actions_list_jobs_for_workflow_run( owner => OWNER, repo => REPO, run_id => RUN_ID [, filter => FILTER, per_page => COUNT, page => PAGE ] )

List the jobs in a workflow run.

=item * actions_list_jobs_for_workflow_run_attempt( owner => OWNER, repo => REPO, run_id => RUN_ID, attempt_number => ATTEMPT_NUMBER [, per_page => COUNT, page => PAGE ] )

List the jobs in one attempt of a workflow run.

=item * actions_list_org_variables( org => ORG [, per_page => COUNT, page => PAGE ] )

List an organization's variables.

=item * actions_list_repo_access_to_self_hosted_runner_group_in_org( org => ORG, runner_group_id => RUNNER_GROUP_ID [, page => PAGE, per_page => COUNT ] )

List the repositories that can use an organization's self-hosted
runner group.

=item * actions_list_repo_organization_variables( owner => OWNER, repo => REPO [, per_page => COUNT, page => PAGE ] )

List the organization variables a repository can use.

=item * actions_list_repo_variables( owner => OWNER, repo => REPO [, per_page => COUNT, page => PAGE ] )

List a repository's variables.

=item * actions_list_repo_workflows( owner => OWNER, repo => REPO [, per_page => COUNT, page => PAGE ] )

List a repository's workflows.

=item * actions_list_selected_repos_for_org_secret( org => ORG, secret_name => NAME [, page => PAGE, per_page => COUNT ] )

List the repositories that can use an organization's Actions secret.

=item * actions_list_selected_repos_for_org_variable( org => ORG, name => NAME [, page => PAGE, per_page => COUNT ] )

List the repositories that can use an organization variable.

=item * actions_list_selected_repositories_enabled_github_actions_organization( org => ORG [, per_page => COUNT, page => PAGE ] )

List the repositories that can use GitHub Actions in an organization.

=item * actions_list_selected_repositories_self_hosted_runners_organization( org => ORG [, per_page => COUNT, page => PAGE ] )

List the repositories that can use an organization's self-hosted
runners.

=item * actions_list_self_hosted_runner_groups_for_org( org => ORG [, per_page => COUNT, page => PAGE, visible_to_repository => VISIBLE_TO_REPOSITORY ] )

List an organization's self-hosted runner groups.

=item * actions_list_self_hosted_runners_for_org( org => ORG [, name => NAME, per_page => COUNT, page => PAGE ] )

List an organization's self-hosted runners.

=item * actions_list_self_hosted_runners_for_repo( owner => OWNER, repo => REPO [, name => NAME, per_page => COUNT, page => PAGE ] )

List a repository's self-hosted runners.

=item * actions_list_self_hosted_runners_in_group_for_org( org => ORG, runner_group_id => RUNNER_GROUP_ID [, per_page => COUNT, page => PAGE ] )

List the self-hosted runners in an organization's runner group.

=item * actions_list_workflow_run_artifacts( owner => OWNER, repo => REPO, run_id => RUN_ID [, per_page => COUNT, page => PAGE, name => NAME, direction => DIRECTION ] )

List a workflow run's artifacts.

=item * actions_list_workflow_runs( owner => OWNER, repo => REPO, workflow_id => WORKFLOW_ID [, actor => ACTOR, branch => BRANCH, event => EVENT, status => STATUS, per_page => COUNT, page => PAGE, created => CREATED, exclude_pull_requests => BOOLEAN, check_suite_id => CHECK_SUITE_ID, head_sha => HEAD_SHA ] )

List a workflow's runs.

=item * actions_list_workflow_runs_for_repo( owner => OWNER, repo => REPO [, actor => ACTOR, branch => BRANCH, event => EVENT, status => STATUS, per_page => COUNT, page => PAGE, created => CREATED, exclude_pull_requests => BOOLEAN, check_suite_id => CHECK_SUITE_ID, head_sha => HEAD_SHA ] )

List a repository's workflow runs.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Actions>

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
