package Ghojo::Porcelain::Repos;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Repos' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Repos - the friendly layer for repositories

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for repositories: the work that
takes several of the operations in L<Ghojo::Plumbing::Repos>. L<Ghojo>
loads it. It gives Ghojo a method for each operation in
L<Ghojo::Plumbing::Repos>, and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<repos_get_p>. The twin takes the same arguments and returns a
L<Mojo::Promise> that resolves to the same result. Every method returns
a result; see L<Ghojo::Engine> for the errors a result can have.

=head2 Methods

=over 4

=item * repos_create_for_authenticated_user( name => NAME [, description => TEXT, private => BOOLEAN, ... ] )

Create a repository that the token user owns, and get it as a
L<Ghojo::Type::Repository>.

=item * repos_create_in_org( org => ORG, name => NAME [, description => TEXT, visibility => VISIBILITY, ... ] )

Create a repository in the organization ORG, and get it as a
L<Ghojo::Type::Repository>.

=item * repos_create_or_update_environment( owner => OWNER, repo => REPO, environment_name => NAME [, wait_timer => MINUTES, prevent_self_review => BOOLEAN, reviewers => ARRAY_REF, deployment_branch_policy => HASH_REF ] )

Create the deployment environment NAME, or change it if it exists, and
get it as a L<Ghojo::Type::Repository::Environment>.

=item * repos_create_or_update_file_contents( owner => OWNER, repo => REPO, path => PATH, message => MESSAGE, content => BASE64 [, sha => SHA, branch => BRANCH, committer => HASH_REF, author => HASH_REF ] )

Create or change the file at PATH in one commit, and get a
L<Ghojo::Type::Repository::Content::FileCommit>. To change a file that
exists, also give its current C<sha>.

=item * repos_delete_file( owner => OWNER, repo => REPO, path => PATH, message => MESSAGE, sha => SHA [, branch => BRANCH, committer => HASH_REF, author => HASH_REF ] )

Delete the file at PATH in one commit, and get a
L<Ghojo::Type::Repository::Content::FileCommit>. SHA is the file's
current SHA.

=item * repos_get( owner => OWNER, repo => REPO )

Get the repository, as a L<Ghojo::Type::Repository>.

=item * repos_get_all_environments( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

List the repository's deployment environments, as a list of
L<Ghojo::Type::Repository::Environment> objects.

=item * repos_get_all_topics( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

Get the repository's topics, as a L<Ghojo::Type::Repository::Topic>.

=item * repos_get_commit( owner => OWNER, repo => REPO, ref => REF [, per_page => N, page => N ] )

Get the commit that REF (a SHA, branch, or tag) names, as a
L<Ghojo::Type::Repository::Commit>.

=item * repos_get_content( owner => OWNER, repo => REPO, path => PATH [, ref => REF ] )

Get what is at PATH, as a L<Ghojo::Type::Repository::Content> of the
kind it is. Give REF to look at a branch, tag, or commit other than the
default branch.

=item * repos_get_environment( owner => OWNER, repo => REPO, environment_name => NAME )

Get the deployment environment NAME, as a
L<Ghojo::Type::Repository::Environment>.

=item * repos_get_readme( owner => OWNER, repo => REPO [, ref => REF ] )

Get the repository's README, as a
L<Ghojo::Type::Repository::Content::File>.

=item * repos_get_readme_in_directory( owner => OWNER, repo => REPO, dir => DIR [, ref => REF ] )

Get the README in the directory DIR, as a
L<Ghojo::Type::Repository::Content::File>.

=item * repos_list_commits( owner => OWNER, repo => REPO [, sha => SHA, path => PATH, author => AUTHOR, committer => COMMITTER, since => TIME, until => TIME, per_page => N, page => N ] )

List the repository's commits, as a list of
L<Ghojo::Type::Repository::Commit> objects. The optional arguments pick
which commits to list.

=item * repos_list_contributors( owner => OWNER, repo => REPO [, anon => 1, per_page => N, page => N ] )

List the repository's contributors, as a list of
L<Ghojo::Type::Repository::Contributor> objects. Give C<anon> to
include contributors without a GitHub account.

=item * repos_list_for_authenticated_user( [ visibility => VISIBILITY, affiliation => AFFILIATION, type => TYPE, sort => SORT, direction => DIRECTION, since => TIME, before => TIME, per_page => N, page => N ] )

List the repositories the token user can get to, as a list of
L<Ghojo::Type::Repository> objects.

=item * repos_list_for_org( org => ORG [, type => TYPE, sort => SORT, direction => DIRECTION, per_page => N, page => N ] )

List the organization's repositories, as a list of
L<Ghojo::Type::Repository> objects.

=item * repos_list_for_user( username => USERNAME [, type => TYPE, sort => SORT, direction => DIRECTION, per_page => N, page => N ] )

List USERNAME's repositories, as a list of L<Ghojo::Type::Repository>
objects.

=item * repos_list_languages( owner => OWNER, repo => REPO )

Get the repository's languages, as a
L<Ghojo::Type::Repository::Language>.

=item * repos_list_tags( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

List the repository's tags, as a list of
L<Ghojo::Type::Repository::Tag> objects.

=item * repos_replace_all_topics( owner => OWNER, repo => REPO, names => ARRAY_REF )

Replace all of the repository's topics with the ones in C<names>, and
get them as a L<Ghojo::Type::Repository::Topic>.

=item * repos_update( owner => OWNER, repo => REPO [, name => NAME, description => TEXT, private => BOOLEAN, ... ] )

Change any of the repository's settings, and get the updated
L<Ghojo::Type::Repository>.

=back

Each of these answers with no body, so a success holds no object.

=over 4

=item * repos_delete( owner => OWNER, repo => REPO )

Delete the repository.

=item * repos_delete_an_environment( owner => OWNER, repo => REPO, environment_name => NAME )

Delete the deployment environment NAME.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * repos_accept_invitation_for_authenticated_user

Accept a repository invitation for the token user.

=item * repos_add_app_access_restrictions

Add app access restrictions to a protected branch.

=item * repos_add_collaborator

Add a collaborator to a repository.

=item * repos_add_status_check_contexts

Add status check contexts to a protected branch.

=item * repos_add_team_access_restrictions

Add team access restrictions to a protected branch.

=item * repos_add_user_access_restrictions

Add user access restrictions to a protected branch.

=item * repos_cancel_pages_deployment

Cancel a GitHub Pages deployment.

=item * repos_check_automated_security_fixes

Check whether Dependabot security updates are on for a repository.

=item * repos_check_collaborator

Check whether a user is a collaborator on a repository.

=item * repos_check_immutable_releases

Check whether immutable releases are on for a repository.

=item * repos_check_private_vulnerability_reporting

Check whether private vulnerability reporting is on for a repository.

=item * repos_check_vulnerability_alerts

Check whether vulnerability alerts are on for a repository.

=item * repos_codeowners_errors

List the errors in a repository's CODEOWNERS file.

=item * repos_compare_commits

Compare two commits.

=item * repos_create_attestation

Create an artifact attestation for a repository.

=item * repos_create_autolink

Create an autolink reference for a repository.

=item * repos_create_commit_comment

Comment on a commit.

=item * repos_create_commit_signature_protection

Require signed commits on a protected branch.

=item * repos_create_commit_status

Create a status for a commit.

=item * repos_create_deploy_key

Add a deploy key to a repository.

=item * repos_create_deployment

Create a deployment.

=item * repos_create_deployment_branch_policy

Create a deployment branch policy for an environment.

=item * repos_create_deployment_protection_rule

Add a custom deployment protection rule to an environment.

=item * repos_create_deployment_status

Create a status for a deployment.

=item * repos_create_dispatch_event

Send a repository dispatch event.

=item * repos_create_fork

Fork a repository.

=item * repos_create_org_ruleset

Create a repository ruleset for an organization.

=item * repos_create_pages_deployment

Create a GitHub Pages deployment.

=item * repos_create_pages_site

Create a GitHub Pages site.

=item * repos_create_release

Create a release.

=item * repos_create_repo_ruleset

Create a ruleset for a repository.

=item * repos_create_using_template

Create a repository from a template repository.

=item * repos_create_webhook

Create a webhook for a repository.

=item * repos_custom_properties_for_repos_create_or_update_repository_values

Create or update a repository's custom property values.

=item * repos_custom_properties_for_repos_get_repository_values

Get all of a repository's custom property values.

=item * repos_decline_invitation_for_authenticated_user

Decline a repository invitation for the token user.

=item * repos_delete_access_restrictions

Remove the access restrictions from a protected branch.

=item * repos_delete_admin_branch_protection

Stop enforcing a branch's protection for administrators.

=item * repos_delete_autolink

Delete an autolink reference from a repository.

=item * repos_delete_branch_protection

Remove a branch's protection.

=item * repos_delete_commit_comment

Delete a commit comment.

=item * repos_delete_commit_signature_protection

Stop requiring signed commits on a protected branch.

=item * repos_delete_deploy_key

Delete a deploy key.

=item * repos_delete_deployment

Delete a deployment.

=item * repos_delete_deployment_branch_policy

Delete a deployment branch policy.

=item * repos_delete_invitation

Delete a repository invitation.

=item * repos_delete_org_ruleset

Delete an organization's repository ruleset.

=item * repos_delete_pages_site

Delete a GitHub Pages site.

=item * repos_delete_pull_request_review_protection

Stop requiring pull request reviews on a protected branch.

=item * repos_delete_release

Delete a release.

=item * repos_delete_release_asset

Delete a release asset.

=item * repos_delete_repo_ruleset

Delete a repository ruleset.

=item * repos_delete_webhook

Delete a repository webhook.

=item * repos_disable_automated_security_fixes

Turn off Dependabot security updates for a repository.

=item * repos_disable_deployment_protection_rule

Turn off a custom protection rule for an environment.

=item * repos_disable_immutable_releases

Turn off immutable releases for a repository.

=item * repos_disable_private_vulnerability_reporting

Turn off private vulnerability reporting for a repository.

=item * repos_disable_vulnerability_alerts

Turn off vulnerability alerts for a repository.

=item * repos_download_tarball_archive

Download a repository archive as a tar file.

=item * repos_download_zipball_archive

Download a repository archive as a zip file.

=item * repos_enable_automated_security_fixes

Turn on Dependabot security updates for a repository.

=item * repos_enable_immutable_releases

Turn on immutable releases for a repository.

=item * repos_enable_private_vulnerability_reporting

Turn on private vulnerability reporting for a repository.

=item * repos_enable_vulnerability_alerts

Turn on vulnerability alerts for a repository.

=item * repos_generate_release_notes

Generate the release notes for a release.

=item * repos_get_access_restrictions

Get the access restrictions on a protected branch.

=item * repos_get_admin_branch_protection

Get whether a branch's protection is enforced for administrators.

=item * repos_get_all_deployment_protection_rules

Get all of an environment's deployment protection rules.

=item * repos_get_all_status_check_contexts

Get all the status check contexts on a protected branch.

=item * repos_get_apps_with_access_to_protected_branch

List the apps that can push to a protected branch.

=item * repos_get_autolink

Get an autolink reference of a repository.

=item * repos_get_branch

Get a branch.

=item * repos_get_branch_protection

Get a branch's protection.

=item * repos_get_branch_rules

Get the rules that apply to a branch.

=item * repos_get_clones

Get a repository's clone counts.

=item * repos_get_code_frequency_stats

Get a repository's weekly commit activity.

=item * repos_get_collaborator_permission_level

Get a user's permissions for a repository.

=item * repos_get_combined_status_for_ref

Get the combined status for a reference.

=item * repos_get_commit_activity_stats

Get the last year of a repository's commit activity.

=item * repos_get_commit_comment

Get a commit comment.

=item * repos_get_commit_signature_protection

Get whether a protected branch requires signed commits.

=item * repos_get_community_profile_metrics

Get a repository's community profile metrics.

=item * repos_get_contributors_stats

Get the commit activity of all of a repository's contributors.

=item * repos_get_custom_deployment_protection_rule

Get a custom deployment protection rule.

=item * repos_get_deploy_key

Get a deploy key.

=item * repos_get_deployment

Get a deployment.

=item * repos_get_deployment_branch_policy

Get a deployment branch policy.

=item * repos_get_deployment_status

Get a deployment status.

=item * repos_get_hash_algorithm

Get a repository's hash algorithm.

=item * repos_get_latest_pages_build

Get the latest GitHub Pages build.

=item * repos_get_latest_release

Get a repository's latest release.

=item * repos_get_org_rule_suite

Get an organization rule suite.

=item * repos_get_org_rule_suites

List an organization's rule suites.

=item * repos_get_org_ruleset

Get an organization's repository ruleset.

=item * repos_get_org_rulesets

Get all of an organization's repository rulesets.

=item * repos_get_pages

Get a GitHub Pages site.

=item * repos_get_pages_build

Get a GitHub Pages build.

=item * repos_get_pages_deployment

Get the status of a GitHub Pages deployment.

=item * repos_get_pages_health_check

Get a DNS health check for a GitHub Pages site.

=item * repos_get_participation_stats

Get a repository's weekly commit count.

=item * repos_get_pull_request_review_protection

Get the pull request review protection on a protected branch.

=item * repos_get_punch_card_stats

Get a repository's hourly commit count for each day.

=item * repos_get_release

Get a release.

=item * repos_get_release_asset

Get a release asset.

=item * repos_get_release_by_tag

Get a release by its tag name.

=item * repos_get_repo_rule_suite

Get a repository rule suite.

=item * repos_get_repo_rule_suites

List a repository's rule suites.

=item * repos_get_repo_ruleset

Get a repository ruleset.

=item * repos_get_repo_ruleset_history

Get a repository ruleset's history.

=item * repos_get_repo_ruleset_version

Get one version of a repository ruleset.

=item * repos_get_repo_rulesets

Get all of a repository's rulesets.

=item * repos_get_status_checks_protection

Get the status checks protection on a protected branch.

=item * repos_get_teams_with_access_to_protected_branch

List the teams that can push to a protected branch.

=item * repos_get_top_paths

Get a repository's top referral paths.

=item * repos_get_top_referrers

Get a repository's top referral sources.

=item * repos_get_users_with_access_to_protected_branch

List the users who can push to a protected branch.

=item * repos_get_views

Get a repository's page views.

=item * repos_get_webhook

Get a repository webhook.

=item * repos_get_webhook_config_for_repo

Get a repository webhook's configuration.

=item * repos_get_webhook_delivery

Get a delivery for a repository webhook.

=item * repos_list_activities

List a repository's activities.

=item * repos_list_attestations

List a repository's artifact attestations for a subject digest.

=item * repos_list_autolinks

Get all of a repository's autolinks.

=item * repos_list_branches

List a repository's branches.

=item * repos_list_branches_for_head_commit

List the branches whose HEAD is a commit.

=item * repos_list_collaborators

List a repository's collaborators.

=item * repos_list_comments_for_commit

List a commit's comments.

=item * repos_list_commit_comments_for_repo

List the commit comments in a repository.

=item * repos_list_commit_statuses_for_ref

List the commit statuses for a reference.

=item * repos_list_custom_deployment_rule_integrations

List the custom deployment rule integrations an environment can use.

=item * repos_list_deploy_keys

List a repository's deploy keys.

=item * repos_list_deployment_branch_policies

List an environment's deployment branch policies.

=item * repos_list_deployment_statuses

List a deployment's statuses.

=item * repos_list_deployments

List a repository's deployments.

=item * repos_list_forks

List a repository's forks.

=item * repos_list_invitations

List a repository's invitations.

=item * repos_list_invitations_for_authenticated_user

List the token user's repository invitations.

=item * repos_list_issue_types

List a repository's issue types.

=item * repos_list_pages_builds

List GitHub Pages builds.

=item * repos_list_planning_statuses

List a repository's planning statuses.

=item * repos_list_public

List public repositories.

=item * repos_list_pull_requests_associated_with_commit

List the pull requests associated with a commit.

=item * repos_list_release_assets

List a release's assets.

=item * repos_list_releases

List a repository's releases.

=item * repos_list_teams

List a repository's teams.

=item * repos_list_webhook_deliveries

List the deliveries for a repository webhook.

=item * repos_list_webhooks

List a repository's webhooks.

=item * repos_merge

Merge a branch.

=item * repos_merge_upstream

Sync a fork's branch with the upstream repository.

=item * repos_ping_webhook

Ping a repository webhook.

=item * repos_redeliver_webhook_delivery

Redeliver a delivery for a repository webhook.

=item * repos_remove_app_access_restrictions

Remove app access restrictions from a protected branch.

=item * repos_remove_collaborator

Remove a collaborator from a repository.

=item * repos_remove_status_check_contexts

Remove status check contexts from a protected branch.

=item * repos_remove_status_check_protection

Remove the status check protection from a protected branch.

=item * repos_remove_team_access_restrictions

Remove team access restrictions from a protected branch.

=item * repos_remove_user_access_restrictions

Remove user access restrictions from a protected branch.

=item * repos_rename_branch

Rename a branch.

=item * repos_request_pages_build

Request a GitHub Pages build.

=item * repos_set_admin_branch_protection

Enforce a branch's protection for administrators.

=item * repos_set_app_access_restrictions

Set the app access restrictions on a protected branch.

=item * repos_set_status_check_contexts

Set the status check contexts on a protected branch.

=item * repos_set_team_access_restrictions

Set the team access restrictions on a protected branch.

=item * repos_set_user_access_restrictions

Set the user access restrictions on a protected branch.

=item * repos_test_push_webhook

Test the push repository webhook.

=item * repos_transfer

Transfer a repository to another owner.

=item * repos_update_branch_protection

Update a branch's protection.

=item * repos_update_commit_comment

Update a commit comment.

=item * repos_update_deployment_branch_policy

Update a deployment branch policy.

=item * repos_update_information_about_pages_site

Update information about a GitHub Pages site.

=item * repos_update_invitation

Update a repository invitation.

=item * repos_update_org_ruleset

Update an organization's repository ruleset.

=item * repos_update_pull_request_review_protection

Update the pull request review protection on a protected branch.

=item * repos_update_release

Update a release.

=item * repos_update_release_asset

Update a release asset.

=item * repos_update_repo_ruleset

Update a repository ruleset.

=item * repos_update_status_check_protection

Update the status check protection on a protected branch.

=item * repos_update_webhook

Update a repository webhook.

=item * repos_update_webhook_config_for_repo

Update a repository webhook's configuration.

=item * repos_upload_release_asset

Upload a release asset.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Repos>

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
