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

=item * repos_add_app_access_restrictions( owner => OWNER, repo => REPO, branch => BRANCH, apps => ARRAY_REF )

Give the apps whose slugs are in C<apps> push access to a protected
branch, and get every app that can push to it as a list of
L<Ghojo::Type::App> objects.

=item * repos_add_collaborator( owner => OWNER, repo => REPO, username => USERNAME [, permission => PERMISSION ] )

Add a collaborator to a repository, or change the C<permission> of
one. When GitHub invites the user, get the invitation as a
L<Ghojo::Type::Repository::Invitation>. When the user already has
access, or GitHub adds them without an invitation, GitHub answers 204
and the success holds no objects.

=item * repos_add_status_check_contexts( owner => OWNER, repo => REPO, branch => BRANCH, contexts => ARRAY_REF )

Add the status checks in C<contexts> to the ones a protected branch
requires, and get the names of all the checks it requires as a list of
L<Ghojo::Type::Value::String> objects.

=item * repos_add_team_access_restrictions( owner => OWNER, repo => REPO, branch => BRANCH, teams => ARRAY_REF )

Give the teams whose slugs are in C<teams> push access to a protected
branch, and get every team that can push to it as a list of
L<Ghojo::Type::Organization::Team> objects.

=item * repos_add_user_access_restrictions( owner => OWNER, repo => REPO, branch => BRANCH, users => ARRAY_REF )

Give the users whose logins are in C<users> push access to a protected
branch, and get every user who can push to it as a list of
L<Ghojo::Type::User> objects.

=item * repos_check_automated_security_fixes( owner => OWNER, repo => REPO )

Check whether Dependabot security updates are on for a repository, and
get a L<Ghojo::Type::Repository::AutomatedSecurityFixes>. When they are
off, GitHub answers 404, and the result has a
L<Ghojo::Error::NotFound>.

=item * repos_check_collaborator( owner => OWNER, repo => REPO, username => USERNAME )

Check whether a user is a collaborator on a repository, and get true or
false. A repository that doesn't exist also gives false.

=item * repos_check_immutable_releases( owner => OWNER, repo => REPO )

Check whether immutable releases are on for a repository, and get a
L<Ghojo::Type::Repository::ImmutableReleases>. When they are off,
GitHub answers 404, and the result has a L<Ghojo::Error::NotFound>.

=item * repos_check_private_vulnerability_reporting( owner => OWNER, repo => REPO )

Check whether private vulnerability reporting is on for a repository,
and get a L<Ghojo::Type::Repository::PrivateVulnerabilityReporting>.

=item * repos_check_vulnerability_alerts( owner => OWNER, repo => REPO )

Check whether vulnerability alerts are on for a repository, and get
true or false. A repository that doesn't exist also gives false.

=item * repos_codeowners_errors( owner => OWNER, repo => REPO [, ref => REF ] )

List the errors in a repository's CODEOWNERS file, as a
L<Ghojo::Type::Repository::CodeownersErrors>.

=item * repos_compare_commits( owner => OWNER, repo => REPO, basehead => BASEHEAD [, page => N, per_page => N ] )

Compare two commits, and get a L<Ghojo::Type::Repository::Comparison>.

=item * repos_create_attestation( owner => OWNER, repo => REPO, bundle => HASH_REF )

Store an artifact attestation from a Sigstore bundle, and get its ID
in a L<Ghojo::Type::Attestation::CreateResult>.

=item * repos_create_autolink( owner => OWNER, repo => REPO, key_prefix => PREFIX, url_template => URL [, is_alphanumeric => BOOLEAN ] )

Create an autolink reference, and get it as a
L<Ghojo::Type::Repository::Autolink>.

=item * repos_create_commit_comment( owner => OWNER, repo => REPO, commit_sha => SHA, body => TEXT [, path => PATH, position => N, line => N ] )

Comment on a commit, and get the comment as a
L<Ghojo::Type::Repository::Commit::Comment>.

=item * repos_create_commit_signature_protection( owner => OWNER, repo => REPO, branch => BRANCH )

Require signed commits on a protected branch, and get the setting as a
L<Ghojo::Type::Repository::Branch::Protection::AdminEnforced>.

=item * repos_create_commit_status( owner => OWNER, repo => REPO, sha => SHA, state => STATE [, target_url => URL, description => TEXT, context => CONTEXT ] )

Create a status for a commit, and get it as a
L<Ghojo::Type::Repository::Commit::Status>.

=item * repos_create_deploy_key( owner => OWNER, repo => REPO, key => KEY [, title => TITLE, read_only => BOOLEAN ] )

Add a deploy key to a repository, and get it as a
L<Ghojo::Type::Repository::DeployKey>.

=item * repos_create_deployment( owner => OWNER, repo => REPO, ref => REF [, task => TASK, auto_merge => BOOLEAN, required_contexts => ARRAY_REF, payload => HASH_REF, environment => NAME, description => TEXT, transient_environment => BOOLEAN, production_environment => BOOLEAN ] )

Create a deployment, and get it as a
L<Ghojo::Type::Repository::Deployment>. When GitHub merges the default
branch into REF instead (a 202), the deployment it holds has no fields;
try again once the merge is done.

=item * repos_create_deployment_branch_policy( owner => OWNER, repo => REPO, environment_name => NAME, name => PATTERN [, type => TYPE ] )

Create a deployment branch policy for an environment, and get it as a
L<Ghojo::Type::Repository::Environment::BranchPolicy>.

=item * repos_create_deployment_protection_rule( owner => OWNER, repo => REPO, environment_name => NAME [, integration_id => ID ] )

Add a custom deployment protection rule to an environment, and get it
as a L<Ghojo::Type::Repository::Environment::DeploymentProtectionRule>.

=item * repos_create_deployment_status( owner => OWNER, repo => REPO, deployment_id => ID, state => STATE [, target_url => URL, log_url => URL, description => TEXT, environment => NAME, environment_url => URL, auto_inactive => BOOLEAN ] )

Create a status for a deployment, and get it as a
L<Ghojo::Type::Repository::Deployment::Status>.

=item * repos_create_for_authenticated_user( name => NAME [, description => TEXT, private => BOOLEAN, ... ] )

Create a repository that the token user owns, and get it as a
L<Ghojo::Type::Repository>.

=item * repos_create_fork( owner => OWNER, repo => REPO [, organization => ORG, name => NAME, default_branch_only => BOOLEAN ] )

Fork a repository, and get the fork as a L<Ghojo::Type::Repository>.
GitHub makes the fork later, so its contents may not be there yet.

=item * repos_create_in_org( org => ORG, name => NAME [, description => TEXT, visibility => VISIBILITY, ... ] )

Create a repository in the organization ORG, and get it as a
L<Ghojo::Type::Repository>.

=item * repos_create_or_update_environment( owner => OWNER, repo => REPO, environment_name => NAME [, wait_timer => MINUTES, prevent_self_review => BOOLEAN, reviewers => ARRAY_REF, deployment_branch_policy => HASH_REF ] )

Create the deployment environment NAME, or change it if it exists, and
get it as a L<Ghojo::Type::Repository::Environment>.

=item * repos_create_or_update_file_contents( owner => OWNER, repo => REPO, path => PATH, message => MESSAGE, content => BASE64 [, sha => SHA, branch => BRANCH, committer => HASH_REF, author => HASH_REF ] )

Create or change the file at PATH in one commit, and get a
L<Ghojo::Type::Repository::Content::FileCommit>. To change a file that
exists, also give its current C<sha>. Encode C<content> as Base64
before the call; Ghojo sends it as given.

=item * repos_create_org_ruleset( org => ORG, name => NAME, enforcement => ENFORCEMENT [, target => TARGET, bypass_actors => ARRAY_REF, conditions => HASH_REF, rules => ARRAY_REF ] )

Create a repository ruleset for the organization ORG, and get it as a
L<Ghojo::Type::Ruleset>.

=item * repos_create_pages_deployment( owner => OWNER, repo => REPO, pages_build_version => VERSION, oidc_token => TOKEN [, artifact_id => ID, artifact_url => URL, environment => NAME ] )

Deploy an artifact to GitHub Pages, and get the deployment as a
L<Ghojo::Type::Repository::Pages::Deployment>. Give at least one of
C<artifact_id> and C<artifact_url>.

=item * repos_create_pages_site( owner => OWNER, repo => REPO [, build_type => TYPE, source => HASH_REF ] )

Create a GitHub Pages site, and get it as a
L<Ghojo::Type::Repository::Pages>. Give at least one of C<build_type>
and C<source>.

=item * repos_create_release( owner => OWNER, repo => REPO, tag_name => TAG [, target_commitish => COMMITISH, name => NAME, body => TEXT, draft => BOOLEAN, prerelease => BOOLEAN, discussion_category_name => CATEGORY, generate_release_notes => BOOLEAN, make_latest => LATEST ] )

Create a release, and get it as a L<Ghojo::Type::Repository::Release>.

=item * repos_create_repo_ruleset( owner => OWNER, repo => REPO, name => NAME, enforcement => ENFORCEMENT [, target => TARGET, bypass_actors => ARRAY_REF, conditions => HASH_REF, rules => ARRAY_REF ] )

Create a ruleset for a repository, and get it as a
L<Ghojo::Type::Ruleset>.

=item * repos_create_using_template( template_owner => OWNER, template_repo => REPO, name => NAME [, owner => OWNER, description => TEXT, include_all_branches => BOOLEAN, private => BOOLEAN, custom_properties => HASH_REF ] )

Create a repository from a template repository, and get it as a
L<Ghojo::Type::Repository>.

=item * repos_create_webhook( owner => OWNER, repo => REPO [, name => NAME, config => HASH_REF, events => ARRAY_REF, active => BOOLEAN ] )

Create a webhook for a repository, and get it as a
L<Ghojo::Type::Hook>.

=item * repos_custom_properties_for_repos_get_repository_values( owner => OWNER, repo => REPO )

Get all of a repository's custom property values, as a list of
L<Ghojo::Type::Organization::CustomProperty::Value> objects.

=item * repos_delete_file( owner => OWNER, repo => REPO, path => PATH, message => MESSAGE, sha => SHA [, branch => BRANCH, committer => HASH_REF, author => HASH_REF ] )

Delete the file at PATH in one commit, and get a
L<Ghojo::Type::Repository::Content::FileCommit>. SHA is the file's
current SHA.

=item * repos_download_tarball_archive( owner => OWNER, repo => REPO, ref => REF )

Download a repository archive of REF as a tar file, and get it as a
L<Ghojo::Type::Download>.

=item * repos_download_zipball_archive( owner => OWNER, repo => REPO, ref => REF )

Download a repository archive of REF as a zip file, and get it as a
L<Ghojo::Type::Download>.

=item * repos_generate_release_notes( owner => OWNER, repo => REPO, tag_name => TAG [, target_commitish => COMMITISH, previous_tag_name => TAG, configuration_file_path => PATH ] )

Generate the notes for a release without saving them, and get them as
a L<Ghojo::Type::Repository::Release::Notes>.

=item * repos_get( owner => OWNER, repo => REPO )

Get the repository, as a L<Ghojo::Type::Repository>.

=item * repos_get_access_restrictions( owner => OWNER, repo => REPO, branch => BRANCH )

Get the access restrictions on a protected branch, as a
L<Ghojo::Type::Repository::Branch::Protection::Restrictions>.

=item * repos_get_admin_branch_protection( owner => OWNER, repo => REPO, branch => BRANCH )

Get whether a branch's protection is enforced for administrators, as a
L<Ghojo::Type::Repository::Branch::Protection::AdminEnforced>.

=item * repos_get_all_deployment_protection_rules( owner => OWNER, repo => REPO, environment_name => NAME )

Get all of an environment's custom deployment protection rules, as a
list of L<Ghojo::Type::Repository::Environment::DeploymentProtectionRule>
objects.

=item * repos_get_all_environments( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

List the repository's deployment environments, as a list of
L<Ghojo::Type::Repository::Environment> objects.

=item * repos_get_all_status_check_contexts( owner => OWNER, repo => REPO, branch => BRANCH )

Get the names of the status checks a protected branch requires, as a
list of L<Ghojo::Type::Value::String> objects.

=item * repos_get_all_topics( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

Get the repository's topics, as a L<Ghojo::Type::Repository::Topic>.

=item * repos_get_apps_with_access_to_protected_branch( owner => OWNER, repo => REPO, branch => BRANCH )

List the apps that can push to a protected branch, as a list of
L<Ghojo::Type::App> objects.

=item * repos_get_autolink( owner => OWNER, repo => REPO, autolink_id => ID )

Get an autolink reference of a repository, as a
L<Ghojo::Type::Repository::Autolink>.

=item * repos_get_branch( owner => OWNER, repo => REPO, branch => BRANCH )

Get a branch, as a L<Ghojo::Type::Repository::Branch>.

=item * repos_get_branch_protection( owner => OWNER, repo => REPO, branch => BRANCH )

Get a branch's protection, as a
L<Ghojo::Type::Repository::Branch::Protection>.

=item * repos_get_clones( owner => OWNER, repo => REPO [, per => PER ] )

Get a repository's clone counts for the last 14 days, as a
L<Ghojo::Type::Repository::Traffic>. PER is C<day> (the default) or
C<week>.

=item * repos_get_collaborator_permission_level( owner => OWNER, repo => REPO, username => USERNAME )

Get a user's permissions for a repository, as a
L<Ghojo::Type::Repository::CollaboratorPermission>.

=item * repos_get_combined_status_for_ref( owner => OWNER, repo => REPO, ref => REF [, per_page => N, page => N ] )

Get the combined status for a reference, as a
L<Ghojo::Type::Repository::Commit::CombinedStatus>.

=item * repos_get_commit( owner => OWNER, repo => REPO, ref => REF [, per_page => N, page => N ] )

Get the commit that REF (a SHA, branch, or tag) names, as a
L<Ghojo::Type::Repository::Commit>.

=item * repos_get_commit_comment( owner => OWNER, repo => REPO, comment_id => ID )

Get a commit comment, as a L<Ghojo::Type::Repository::Commit::Comment>.

=item * repos_get_commit_signature_protection( owner => OWNER, repo => REPO, branch => BRANCH )

Get whether a protected branch requires signed commits, as a
L<Ghojo::Type::Repository::Branch::Protection::AdminEnforced>.

=item * repos_get_community_profile_metrics( owner => OWNER, repo => REPO )

Get a repository's community profile metrics, as a
L<Ghojo::Type::Repository::CommunityProfile>.

=item * repos_get_content( owner => OWNER, repo => REPO, path => PATH [, ref => REF ] )

Get what is at PATH, as a L<Ghojo::Type::Repository::Content> of the
kind it is. Give REF to look at a branch, tag, or commit other than the
default branch.

=item * repos_get_custom_deployment_protection_rule( owner => OWNER, repo => REPO, environment_name => NAME, protection_rule_id => ID )

Get a custom deployment protection rule, as a
L<Ghojo::Type::Repository::Environment::DeploymentProtectionRule>.

=item * repos_get_deploy_key( owner => OWNER, repo => REPO, key_id => ID )

Get a deploy key, as a L<Ghojo::Type::Repository::DeployKey>.

=item * repos_get_deployment( owner => OWNER, repo => REPO, deployment_id => ID )

Get a deployment, as a L<Ghojo::Type::Repository::Deployment>.

=item * repos_get_deployment_branch_policy( owner => OWNER, repo => REPO, environment_name => NAME, branch_policy_id => ID )

Get a deployment branch policy, as a
L<Ghojo::Type::Repository::Environment::BranchPolicy>.

=item * repos_get_deployment_status( owner => OWNER, repo => REPO, deployment_id => ID, status_id => ID )

Get a deployment status, as a
L<Ghojo::Type::Repository::Deployment::Status>.

=item * repos_get_environment( owner => OWNER, repo => REPO, environment_name => NAME )

Get the deployment environment NAME, as a
L<Ghojo::Type::Repository::Environment>.

=item * repos_get_hash_algorithm( owner => OWNER, repo => REPO )

Get a repository's hash algorithm, as a
L<Ghojo::Type::Repository::HashAlgorithm>.

=item * repos_get_latest_pages_build( owner => OWNER, repo => REPO )

Get the latest GitHub Pages build, as a
L<Ghojo::Type::Repository::Pages::Build>.

=item * repos_get_latest_release( owner => OWNER, repo => REPO )

Get a repository's latest release, as a
L<Ghojo::Type::Repository::Release>.

=item * repos_get_org_rule_suite( org => ORG, rule_suite_id => ID [, include_metadata => BOOLEAN ] )

Get an organization rule suite, as a
L<Ghojo::Type::Repository::RuleSuite>.

=item * repos_get_org_ruleset( org => ORG, ruleset_id => ID )

Get an organization repository ruleset, as a L<Ghojo::Type::Ruleset>.

=item * repos_get_pages( owner => OWNER, repo => REPO )

Get a GitHub Pages site, as a L<Ghojo::Type::Repository::Pages>.

=item * repos_get_pages_build( owner => OWNER, repo => REPO, build_id => ID )

Get a GitHub Pages build, as a L<Ghojo::Type::Repository::Pages::Build>.

=item * repos_get_pages_deployment( owner => OWNER, repo => REPO, pages_deployment_id => ID )

Get the status of a GitHub Pages deployment, as a
L<Ghojo::Type::Repository::Pages::Deployment::Status>.

=item * repos_get_pages_health_check( owner => OWNER, repo => REPO )

Get a DNS health check for a GitHub Pages site, as a
L<Ghojo::Type::Repository::Pages::HealthCheck>. While GitHub still runs
the check (a 202), the object has no fields; ask again later.

=item * repos_get_participation_stats( owner => OWNER, repo => REPO )

Get a repository's weekly commit count, as a
L<Ghojo::Type::Repository::ParticipationStats>.

=item * repos_get_pull_request_review_protection( owner => OWNER, repo => REPO, branch => BRANCH )

Get the pull request review protection on a protected branch, as a
L<Ghojo::Type::Repository::Branch::Protection::PullRequestReview>.

=item * repos_get_readme( owner => OWNER, repo => REPO [, ref => REF ] )

Get the repository's README, as a
L<Ghojo::Type::Repository::Content::File>.

=item * repos_get_readme_in_directory( owner => OWNER, repo => REPO, dir => DIR [, ref => REF ] )

Get the README in the directory DIR, as a
L<Ghojo::Type::Repository::Content::File>.

=item * repos_get_release( owner => OWNER, repo => REPO, release_id => ID )

Get a release, as a L<Ghojo::Type::Repository::Release>.

=item * repos_get_release_asset( owner => OWNER, repo => REPO, asset_id => ID )

Get a release asset's description, as a
L<Ghojo::Type::Repository::Release::Asset>.

=item * repos_get_release_by_tag( owner => OWNER, repo => REPO, tag => TAG )

Get a release by its tag name, as a
L<Ghojo::Type::Repository::Release>.

=item * repos_get_repo_rule_suite( owner => OWNER, repo => REPO, rule_suite_id => ID [, include_metadata => BOOLEAN ] )

Get a repository rule suite, as a
L<Ghojo::Type::Repository::RuleSuite>.

=item * repos_get_repo_ruleset( owner => OWNER, repo => REPO, ruleset_id => ID [, includes_parents => BOOLEAN ] )

Get a repository ruleset, as a L<Ghojo::Type::Ruleset>.

=item * repos_get_repo_ruleset_version( owner => OWNER, repo => REPO, ruleset_id => ID, version_id => ID )

Get one version of a repository ruleset, as a
L<Ghojo::Type::Ruleset::Version>.

=item * repos_get_status_checks_protection( owner => OWNER, repo => REPO, branch => BRANCH )

Get the status checks protection on a protected branch, as a
L<Ghojo::Type::Repository::Branch::Protection::StatusChecks>.

=item * repos_get_teams_with_access_to_protected_branch( owner => OWNER, repo => REPO, branch => BRANCH )

List the teams that can push to a protected branch, as a list of
L<Ghojo::Type::Organization::Team> objects.

=item * repos_get_top_paths( owner => OWNER, repo => REPO )

Get a repository's top referral paths, as a list of
L<Ghojo::Type::Repository::Traffic::Path> objects.

=item * repos_get_top_referrers( owner => OWNER, repo => REPO )

Get a repository's top referral sources, as a list of
L<Ghojo::Type::Repository::Traffic::Referrer> objects.

=item * repos_get_users_with_access_to_protected_branch( owner => OWNER, repo => REPO, branch => BRANCH )

List the users who can push to a protected branch, as a list of
L<Ghojo::Type::User> objects.

=item * repos_get_views( owner => OWNER, repo => REPO [, per => PER ] )

Get a repository's page views for the last 14 days, as a
L<Ghojo::Type::Repository::Traffic>. PER is C<day> (the default) or
C<week>.

=item * repos_get_webhook( owner => OWNER, repo => REPO, hook_id => ID )

Get a repository webhook, as a L<Ghojo::Type::Hook>.

=item * repos_get_webhook_config_for_repo( owner => OWNER, repo => REPO, hook_id => ID )

Get a repository webhook's configuration, as a
L<Ghojo::Type::Hook::Config>.

=item * repos_get_webhook_delivery( owner => OWNER, repo => REPO, hook_id => ID, delivery_id => ID )

Get a delivery for a repository webhook, as a
L<Ghojo::Type::Hook::Delivery>.

=item * repos_list_autolinks( owner => OWNER, repo => REPO )

Get all of a repository's autolinks, as a list of
L<Ghojo::Type::Repository::Autolink> objects.

=item * repos_list_branches_for_head_commit( owner => OWNER, repo => REPO, commit_sha => SHA )

List the branches whose HEAD is a commit, as a list of
L<Ghojo::Type::Repository::Branch::Short> objects.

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

=item * repos_list_issue_types( owner => OWNER, repo => REPO )

List a repository's issue types, as a list of
L<Ghojo::Type::Organization::IssueType> objects.

=item * repos_list_languages( owner => OWNER, repo => REPO )

Get the repository's languages, as a list of
L<Ghojo::Type::Repository::Language> objects.

=item * repos_list_planning_statuses( owner => OWNER, repo => REPO )

List a repository's planning statuses, as a list of
L<Ghojo::Type::Repository::PlanningStatus> objects.

=item * repos_list_tags( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

List the repository's tags, as a list of
L<Ghojo::Type::Repository::Tag> objects.

=item * repos_merge( owner => OWNER, repo => REPO, base => BRANCH, head => BRANCH_OR_SHA [, commit_message => MESSAGE ] )

Merge HEAD into the branch BASE, and get the merge commit as a
L<Ghojo::Type::Repository::Commit>. When BASE already has HEAD, there
is nothing to merge: GitHub answers 204, and the success holds no
objects.

=item * repos_merge_upstream( owner => OWNER, repo => REPO, branch => BRANCH )

Sync a fork's branch with the upstream repository, and get how GitHub
merged as a L<Ghojo::Type::Repository::MergedUpstream>.

=item * repos_redeliver_webhook_delivery( owner => OWNER, repo => REPO, hook_id => ID, delivery_id => ID )

Ask GitHub to send a webhook delivery again. GitHub queues it and
sends it later; the success holds no objects.

=item * repos_remove_app_access_restrictions( owner => OWNER, repo => REPO, branch => BRANCH, apps => ARRAY_REF )

Take the apps whose slugs are in C<apps> off the list that can push to
a protected branch, and get the apps that can still push as a list of
L<Ghojo::Type::App> objects.

=item * repos_remove_status_check_contexts( owner => OWNER, repo => REPO, branch => BRANCH, contexts => ARRAY_REF )

Take the status checks in C<contexts> off the ones a protected branch
requires, and get the names of the checks it still requires as a list
of L<Ghojo::Type::Value::String> objects.

=item * repos_remove_team_access_restrictions( owner => OWNER, repo => REPO, branch => BRANCH, teams => ARRAY_REF )

Take the teams whose slugs are in C<teams> off the list that can push
to a protected branch, and get the teams that can still push as a list
of L<Ghojo::Type::Organization::Team> objects.

=item * repos_remove_user_access_restrictions( owner => OWNER, repo => REPO, branch => BRANCH, users => ARRAY_REF )

Take the users whose logins are in C<users> off the list that can push
to a protected branch, and get the users who can still push as a list
of L<Ghojo::Type::User> objects.

=item * repos_rename_branch( owner => OWNER, repo => REPO, branch => BRANCH, new_name => NAME )

Rename a branch, and get it as a L<Ghojo::Type::Repository::Branch>.

=item * repos_replace_all_topics( owner => OWNER, repo => REPO, names => ARRAY_REF )

Replace all of the repository's topics with the ones in C<names>, and
get them as a L<Ghojo::Type::Repository::Topic>.

=item * repos_request_pages_build( owner => OWNER, repo => REPO )

Request a GitHub Pages build, and get its status as a
L<Ghojo::Type::Repository::Pages::Build::Status>.

=item * repos_set_admin_branch_protection( owner => OWNER, repo => REPO, branch => BRANCH )

Enforce a branch's protection for administrators too, and get the
setting as a
L<Ghojo::Type::Repository::Branch::Protection::AdminEnforced>.

=item * repos_set_app_access_restrictions( owner => OWNER, repo => REPO, branch => BRANCH, apps => ARRAY_REF )

Replace the apps that can push to a protected branch with the ones
whose slugs are in C<apps>, and get them as a list of
L<Ghojo::Type::App> objects.

=item * repos_set_status_check_contexts( owner => OWNER, repo => REPO, branch => BRANCH, contexts => ARRAY_REF )

Replace the status checks a protected branch requires with the ones in
C<contexts>, and get their names as a list of
L<Ghojo::Type::Value::String> objects.

=item * repos_set_team_access_restrictions( owner => OWNER, repo => REPO, branch => BRANCH, teams => ARRAY_REF )

Replace the teams that can push to a protected branch with the ones
whose slugs are in C<teams>, and get them as a list of
L<Ghojo::Type::Organization::Team> objects.

=item * repos_set_user_access_restrictions( owner => OWNER, repo => REPO, branch => BRANCH, users => ARRAY_REF )

Replace the users who can push to a protected branch with the ones
whose logins are in C<users>, and get them as a list of
L<Ghojo::Type::User> objects.

=item * repos_transfer( owner => OWNER, repo => REPO, new_owner => OWNER [, new_name => NAME, team_ids => ARRAY_REF ] )

Transfer a repository to another owner, and get it as a
L<Ghojo::Type::Repository>, still showing the original owner. GitHub
does the transfer later.

=item * repos_update( owner => OWNER, repo => REPO [, name => NAME, description => TEXT, private => BOOLEAN, ... ] )

Change any of the repository's settings, and get the updated
L<Ghojo::Type::Repository>.

=item * repos_update_branch_protection( owner => OWNER, repo => REPO, branch => BRANCH, required_status_checks => HASH_REF, enforce_admins => BOOLEAN, required_pull_request_reviews => HASH_REF, restrictions => HASH_REF [, required_linear_history => BOOLEAN, allow_force_pushes => BOOLEAN, allow_deletions => BOOLEAN, block_creations => BOOLEAN, required_conversation_resolution => BOOLEAN, lock_branch => BOOLEAN, allow_fork_syncing => BOOLEAN ] )

Replace all of a branch's protection settings, and get them as a
L<Ghojo::Type::Repository::Branch::Protection>. Give C<undef> for any
of the four required settings to turn it off.

=item * repos_update_commit_comment( owner => OWNER, repo => REPO, comment_id => ID, body => TEXT )

Change a commit comment's text, and get the comment as a
L<Ghojo::Type::Repository::Commit::Comment>.

=item * repos_update_deployment_branch_policy( owner => OWNER, repo => REPO, environment_name => NAME, branch_policy_id => ID, name => PATTERN )

Change a deployment branch policy's name pattern, and get the policy
as a L<Ghojo::Type::Repository::Environment::BranchPolicy>.

=item * repos_update_invitation( owner => OWNER, repo => REPO, invitation_id => ID [, permissions => PERMISSION ] )

Change the permissions a repository invitation offers, and get the
invitation as a L<Ghojo::Type::Repository::Invitation>.

=item * repos_update_org_ruleset( org => ORG, ruleset_id => ID [, name => NAME, target => TARGET, enforcement => ENFORCEMENT, bypass_actors => ARRAY_REF, conditions => HASH_REF, rules => ARRAY_REF ] )

Change an organization repository ruleset, and get it as a
L<Ghojo::Type::Ruleset>.

=item * repos_update_pull_request_review_protection( owner => OWNER, repo => REPO, branch => BRANCH [, dismissal_restrictions => HASH_REF, dismiss_stale_reviews => BOOLEAN, require_code_owner_reviews => BOOLEAN, required_approving_review_count => N, require_last_push_approval => BOOLEAN, bypass_pull_request_allowances => HASH_REF ] )

Change any of the pull request review settings of a protected branch,
and get them as a
L<Ghojo::Type::Repository::Branch::Protection::PullRequestReview>.

=item * repos_update_release( owner => OWNER, repo => REPO, release_id => ID [, tag_name => TAG, target_commitish => COMMITISH, name => NAME, body => TEXT, draft => BOOLEAN, prerelease => BOOLEAN, make_latest => LATEST, discussion_category_name => CATEGORY ] )

Change any of a release's settings, and get the release as a
L<Ghojo::Type::Repository::Release>.

=item * repos_update_release_asset( owner => OWNER, repo => REPO, asset_id => ID [, name => NAME, label => LABEL, state => STATE ] )

Change a release asset's file name, label or state, and get the asset
as a L<Ghojo::Type::Repository::Release::Asset>.

=item * repos_update_repo_ruleset( owner => OWNER, repo => REPO, ruleset_id => ID [, name => NAME, target => TARGET, enforcement => ENFORCEMENT, bypass_actors => ARRAY_REF, conditions => HASH_REF, rules => ARRAY_REF ] )

Change a repository ruleset, and get it as a L<Ghojo::Type::Ruleset>.

=item * repos_update_status_check_protection( owner => OWNER, repo => REPO, branch => BRANCH [, strict => BOOLEAN, contexts => ARRAY_REF, checks => ARRAY_REF ] )

Change whether a protected branch must be up to date before merging
and which status checks it requires, and get the policy as a
L<Ghojo::Type::Repository::Branch::Protection::StatusChecks>.

=item * repos_update_webhook( owner => OWNER, repo => REPO, hook_id => ID [, config => HASH_REF, events => ARRAY_REF, add_events => ARRAY_REF, remove_events => ARRAY_REF, active => BOOLEAN ] )

Change a repository webhook's configuration, events, or whether it is
active, and get it as a L<Ghojo::Type::Hook>. Give the webhook's
secret again in C<config>, or GitHub removes it.

=item * repos_update_webhook_config_for_repo( owner => OWNER, repo => REPO, hook_id => ID [, url => URL, content_type => TYPE, secret => SECRET, insecure_ssl => SETTING ] )

Change a repository webhook's URL, content type, secret or SSL
setting, and get its configuration as a L<Ghojo::Type::Hook::Config>.

=item * repos_upload_release_asset( owner => OWNER, repo => REPO, release_id => ID, name => NAME [, content => BYTES, label => LABEL, content_type => TYPE ] )

Upload BYTES as a release asset named NAME, with the media type TYPE
(C<application/octet-stream> without it), and get it as a
L<Ghojo::Type::Repository::Release::Asset>.

=back

Each of these succeeds with a 204. This response returns no message
body.

=over 4

=item * repos_accept_invitation_for_authenticated_user( invitation_id => ID )

Accept a repository invitation for the token user. GitHub may answer
304 instead, and that success holds no objects either.

=item * repos_cancel_pages_deployment( owner => OWNER, repo => REPO, pages_deployment_id => ID )

Cancel a GitHub Pages deployment.

=item * repos_create_dispatch_event( owner => OWNER, repo => REPO, event_type => TYPE [, client_payload => HASH_REF ] )

Send a C<repository_dispatch> event named TYPE.

=item * repos_custom_properties_for_repos_create_or_update_repository_values( owner => OWNER, repo => REPO, properties => ARRAY_REF )

Set or change a repository's custom property values. A property whose
value is C<undef> is unset.

=item * repos_decline_invitation_for_authenticated_user( invitation_id => ID )

Decline a repository invitation for the token user. GitHub may answer
304 instead, and that success holds no objects either.

=item * repos_delete( owner => OWNER, repo => REPO )

Delete the repository.

=item * repos_delete_access_restrictions( owner => OWNER, repo => REPO, branch => BRANCH )

Remove the access restrictions from a protected branch.

=item * repos_delete_admin_branch_protection( owner => OWNER, repo => REPO, branch => BRANCH )

Stop enforcing a branch's protection for administrators.

=item * repos_delete_an_environment( owner => OWNER, repo => REPO, environment_name => NAME )

Delete the deployment environment NAME.

=item * repos_delete_autolink( owner => OWNER, repo => REPO, autolink_id => ID )

Delete an autolink reference from a repository.

=item * repos_delete_branch_protection( owner => OWNER, repo => REPO, branch => BRANCH )

Remove a branch's protection.

=item * repos_delete_commit_comment( owner => OWNER, repo => REPO, comment_id => ID )

Delete a commit comment.

=item * repos_delete_commit_signature_protection( owner => OWNER, repo => REPO, branch => BRANCH )

Stop requiring signed commits on a protected branch.

=item * repos_delete_deploy_key( owner => OWNER, repo => REPO, key_id => ID )

Delete a deploy key.

=item * repos_delete_deployment( owner => OWNER, repo => REPO, deployment_id => ID )

Delete a deployment.

=item * repos_delete_deployment_branch_policy( owner => OWNER, repo => REPO, environment_name => NAME, branch_policy_id => ID )

Delete a deployment branch policy.

=item * repos_delete_invitation( owner => OWNER, repo => REPO, invitation_id => ID )

Delete a repository invitation.

=item * repos_delete_org_ruleset( org => ORG, ruleset_id => ID )

Delete an organization repository ruleset.

=item * repos_delete_pages_site( owner => OWNER, repo => REPO )

Delete a GitHub Pages site.

=item * repos_delete_pull_request_review_protection( owner => OWNER, repo => REPO, branch => BRANCH )

Stop requiring pull request reviews on a protected branch.

=item * repos_delete_release( owner => OWNER, repo => REPO, release_id => ID )

Delete a release.

=item * repos_delete_release_asset( owner => OWNER, repo => REPO, asset_id => ID )

Delete a release asset.

=item * repos_delete_repo_ruleset( owner => OWNER, repo => REPO, ruleset_id => ID )

Delete a repository ruleset.

=item * repos_delete_webhook( owner => OWNER, repo => REPO, hook_id => ID )

Delete a repository webhook.

=item * repos_disable_automated_security_fixes( owner => OWNER, repo => REPO )

Turn off Dependabot security updates for a repository.

=item * repos_disable_deployment_protection_rule( owner => OWNER, repo => REPO, environment_name => NAME, protection_rule_id => ID )

Turn off a custom protection rule for an environment.

=item * repos_disable_immutable_releases( owner => OWNER, repo => REPO )

Turn off immutable releases for a repository.

=item * repos_disable_private_vulnerability_reporting( owner => OWNER, repo => REPO )

Turn off private vulnerability reporting for a repository.

=item * repos_disable_vulnerability_alerts( owner => OWNER, repo => REPO )

Turn off vulnerability alerts for a repository.

=item * repos_enable_automated_security_fixes( owner => OWNER, repo => REPO )

Turn on Dependabot security updates for a repository.

=item * repos_enable_immutable_releases( owner => OWNER, repo => REPO )

Turn on immutable releases for a repository.

=item * repos_enable_private_vulnerability_reporting( owner => OWNER, repo => REPO )

Turn on private vulnerability reporting for a repository.

=item * repos_enable_vulnerability_alerts( owner => OWNER, repo => REPO )

Turn on vulnerability alerts and the dependency graph for a
repository. GitHub may answer 202 instead, when it also restores
earlier Dependabot alerts, which happens later; that success holds no
objects either.

=item * repos_ping_webhook( owner => OWNER, repo => REPO, hook_id => ID )

Send a C<ping> event to a repository webhook.

=item * repos_remove_collaborator( owner => OWNER, repo => REPO, username => USERNAME )

Remove a collaborator from a repository.

=item * repos_remove_status_check_protection( owner => OWNER, repo => REPO, branch => BRANCH )

Remove the status check protection from a protected branch.

=item * repos_test_push_webhook( owner => OWNER, repo => REPO, hook_id => ID )

Send the latest push to a repository webhook that subscribes to
C<push> events.

=item * repos_update_information_about_pages_site( owner => OWNER, repo => REPO [, cname => DOMAIN, https_enforced => BOOLEAN, build_type => TYPE, source => HASH_REF ] )

Change a GitHub Pages site's custom domain, HTTPS setting, build type
or source. Give at least one of them; C<undef> for C<cname> removes
the custom domain.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * repos_get_branch_rules( owner => OWNER, repo => REPO, branch => BRANCH [, per_page => N, page => N ] )

Get the rules that apply to a branch.

=item * repos_get_code_frequency_stats( owner => OWNER, repo => REPO )

Get a repository's weekly commit activity.

=item * repos_get_commit_activity_stats( owner => OWNER, repo => REPO )

Get the last year of a repository's commit activity.

=item * repos_get_contributors_stats( owner => OWNER, repo => REPO )

Get the commit activity of all of a repository's contributors.

=item * repos_get_org_rule_suites( org => ORG [, ref => REF, repository_name => NAME, time_period => PERIOD, actor_name => NAME, rule_suite_result => RESULT, evaluate_status => STATUS, per_page => N, page => N ] )

List an organization's rule suites.

=item * repos_get_org_rulesets( org => ORG [, per_page => N, page => N, targets => TARGETS ] )

List an organization's repository rulesets.

=item * repos_get_punch_card_stats( owner => OWNER, repo => REPO )

Get a repository's hourly commit count for each day.

=item * repos_get_repo_rule_suites( owner => OWNER, repo => REPO [, ref => REF, time_period => PERIOD, actor_name => LOGIN, rule_suite_result => RESULT, evaluate_status => STATUS, per_page => N, page => N ] )

List a repository's rule suites.

=item * repos_get_repo_ruleset_history( owner => OWNER, repo => REPO, ruleset_id => ID [, per_page => N, page => N ] )

Get a repository ruleset's history.

=item * repos_get_repo_rulesets( owner => OWNER, repo => REPO [, includes_parents => BOOLEAN, targets => TARGETS, per_page => N, page => N ] )

Get all of a repository's rulesets.

=item * repos_list_activities( owner => OWNER, repo => REPO [, direction => DIRECTION, ref => REF, actor => LOGIN, time_period => PERIOD, activity_type => TYPE, per_page => N, before => CURSOR, after => CURSOR ] )

List a repository's activities.

=item * repos_list_attestations( owner => OWNER, repo => REPO, subject_digest => DIGEST [, predicate_type => TYPE, per_page => N, before => CURSOR, after => CURSOR ] )

List a repository's artifact attestations for a subject digest.

=item * repos_list_branches( owner => OWNER, repo => REPO [, protected => BOOLEAN, per_page => N, page => N ] )

List a repository's branches.

=item * repos_list_collaborators( owner => OWNER, repo => REPO [, affiliation => AFFILIATION, permission => PERMISSION, per_page => N, page => N ] )

List a repository's collaborators.

=item * repos_list_comments_for_commit( owner => OWNER, repo => REPO, commit_sha => SHA [, per_page => N, page => N ] )

List a commit's comments.

=item * repos_list_commit_comments_for_repo( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

List the commit comments in a repository.

=item * repos_list_commit_statuses_for_ref( owner => OWNER, repo => REPO, ref => REF [, per_page => N, page => N ] )

List the commit statuses for a reference.

=item * repos_list_custom_deployment_rule_integrations( owner => OWNER, repo => REPO, environment_name => NAME [, per_page => N, page => N ] )

List the custom deployment rule integrations an environment can use.

=item * repos_list_deploy_keys( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

List a repository's deploy keys.

=item * repos_list_deployment_branch_policies( owner => OWNER, repo => REPO, environment_name => NAME [, per_page => N, page => N ] )

List an environment's deployment branch policies.

=item * repos_list_deployment_statuses( owner => OWNER, repo => REPO, deployment_id => ID [, per_page => N, page => N ] )

List a deployment's statuses.

=item * repos_list_deployments( owner => OWNER, repo => REPO [, sha => SHA, ref => REF, task => TASK, environment => ENVIRONMENT, per_page => N, page => N ] )

List a repository's deployments.

=item * repos_list_forks( owner => OWNER, repo => REPO [, sort => SORT, per_page => N, page => N ] )

List a repository's forks.

=item * repos_list_invitations( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

List a repository's invitations.

=item * repos_list_invitations_for_authenticated_user( [ per_page => N, page => N ] )

List the token user's repository invitations.

=item * repos_list_pages_builds( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

List GitHub Pages builds.

=item * repos_list_public( [ since => ID ] )

List public repositories.

=item * repos_list_pull_requests_associated_with_commit( owner => OWNER, repo => REPO, commit_sha => SHA [, per_page => N, page => N ] )

List the pull requests associated with a commit.

=item * repos_list_release_assets( owner => OWNER, repo => REPO, release_id => ID [, per_page => N, page => N ] )

List a release's assets.

=item * repos_list_releases( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

List a repository's releases.

=item * repos_list_teams( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

List a repository's teams.

=item * repos_list_webhook_deliveries( owner => OWNER, repo => REPO, hook_id => ID [, status => STATUS, per_page => N, cursor => CURSOR ] )

List the deliveries for a repository webhook.

=item * repos_list_webhooks( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

List a repository's webhooks.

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
