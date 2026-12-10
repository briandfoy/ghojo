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

=item * actions_get_environment_public_key( owner => OWNER, repo => REPO, environment_name => ENVIRONMENT )

Get the key that encrypts the environment's Actions secrets, as a
L<Ghojo::Type::Secret::PublicKey>.

=item * actions_get_environment_secret( owner => OWNER, repo => REPO, environment_name => ENVIRONMENT, secret_name => NAME )

Get the environment's Actions secret NAME, without its value, as a
L<Ghojo::Type::Secret>.

=item * actions_get_org_public_key( org => ORG )

Get the key that encrypts the organization's Actions secrets, as a
L<Ghojo::Type::Secret::PublicKey>.

=item * actions_get_org_secret( org => ORG, secret_name => NAME )

Get the organization's Actions secret NAME, without its value, as a
L<Ghojo::Type::Secret>.

=item * actions_get_repo_public_key( owner => OWNER, repo => REPO )

Get the key that encrypts the repository's Actions secrets, as a
L<Ghojo::Type::Secret::PublicKey>.

=item * actions_get_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME )

Get the repository's Actions secret NAME, without its value, as a
L<Ghojo::Type::Secret>.

=item * actions_list_environment_secrets( owner => OWNER, repo => REPO, environment_name => ENVIRONMENT [, per_page => COUNT, page => PAGE ] )

List the environment's Actions secrets, without their values, as a
list of L<Ghojo::Type::Secret> objects.

=item * actions_list_org_secrets( org => ORG [, per_page => COUNT, page => PAGE ] )

List the organization's Actions secrets, without their values, as a
list of L<Ghojo::Type::Secret> objects.

=item * actions_list_repo_organization_secrets( owner => OWNER, repo => REPO [, per_page => COUNT, page => PAGE ] )

List the organization Actions secrets the repository can use, without
their values, as a list of L<Ghojo::Type::Secret> objects.

=item * actions_list_repo_secrets( owner => OWNER, repo => REPO [, per_page => COUNT, page => PAGE ] )

List the repository's Actions secrets, without their values, as a
list of L<Ghojo::Type::Secret> objects.

=back

Each of these answers with no body, so a success holds no object.

=over 4

=item * actions_add_selected_repo_to_org_secret( org => ORG, secret_name => NAME, repository_id => ID )

Give the repository with ID access to the organization's Actions
secret NAME.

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

=item * actions_delete_environment_secret( owner => OWNER, repo => REPO, environment_name => ENVIRONMENT, secret_name => NAME )

Delete the environment's Actions secret NAME.

=item * actions_delete_org_secret( org => ORG, secret_name => NAME )

Delete the organization's Actions secret NAME.

=item * actions_delete_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME )

Delete the repository's Actions secret NAME.

=item * actions_remove_selected_repo_from_org_secret( org => ORG, secret_name => NAME, repository_id => ID )

Take away the repository's access to the organization's Actions
secret NAME.

=item * actions_set_selected_repos_for_org_secret( org => ORG, secret_name => NAME, selected_repository_ids => ARRAY_REF )

Replace the list of repositories that can use the organization's
Actions secret NAME with the repositories with those IDs.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * actions_add_custom_labels_to_self_hosted_runner_for_org

Add custom labels to an organization's self-hosted runner.

=item * actions_add_custom_labels_to_self_hosted_runner_for_repo

Add custom labels to a repository's self-hosted runner.

=item * actions_add_repo_access_to_self_hosted_runner_group_in_org

Give a repository access to an organization's self-hosted runner
group.

=item * actions_add_selected_repo_to_org_variable

Give a repository access to an organization variable.

=item * actions_add_self_hosted_runner_to_group_for_org

Add a self-hosted runner to an organization's runner group.

=item * actions_approve_workflow_run

Approve a workflow run for a pull request from a fork.

=item * actions_cancel_workflow_run

Cancel a workflow run.

=item * actions_create_environment_variable

Create an environment variable.

=item * actions_create_hosted_runner_for_org

Create a GitHub-hosted runner for an organization.

=item * actions_create_org_actions_policy

Create an Actions policy for an organization.

=item * actions_create_org_variable

Create an organization variable.

=item * actions_create_registration_token_for_org

Create a token to register a self-hosted runner with an organization.

=item * actions_create_registration_token_for_repo

Create a token to register a self-hosted runner with a repository.

=item * actions_create_remove_token_for_org

Create a token to remove a self-hosted runner from an organization.

=item * actions_create_remove_token_for_repo

Create a token to remove a self-hosted runner from a repository.

=item * actions_create_repo_actions_policy

Create an Actions policy for a repository.

=item * actions_create_repo_variable

Create a repository variable.

=item * actions_create_self_hosted_runner_group_for_org

Create a self-hosted runner group for an organization.

=item * actions_create_workflow_dispatch

Start a workflow with a workflow dispatch event.

=item * actions_delete_actions_cache_by_id

Delete one of a repository's Actions caches by its ID.

=item * actions_delete_actions_cache_by_key

Delete a repository's Actions caches with a cache key.

=item * actions_delete_artifact

Delete a workflow artifact.

=item * actions_delete_custom_image_from_org

Delete one of an organization's custom runner images.

=item * actions_delete_custom_image_version_from_org

Delete a version of one of an organization's custom runner images.

=item * actions_delete_environment_variable

Delete an environment variable.

=item * actions_delete_hosted_runner_for_org

Delete one of an organization's GitHub-hosted runners.

=item * actions_delete_org_actions_policy

Delete one of an organization's Actions policies.

=item * actions_delete_org_variable

Delete an organization variable.

=item * actions_delete_repo_actions_policy

Delete one of a repository's Actions policies.

=item * actions_delete_repo_variable

Delete a repository variable.

=item * actions_delete_self_hosted_runner_from_org

Remove a self-hosted runner from an organization.

=item * actions_delete_self_hosted_runner_from_repo

Remove a self-hosted runner from a repository.

=item * actions_delete_self_hosted_runner_group_from_org

Delete one of an organization's self-hosted runner groups.

=item * actions_delete_workflow_run

Delete a workflow run.

=item * actions_delete_workflow_run_logs

Delete a workflow run's logs.

=item * actions_disable_selected_repository_github_actions_organization

Remove a repository from the ones that can use GitHub Actions in an
organization.

=item * actions_disable_selected_repository_self_hosted_runners_organization

Remove a repository from the ones that can use an organization's
self-hosted runners.

=item * actions_disable_workflow

Disable a workflow.

=item * actions_download_artifact

Download a workflow artifact.

=item * actions_download_job_logs_for_workflow_run

Download the logs for a job in a workflow run.

=item * actions_download_step_logs_for_workflow_run_job

Download the logs for one step of a workflow run's job.

=item * actions_download_workflow_run_attempt_logs

Download the logs for one attempt of a workflow run.

=item * actions_download_workflow_run_logs

Download a workflow run's logs.

=item * actions_enable_selected_repository_github_actions_organization

Add a repository to the ones that can use GitHub Actions in an
organization.

=item * actions_enable_selected_repository_self_hosted_runners_organization

Add a repository to the ones that can use an organization's
self-hosted runners.

=item * actions_enable_workflow

Enable a workflow.

=item * actions_force_cancel_workflow_run

Force a workflow run to cancel.

=item * actions_generate_runner_jitconfig_for_org

Create the configuration for a just-in-time runner for an
organization.

=item * actions_generate_runner_jitconfig_for_repo

Create the configuration for a just-in-time runner for a repository.

=item * actions_get_actions_cache_list

List a repository's Actions caches.

=item * actions_get_actions_cache_retention_limit_for_enterprise

Get an enterprise's Actions cache retention limit.

=item * actions_get_actions_cache_retention_limit_for_organization

Get an organization's Actions cache retention limit.

=item * actions_get_actions_cache_retention_limit_for_repository

Get a repository's Actions cache retention limit.

=item * actions_get_actions_cache_storage_limit_for_enterprise

Get an enterprise's Actions cache storage limit.

=item * actions_get_actions_cache_storage_limit_for_organization

Get an organization's Actions cache storage limit.

=item * actions_get_actions_cache_storage_limit_for_repository

Get a repository's Actions cache storage limit.

=item * actions_get_actions_cache_usage

Get a repository's Actions cache usage.

=item * actions_get_actions_cache_usage_by_repo_for_org

List the Actions cache usage of each repository in an organization.

=item * actions_get_actions_cache_usage_for_org

Get an organization's Actions cache usage.

=item * actions_get_allowed_actions_organization

Get the actions and reusable workflows an organization allows.

=item * actions_get_allowed_actions_repository

Get the actions and reusable workflows a repository allows.

=item * actions_get_artifact

Get a workflow artifact.

=item * actions_get_artifact_and_log_retention_settings_organization

Get an organization's artifact and log retention settings.

=item * actions_get_artifact_and_log_retention_settings_repository

Get a repository's artifact and log retention settings.

=item * actions_get_concurrency_group_for_repository

Get one of a repository's concurrency groups.

=item * actions_get_custom_image_for_org

Get one of an organization's custom runner images.

=item * actions_get_custom_image_version_for_org

Get a version of one of an organization's custom runner images.

=item * actions_get_custom_oidc_sub_claim_for_repo

Get a repository's customization template for the OIDC subject claim.

=item * actions_get_environment_variable

Get an environment variable.

=item * actions_get_fork_pr_contributor_approval_permissions_organization

Get an organization's approval settings for workflow runs from fork
pull request contributors.

=item * actions_get_fork_pr_contributor_approval_permissions_repository

Get a repository's approval settings for workflow runs from fork pull
request contributors.

=item * actions_get_github_actions_default_workflow_permissions_organization

Get an organization's default workflow permissions.

=item * actions_get_github_actions_default_workflow_permissions_repository

Get a repository's default workflow permissions.

=item * actions_get_github_actions_permissions_organization

Get an organization's GitHub Actions permissions.

=item * actions_get_github_actions_permissions_repository

Get a repository's GitHub Actions permissions.

=item * actions_get_hosted_runner_for_org

Get one of an organization's GitHub-hosted runners.

=item * actions_get_hosted_runners_github_owned_images_for_org

Get the GitHub-owned images for an organization's GitHub-hosted
runners.

=item * actions_get_hosted_runners_limits_for_org

Get the limits on an organization's GitHub-hosted runners.

=item * actions_get_hosted_runners_machine_specs_for_org

Get the machine specs for an organization's GitHub-hosted runners.

=item * actions_get_hosted_runners_partner_images_for_org

Get the partner images for an organization's GitHub-hosted runners.

=item * actions_get_hosted_runners_platforms_for_org

Get the platforms for an organization's GitHub-hosted runners.

=item * actions_get_job_for_workflow_run

Get a job in a workflow run.

=item * actions_get_org_actions_policies

List an organization's Actions policies.

=item * actions_get_org_actions_policy

Get one of an organization's Actions policies.

=item * actions_get_org_variable

Get an organization variable.

=item * actions_get_pending_deployments_for_run

Get the deployments a workflow run is waiting on.

=item * actions_get_private_repo_fork_pr_workflows_settings_organization

Get an organization's settings for fork pull request workflows in
private repositories.

=item * actions_get_private_repo_fork_pr_workflows_settings_repository

Get a private repository's settings for fork pull request workflows.

=item * actions_get_repo_actions_policies

List a repository's Actions policies.

=item * actions_get_repo_actions_policy

Get one of a repository's Actions policies.

=item * actions_get_repo_variable

Get a repository variable.

=item * actions_get_reviews_for_run

Get a workflow run's review history.

=item * actions_get_runner_version_deprecation_for_org

Get the end-of-life schedule for a runner version in an organization.

=item * actions_get_runner_version_deprecation_for_repo

Get the end-of-life schedule for a runner version in a repository.

=item * actions_get_self_hosted_runner_for_org

Get one of an organization's self-hosted runners.

=item * actions_get_self_hosted_runner_for_repo

Get one of a repository's self-hosted runners.

=item * actions_get_self_hosted_runner_group_for_org

Get one of an organization's self-hosted runner groups.

=item * actions_get_self_hosted_runners_permissions_organization

Get an organization's self-hosted runner settings.

=item * actions_get_workflow

Get a workflow.

=item * actions_get_workflow_access_to_repository

Get how much access workflows outside a repository have to it.

=item * actions_get_workflow_run

Get a workflow run.

=item * actions_get_workflow_run_attempt

Get one attempt of a workflow run.

=item * actions_get_workflow_run_usage

Get a workflow run's usage.

=item * actions_get_workflow_usage

Get a workflow's usage.

=item * actions_list_artifacts_for_repo

List a repository's workflow artifacts.

=item * actions_list_concurrency_groups_for_repository

List a repository's concurrency groups.

=item * actions_list_concurrency_groups_for_workflow_run

List a workflow run's concurrency groups.

=item * actions_list_custom_image_versions_for_org

List the versions of one of an organization's custom runner images.

=item * actions_list_custom_images_for_org

List an organization's custom runner images.

=item * actions_list_environment_variables

List an environment's variables.

=item * actions_list_github_hosted_runners_in_group_for_org

List the GitHub-hosted runners in an organization's runner group.

=item * actions_list_hosted_runners_for_org

List an organization's GitHub-hosted runners.

=item * actions_list_jobs_for_workflow_run

List the jobs in a workflow run.

=item * actions_list_jobs_for_workflow_run_attempt

List the jobs in one attempt of a workflow run.

=item * actions_list_labels_for_self_hosted_runner_for_org

List the labels on an organization's self-hosted runner.

=item * actions_list_labels_for_self_hosted_runner_for_repo

List the labels on a repository's self-hosted runner.

=item * actions_list_org_variables

List an organization's variables.

=item * actions_list_repo_access_to_self_hosted_runner_group_in_org

List the repositories that can use an organization's self-hosted
runner group.

=item * actions_list_repo_organization_variables

List the organization variables a repository can use.

=item * actions_list_repo_variables

List a repository's variables.

=item * actions_list_repo_workflows

List a repository's workflows.

=item * actions_list_runner_applications_for_org

List the runner applications an organization can download.

=item * actions_list_runner_applications_for_repo

List the runner applications a repository can download.

=item * actions_list_selected_repos_for_org_secret

List the repositories that can use an organization's Actions secret.

=item * actions_list_selected_repos_for_org_variable

List the repositories that can use an organization variable.

=item * actions_list_selected_repositories_enabled_github_actions_organization

List the repositories that can use GitHub Actions in an organization.

=item * actions_list_selected_repositories_self_hosted_runners_organization

List the repositories that can use an organization's self-hosted
runners.

=item * actions_list_self_hosted_runner_groups_for_org

List an organization's self-hosted runner groups.

=item * actions_list_self_hosted_runners_for_org

List an organization's self-hosted runners.

=item * actions_list_self_hosted_runners_for_repo

List a repository's self-hosted runners.

=item * actions_list_self_hosted_runners_in_group_for_org

List the self-hosted runners in an organization's runner group.

=item * actions_list_workflow_run_artifacts

List a workflow run's artifacts.

=item * actions_list_workflow_runs

List a workflow's runs.

=item * actions_list_workflow_runs_for_repo

List a repository's workflow runs.

=item * actions_re_run_job_for_workflow_run

Re-run a job in a workflow run.

=item * actions_re_run_workflow

Re-run a workflow run.

=item * actions_re_run_workflow_failed_jobs

Re-run the failed jobs in a workflow run.

=item * actions_remove_all_custom_labels_from_self_hosted_runner_for_org

Remove all custom labels from an organization's self-hosted runner.

=item * actions_remove_all_custom_labels_from_self_hosted_runner_for_repo

Remove all custom labels from a repository's self-hosted runner.

=item * actions_remove_custom_label_from_self_hosted_runner_for_org

Remove a custom label from an organization's self-hosted runner.

=item * actions_remove_custom_label_from_self_hosted_runner_for_repo

Remove a custom label from a repository's self-hosted runner.

=item * actions_remove_repo_access_to_self_hosted_runner_group_in_org

Take away a repository's access to an organization's self-hosted
runner group.

=item * actions_remove_selected_repo_from_org_variable

Take away a repository's access to an organization variable.

=item * actions_remove_self_hosted_runner_from_group_for_org

Remove a self-hosted runner from an organization's runner group.

=item * actions_review_custom_gates_for_run

Review the custom deployment protection rules for a workflow run.

=item * actions_review_pending_deployments_for_run

Approve or reject the deployments a workflow run is waiting on.

=item * actions_set_actions_cache_retention_limit_for_enterprise

Set an enterprise's Actions cache retention limit.

=item * actions_set_actions_cache_retention_limit_for_organization

Set an organization's Actions cache retention limit.

=item * actions_set_actions_cache_retention_limit_for_repository

Set a repository's Actions cache retention limit.

=item * actions_set_actions_cache_storage_limit_for_enterprise

Set an enterprise's Actions cache storage limit.

=item * actions_set_actions_cache_storage_limit_for_organization

Set an organization's Actions cache storage limit.

=item * actions_set_actions_cache_storage_limit_for_repository

Set a repository's Actions cache storage limit.

=item * actions_set_allowed_actions_organization

Set the actions and reusable workflows an organization allows.

=item * actions_set_allowed_actions_repository

Set the actions and reusable workflows a repository allows.

=item * actions_set_artifact_and_log_retention_settings_organization

Set an organization's artifact and log retention settings.

=item * actions_set_artifact_and_log_retention_settings_repository

Set a repository's artifact and log retention settings.

=item * actions_set_custom_labels_for_self_hosted_runner_for_org

Replace the custom labels on an organization's self-hosted runner.

=item * actions_set_custom_labels_for_self_hosted_runner_for_repo

Replace the custom labels on a repository's self-hosted runner.

=item * actions_set_custom_oidc_sub_claim_for_repo

Set a repository's customization template for the OIDC subject claim.

=item * actions_set_fork_pr_contributor_approval_permissions_organization

Set an organization's approval settings for workflow runs from fork
pull request contributors.

=item * actions_set_fork_pr_contributor_approval_permissions_repository

Set a repository's approval settings for workflow runs from fork pull
request contributors.

=item * actions_set_github_actions_default_workflow_permissions_organization

Set an organization's default workflow permissions.

=item * actions_set_github_actions_default_workflow_permissions_repository

Set a repository's default workflow permissions.

=item * actions_set_github_actions_permissions_organization

Set an organization's GitHub Actions permissions.

=item * actions_set_github_actions_permissions_repository

Set a repository's GitHub Actions permissions.

=item * actions_set_private_repo_fork_pr_workflows_settings_organization

Set an organization's settings for fork pull request workflows in
private repositories.

=item * actions_set_private_repo_fork_pr_workflows_settings_repository

Set a private repository's settings for fork pull request workflows.

=item * actions_set_repo_access_to_self_hosted_runner_group_in_org

Replace the list of repositories that can use an organization's
self-hosted runner group.

=item * actions_set_selected_repos_for_org_variable

Replace the list of repositories that can use an organization
variable.

=item * actions_set_selected_repositories_enabled_github_actions_organization

Replace the list of repositories that can use GitHub Actions in an
organization.

=item * actions_set_selected_repositories_self_hosted_runners_organization

Replace the list of repositories that can use an organization's
self-hosted runners.

=item * actions_set_self_hosted_runners_in_group_for_org

Replace the self-hosted runners in an organization's runner group.

=item * actions_set_self_hosted_runners_permissions_organization

Set an organization's self-hosted runner settings.

=item * actions_set_workflow_access_to_repository

Set how much access workflows outside a repository have to it.

=item * actions_update_environment_variable

Update an environment variable.

=item * actions_update_hosted_runner_for_org

Update one of an organization's GitHub-hosted runners.

=item * actions_update_org_actions_policy

Update one of an organization's Actions policies.

=item * actions_update_org_variable

Update an organization variable.

=item * actions_update_repo_actions_policy

Update one of a repository's Actions policies.

=item * actions_update_repo_variable

Update a repository variable.

=item * actions_update_self_hosted_runner_group_for_org

Update one of an organization's self-hosted runner groups.

=item * oidc_create_oidc_custom_property_inclusion_for_enterprise

Include a custom property in an enterprise's OIDC tokens.

=item * oidc_create_oidc_custom_property_inclusion_for_org

Include a custom property in an organization's OIDC tokens.

=item * oidc_delete_oidc_custom_property_inclusion_for_enterprise

Stop including a custom property in an enterprise's OIDC tokens.

=item * oidc_delete_oidc_custom_property_inclusion_for_org

Stop including a custom property in an organization's OIDC tokens.

=item * oidc_get_oidc_custom_sub_template_for_org

Get an organization's customization template for the OIDC subject
claim.

=item * oidc_list_oidc_custom_property_inclusions_for_enterprise

List the custom properties included in an enterprise's OIDC tokens.

=item * oidc_list_oidc_custom_property_inclusions_for_org

List the custom properties included in an organization's OIDC tokens.

=item * oidc_update_oidc_custom_sub_template_for_org

Set an organization's customization template for the OIDC subject
claim.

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
