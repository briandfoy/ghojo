#!perl

=encoding utf8

=head1 NAME

repos.t - test Ghojo::Plumbing::Repos

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Repos>, then
read the test repository from GitHub.

The tests that read contact GitHub. They look at the real test
repository that C<GHOJO_TEST_OWNER> and C<GHOJO_TEST_REPO> name (see
F<t-v2/.env>). Nothing here changes a repository: the tests that send
a POST, a PUT, a PATCH, or a DELETE send it to a repository or
organization that doesn't exist, or to an invitation that can't
exist. The
authenticated ones use the token from L<Local::TestUtils/api_token>,
and fail if there is no token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Repos';
my $owner = $ENV{GHOJO_TEST_OWNER};
my $repo  = $ENV{GHOJO_TEST_REPO};

my @no_repo = ( owner => 'briandfoy', repo => 'ghojo-no-such-repo' );
my $no_org  = 'ghojo-no-such-org';

my %implemented = (
	'repos/accept-invitation-for-authenticated-user' => [ 'PATCH /user/repository_invitations/{invitation_id}',                                              undef ],
	'repos/add-app-access-restrictions'          =>[ 'POST /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps',                         'Ghojo::Type::App' ],
	'repos/add-collaborator'                     => [ 'PUT /repos/{owner}/{repo}/collaborators/{username}',                                                'Ghojo::Type::Repository::Invitation' ],
	'repos/add-status-check-contexts'            => [ 'POST /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts',            'Ghojo::Type::Value::String' ],
	'repos/add-team-access-restrictions'         => [ 'POST /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams',                        'Ghojo::Type::Organization::Team' ],
	'repos/add-user-access-restrictions'         => [ 'POST /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users',                        'Ghojo::Type::User' ],
	'repos/cancel-pages-deployment'              => [ 'POST /repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}/cancel',                         undef ],
	'repos/create-attestation'                   => [ 'POST /repos/{owner}/{repo}/attestations',                                                           'Ghojo::Type::Attestation::CreateResult' ],
	'repos/create-autolink'                      => [ 'POST /repos/{owner}/{repo}/autolinks',                                                              'Ghojo::Type::Repository::Autolink' ],
	'repos/create-commit-comment'                => [ 'POST /repos/{owner}/{repo}/commits/{commit_sha}/comments',                                          'Ghojo::Type::Repository::Commit::Comment' ],
	'repos/create-commit-signature-protection'   => [ 'POST /repos/{owner}/{repo}/branches/{branch}/protection/required_signatures',                       'Ghojo::Type::Repository::Branch::Protection::AdminEnforced' ],
	'repos/create-commit-status'                 => [ 'POST /repos/{owner}/{repo}/statuses/{sha}',                                                         'Ghojo::Type::Repository::Commit::Status' ],
	'repos/create-deploy-key'                    => [ 'POST /repos/{owner}/{repo}/keys',                                                                   'Ghojo::Type::Repository::DeployKey' ],
	'repos/create-deployment'                    => [ 'POST /repos/{owner}/{repo}/deployments',                                                            'Ghojo::Type::Repository::Deployment' ],
	'repos/create-deployment-branch-policy'      => [ 'POST /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies',             'Ghojo::Type::Repository::Environment::BranchPolicy' ],
	'repos/create-deployment-protection-rule'    => [ 'POST /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules',            'Ghojo::Type::Repository::Environment::DeploymentProtectionRule' ],
	'repos/create-deployment-status'             => [ 'POST /repos/{owner}/{repo}/deployments/{deployment_id}/statuses',                                   'Ghojo::Type::Repository::Deployment::Status' ],
	'repos/create-dispatch-event'                => [ 'POST /repos/{owner}/{repo}/dispatches',                                                             undef ],
	'repos/create-for-authenticated-user'        => [ 'POST /user/repos',                                                                                  'Ghojo::Type::Repository' ],
	'repos/create-fork'                          => [ 'POST /repos/{owner}/{repo}/forks',                                                                  'Ghojo::Type::Repository' ],
	'repos/create-in-org'                        => [ 'POST /orgs/{org}/repos',                                                                            'Ghojo::Type::Repository' ],
	'repos/create-or-update-environment'         => [ 'PUT /repos/{owner}/{repo}/environments/{environment_name}',                                         'Ghojo::Type::Repository::Environment' ],
	'repos/create-or-update-file-contents'       => [ 'PUT /repos/{owner}/{repo}/contents/{path}',                                                         'Ghojo::Type::Repository::Content::FileCommit' ],
	'repos/create-org-ruleset'                   => [ 'POST /orgs/{org}/rulesets',                                                                         'Ghojo::Type::Ruleset' ],
	'repos/create-pages-deployment'              => [ 'POST /repos/{owner}/{repo}/pages/deployments',                                                      'Ghojo::Type::Repository::Pages::Deployment' ],
	'repos/create-pages-site'                    => [ 'POST /repos/{owner}/{repo}/pages',                                                                  'Ghojo::Type::Repository::Pages' ],
	'repos/create-release'                       => [ 'POST /repos/{owner}/{repo}/releases',                                                               'Ghojo::Type::Repository::Release' ],
	'repos/create-repo-ruleset'                  => [ 'POST /repos/{owner}/{repo}/rulesets',                                                               'Ghojo::Type::Ruleset' ],
	'repos/create-using-template'                => [ 'POST /repos/{template_owner}/{template_repo}/generate',                                              'Ghojo::Type::Repository' ],
	'repos/create-webhook'                       => [ 'POST /repos/{owner}/{repo}/hooks',                                                                  'Ghojo::Type::Hook' ],
	'repos/custom-properties-for-repos-create-or-update-repository-values' => [ 'PATCH /repos/{owner}/{repo}/properties/values',                             undef ],
	'repos/decline-invitation-for-authenticated-user' => [ 'DELETE /user/repository_invitations/{invitation_id}',                                               undef ],
	'repos/delete'                               => [ 'DELETE /repos/{owner}/{repo}',                                                                      undef ],
	'repos/delete-access-restrictions'           => [ 'DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions',                            undef ],
	'repos/delete-admin-branch-protection'       => [ 'DELETE /repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins',                          undef ],
	'repos/delete-an-environment'                => [ 'DELETE /repos/{owner}/{repo}/environments/{environment_name}',                                      undef ],
	'repos/delete-autolink'                      => [ 'DELETE /repos/{owner}/{repo}/autolinks/{autolink_id}',                                              undef ],
	'repos/delete-branch-protection'             => [ 'DELETE /repos/{owner}/{repo}/branches/{branch}/protection',                                         undef ],
	'repos/delete-commit-comment'                => [ 'DELETE /repos/{owner}/{repo}/comments/{comment_id}',                                                undef ],
	'repos/delete-commit-signature-protection'   => [ 'DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_signatures',                     undef ],
	'repos/delete-deploy-key'                    => [ 'DELETE /repos/{owner}/{repo}/keys/{key_id}',                                                        undef ],
	'repos/delete-deployment'                    => [ 'DELETE /repos/{owner}/{repo}/deployments/{deployment_id}',                                          undef ],
	'repos/delete-deployment-branch-policy'      => [ 'DELETE /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}', undef ],
	'repos/delete-file'                          => [ 'DELETE /repos/{owner}/{repo}/contents/{path}',                                                      'Ghojo::Type::Repository::Content::FileCommit' ],
	'repos/delete-invitation'                    => [ 'DELETE /repos/{owner}/{repo}/invitations/{invitation_id}',                                          undef ],
	'repos/delete-org-ruleset'                   => [ 'DELETE /orgs/{org}/rulesets/{ruleset_id}',                                                          undef ],
	'repos/delete-pages-site'                    => [ 'DELETE /repos/{owner}/{repo}/pages',                                                                undef ],
	'repos/delete-pull-request-review-protection' => [ 'DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews',          undef ],
	'repos/delete-release'                       => [ 'DELETE /repos/{owner}/{repo}/releases/{release_id}',                                                undef ],
	'repos/delete-release-asset'                 => [ 'DELETE /repos/{owner}/{repo}/releases/assets/{asset_id}',                                           undef ],
	'repos/delete-repo-ruleset'                  => [ 'DELETE /repos/{owner}/{repo}/rulesets/{ruleset_id}',                                                undef ],
	'repos/delete-webhook'                       => [ 'DELETE /repos/{owner}/{repo}/hooks/{hook_id}',                                                      undef ],
	'repos/disable-automated-security-fixes'     => [ 'DELETE /repos/{owner}/{repo}/automated-security-fixes',                                             undef ],
	'repos/disable-deployment-protection-rule'   => [ 'DELETE /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/{protection_rule_id}', undef ],
	'repos/disable-immutable-releases'           => [ 'DELETE /repos/{owner}/{repo}/immutable-releases',                                                   undef ],
	'repos/disable-private-vulnerability-reporting' => [ 'DELETE /repos/{owner}/{repo}/private-vulnerability-reporting',                                    undef ],
	'repos/disable-vulnerability-alerts'         => [ 'DELETE /repos/{owner}/{repo}/vulnerability-alerts',                                                 undef ],
	'repos/enable-automated-security-fixes'      => [ 'PUT /repos/{owner}/{repo}/automated-security-fixes',                                                undef ],
	'repos/enable-immutable-releases'            => [ 'PUT /repos/{owner}/{repo}/immutable-releases',                                                      undef ],
	'repos/enable-private-vulnerability-reporting' => [ 'PUT /repos/{owner}/{repo}/private-vulnerability-reporting',                                       undef ],
	'repos/enable-vulnerability-alerts'          => [ 'PUT /repos/{owner}/{repo}/vulnerability-alerts',                                                    undef ],
	'repos/generate-release-notes'               => [ 'POST /repos/{owner}/{repo}/releases/generate-notes',                                                'Ghojo::Type::Repository::Release::Notes' ],
	'repos/get'                                  => [ 'GET /repos/{owner}/{repo}',                                                                         'Ghojo::Type::Repository' ],
	'repos/get-all-environments'           => [ 'GET /repos/{owner}/{repo}/environments',                           'Ghojo::Type::Repository::Environment' ],
	'repos/get-all-topics'                 => [ 'GET /repos/{owner}/{repo}/topics',                                 'Ghojo::Type::Repository::Topic' ],
	'repos/get-commit'                     => [ 'GET /repos/{owner}/{repo}/commits/{ref}',                          'Ghojo::Type::Repository::Commit' ],
	'repos/get-content'                    => [ 'GET /repos/{owner}/{repo}/contents/{path}',                        'Ghojo::Type::Repository::Content' ],
	'repos/get-environment'                => [ 'GET /repos/{owner}/{repo}/environments/{environment_name}',        'Ghojo::Type::Repository::Environment' ],
	'repos/get-readme'                     => [ 'GET /repos/{owner}/{repo}/readme',                                 'Ghojo::Type::Repository::Content::File' ],
	'repos/get-readme-in-directory'        => [ 'GET /repos/{owner}/{repo}/readme/{dir}',                           'Ghojo::Type::Repository::Content::File' ],
	'repos/list-commits'                   => [ 'GET /repos/{owner}/{repo}/commits',                                'Ghojo::Type::Repository::Commit' ],
	'repos/list-contributors'              => [ 'GET /repos/{owner}/{repo}/contributors',                           'Ghojo::Type::Repository::Contributor' ],
	'repos/list-for-authenticated-user'    => [ 'GET /user/repos',                                                  'Ghojo::Type::Repository' ],
	'repos/list-for-org'                   => [ 'GET /orgs/{org}/repos',                                            'Ghojo::Type::Repository' ],
	'repos/list-for-user'                  => [ 'GET /users/{username}/repos',                                      'Ghojo::Type::Repository' ],
	'repos/list-languages'                 => [ 'GET /repos/{owner}/{repo}/languages',                              'Ghojo::Type::Repository::Language' ],
	'repos/list-tags'                      => [ 'GET /repos/{owner}/{repo}/tags',                                   'Ghojo::Type::Repository::Tag' ],
	'repos/merge'                          => [ 'POST /repos/{owner}/{repo}/merges',                                'Ghojo::Type::Repository::Commit' ],
	'repos/merge-upstream'                 => [ 'POST /repos/{owner}/{repo}/merge-upstream',                        'Ghojo::Type::Repository::MergedUpstream' ],
	'repos/ping-webhook'                   => [ 'POST /repos/{owner}/{repo}/hooks/{hook_id}/pings',                 undef ],
	'repos/redeliver-webhook-delivery'     => [ 'POST /repos/{owner}/{repo}/hooks/{hook_id}/deliveries/{delivery_id}/attempts', 'empty_object' ],
	'repos/remove-app-access-restrictions'       => [ 'DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps',                       'Ghojo::Type::App' ],
	'repos/remove-collaborator'                  => [ 'DELETE /repos/{owner}/{repo}/collaborators/{username}',                                             undef ],
	'repos/remove-status-check-contexts'         => [ 'DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts',         'Ghojo::Type::Value::String' ],
	'repos/remove-status-check-protection'       => [ 'DELETE /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks',                  undef ],
	'repos/remove-team-access-restrictions'      => [ 'DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams',                      'Ghojo::Type::Organization::Team' ],
	'repos/remove-user-access-restrictions'      => [ 'DELETE /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users',                      'Ghojo::Type::User' ],
	'repos/rename-branch'                  => [ 'POST /repos/{owner}/{repo}/branches/{branch}/rename',              'Ghojo::Type::Repository::Branch' ],
	'repos/replace-all-topics'             => [ 'PUT /repos/{owner}/{repo}/topics',                                 'Ghojo::Type::Repository::Topic' ],
	'repos/request-pages-build'            => [ 'POST /repos/{owner}/{repo}/pages/builds',                          'Ghojo::Type::Repository::Pages::Build::Status' ],
	'repos/set-admin-branch-protection'    => [ 'POST /repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins', 'Ghojo::Type::Repository::Branch::Protection::AdminEnforced' ],
	'repos/set-app-access-restrictions'    => [ 'PUT /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps', 'Ghojo::Type::App' ],
	'repos/set-status-check-contexts'      => [ 'PUT /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts', 'Ghojo::Type::Value::String' ],
	'repos/set-team-access-restrictions'   => [ 'PUT /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams', 'Ghojo::Type::Organization::Team' ],
	'repos/set-user-access-restrictions'   => [ 'PUT /repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users', 'Ghojo::Type::User' ],
	'repos/test-push-webhook'              => [ 'POST /repos/{owner}/{repo}/hooks/{hook_id}/tests',                 undef ],
	'repos/transfer'                       => [ 'POST /repos/{owner}/{repo}/transfer',                              'Ghojo::Type::Repository' ],
	'repos/update'                         => [ 'PATCH /repos/{owner}/{repo}',                                      'Ghojo::Type::Repository' ],
	'repos/update-branch-protection'       => [ 'PUT /repos/{owner}/{repo}/branches/{branch}/protection',           'Ghojo::Type::Repository::Branch::Protection' ],
	'repos/update-commit-comment'          => [ 'PATCH /repos/{owner}/{repo}/comments/{comment_id}',                'Ghojo::Type::Repository::Commit::Comment' ],
	'repos/update-deployment-branch-policy' => [ 'PUT /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}', 'Ghojo::Type::Repository::Environment::BranchPolicy' ],
	'repos/update-information-about-pages-site' => [ 'PUT /repos/{owner}/{repo}/pages',                             undef ],
	'repos/update-invitation'              => [ 'PATCH /repos/{owner}/{repo}/invitations/{invitation_id}',          'Ghojo::Type::Repository::Invitation' ],
	'repos/update-org-ruleset'             => [ 'PUT /orgs/{org}/rulesets/{ruleset_id}',                            'Ghojo::Type::Ruleset' ],
	'repos/update-pull-request-review-protection' => [ 'PATCH /repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews', 'Ghojo::Type::Repository::Branch::Protection::PullRequestReview' ],
	'repos/update-release'                 => [ 'PATCH /repos/{owner}/{repo}/releases/{release_id}',                'Ghojo::Type::Repository::Release' ],
	'repos/update-release-asset'           => [ 'PATCH /repos/{owner}/{repo}/releases/assets/{asset_id}',           'Ghojo::Type::Repository::Release::Asset' ],
	'repos/update-repo-ruleset'            => [ 'PUT /repos/{owner}/{repo}/rulesets/{ruleset_id}',                  'Ghojo::Type::Ruleset' ],
	'repos/update-status-check-protection' => [ 'PATCH /repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks', 'Ghojo::Type::Repository::Branch::Protection::StatusChecks' ],
	'repos/update-webhook'                 => [ 'PATCH /repos/{owner}/{repo}/hooks/{hook_id}',                      'Ghojo::Type::Hook' ],
	'repos/update-webhook-config-for-repo' => [ 'PATCH /repos/{owner}/{repo}/hooks/{hook_id}/config',               'Ghojo::Type::Hook::Config' ],
	'repos/upload-release-asset'           =>[ 'POST /repos/{owner}/{repo}/releases/{release_id}/assets',          'Ghojo::Type::Repository::Release::Asset' ],
	);

my %paged = map { $_ => 1 } qw(
	repos/get-all-environments
	repos/list-commits
	repos/list-contributors
	repos/list-for-authenticated-user
	repos/list-for-org
	repos/list-for-user
	repos/list-tags
	);

my %mapped = map { $_ => 1 } qw(
	repos/list-languages
	);

my %listed = map { $_ => 1 } qw(
	repos/add-status-check-contexts
	repos/get-all-status-check-contexts
	repos/remove-status-check-contexts
	repos/set-status-check-contexts
	);

my %any_of = (
	'repos/create-pages-deployment'             => [ [ 'artifact_id' ], [ 'artifact_url' ] ],
	'repos/create-pages-site'                   => [ [ 'source' ], [ 'build_type' ] ],
	'repos/update-information-about-pages-site' => [ [ 'build_type' ], [ 'source' ], [ 'cname' ], [ 'https_enforced' ] ],
	);

my %private_scopes = (
	'repos/create-for-authenticated-user'           => [ 'repo' ],
	'repos/create-in-org'                           => [ 'repo' ],
	'repos/create-using-template'                   => [ 'repo' ],
	'repos/get-all-deployment-protection-rules'     => [ 'repo' ],
	'repos/get-all-environments'                    => [ 'repo' ],
	'repos/get-custom-deployment-protection-rule'   => [ 'repo' ],
	'repos/get-deployment-branch-policy'            => [ 'repo' ],
	'repos/get-environment'                         => [ 'repo' ],
	'repos/get-pages-health-check'                  => [ 'repo' ],
	'repos/list-custom-deployment-rule-integrations' => [ 'repo' ],
	'repos/list-deployment-branch-policies'         => [ 'repo' ],
	'repos/list-planning-statuses'                  => [ 'repo' ],
	'repos/list-teams'                              => [ 'repo' ],
	);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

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

The table has all 204 operations whose C<operationId> starts with
C<repos/>, including the 7 organization ruleset and rule suite
operations in GitHub's C<orgs> category.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 204, 'has 204 operations';
	is scalar( grep { ! m{\Arepos/} } @operations ), 0, 'every one is a repos operation';
	is scalar( grep { m{\Arepos/[a-z-]+-org-rule} } @operations ), 7, 'has 7 organization ruleset operations';
	};

=item * implemented

Each of the 112 implemented operations has its method and path, every
key of a full entry, its return type, a doc link pinned to the API
version, and each placeholder in its path as a required path
parameter, in order. The list operations come in pages, only the
environments list has a C<list_key>, only the languages list is a
C<map>, and only adding, setting, and removing status check contexts
are a C<list>, which adds that key to the entry. Creating a Pages
site, creating a Pages deployment, and updating a Pages site have
C<any_of>. The operations that need more scopes for a private
repository have C<private_scopes>.

=cut

subtest 'implemented' => sub {
	is scalar keys %implemented, 112, 'has 112 implemented operations';

	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		my( $method_path, $returns ) = $implemented{$id}->@*;

		is "$endpoint->{method} $endpoint->{path}", $method_path, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, ( $mapped{$id} ? 'map' : () ), ( $listed{$id} ? 'list' : () ), ( $any_of{$id} ? 'any_of' : () ), ( $private_scopes{$id} ? 'private_scopes' : () ), ( defined $endpoint->{base_url} ? 'base_url' : () ), ( defined $endpoint->{content_type} ? 'content_type' : () ) ], "$id has every key";
		ok ! $endpoint->{stub}, "$id is not a stub";
		is_deeply $endpoint->{any_of}, $any_of{$id}, "$id any_of";
		is !! $endpoint->{list}, !! $listed{$id}, "$id list";
		is_deeply $endpoint->{private_scopes}, $private_scopes{$id}, "$id private_scopes";
		is $endpoint->{returns}, $returns, "$id return type";
		is !! $endpoint->{map}, !! $mapped{$id}, "$id map";
		ok scalar $endpoint->{success}->@*, "$id has a success status";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/\S+\?apiVersion=2026-03-10#}, "$id docs";
		is !! $endpoint->{pages}, !! $paged{$id}, "$id pages";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";

		my @bad_in = grep { $_->{in} !~ m/\A(?:path|query|body|raw|header)\z/ } $endpoint->{parameters}->@*;
		is scalar @bad_in, 0, "$id puts every parameter in the path, query, body, raw body, or a header";
		}

	is $class->endpoints->{'repos/get-all-environments'}{list_key}, 'environments', 'environments list_key';
	};

=item * statuses

Creating a repository succeeds with a 201, deleting one with a 204, and
creating or updating a file with a 200 or 201.

=cut

subtest 'statuses' => sub {
	my $endpoints = $class->endpoints;
	is_deeply $endpoints->{'repos/create-for-authenticated-user'}{success}, [ 201 ], 'create for the user';
	is_deeply $endpoints->{'repos/create-in-org'}{success}, [ 201 ], 'create in an org';
	is_deeply $endpoints->{'repos/delete'}{success}, [ 204 ], 'delete';
	is_deeply $endpoints->{'repos/delete-an-environment'}{success}, [ 204 ], 'delete an environment';
	is_deeply $endpoints->{'repos/create-or-update-file-contents'}{success}, [ 200, 201 ], 'create or update a file';
	is_deeply $endpoints->{'repos/delete'}{scopes}, [ 'delete_repo' ], 'delete needs delete_repo';
	};

=item * success

Each POST operation, and each DELETE and PUT operation implemented
with them, succeeds with the statuses GitHub lists for it. A fork, a
transfer, and a webhook redelivery succeed with a 202, because GitHub
does the work later. A merge succeeds with a 201, or with a 204 when
there is nothing to merge. Declining an invitation succeeds with a 204
or a 304, neither with a body. Removing apps, teams, users, or status
check contexts from a protected branch succeeds with a 200 and a JSON
list; every other DELETE succeeds with a 204 and no body. Adding a
collaborator succeeds with a 201 and the invitation, or a 204 and no
body. Turning on a repository setting or updating a Pages site
succeeds with a 204 and no body, and turning on vulnerability alerts
may succeed with a 202 and no body; every other PUT succeeds with JSON.
Each PATCH operation succeeds with a 200 and JSON, except accepting an
invitation, which succeeds with a 204 or a 304, and setting custom
property values, which succeeds with a 204; neither has a body.

=cut

subtest 'success' => sub {
	my %success = (
		'repos/accept-invitation-for-authenticated-user' => [ 204, 304 ],
		'repos/add-app-access-restrictions'        => [ 200 ],
		'repos/add-collaborator'                   => [ 201, 204 ],
		'repos/add-status-check-contexts'          => [ 200 ],
		'repos/add-team-access-restrictions'       => [ 200 ],
		'repos/add-user-access-restrictions'       => [ 200 ],
		'repos/cancel-pages-deployment'            => [ 204 ],
		'repos/create-attestation'                 => [ 201 ],
		'repos/create-autolink'                    => [ 201 ],
		'repos/create-commit-comment'              => [ 201 ],
		'repos/create-commit-signature-protection' => [ 200 ],
		'repos/create-commit-status'               => [ 201 ],
		'repos/create-deploy-key'                  => [ 201 ],
		'repos/create-deployment'                  => [ 201, 202 ],
		'repos/create-deployment-branch-policy'    => [ 200 ],
		'repos/create-deployment-protection-rule'  => [ 201 ],
		'repos/create-deployment-status'           => [ 201 ],
		'repos/create-dispatch-event'              => [ 204 ],
		'repos/create-fork'                        => [ 202 ],
		'repos/create-org-ruleset'                 => [ 201 ],
		'repos/create-pages-deployment'            => [ 200 ],
		'repos/create-pages-site'                  => [ 201 ],
		'repos/create-release'                     => [ 201 ],
		'repos/create-repo-ruleset'                => [ 201 ],
		'repos/create-using-template'              => [ 201 ],
		'repos/create-webhook'                     => [ 201 ],
		'repos/custom-properties-for-repos-create-or-update-repository-values' => [ 204 ],
		'repos/decline-invitation-for-authenticated-user' => [ 204, 304 ],
		'repos/delete-access-restrictions'         => [ 204 ],
		'repos/delete-admin-branch-protection'     => [ 204 ],
		'repos/delete-autolink'                    => [ 204 ],
		'repos/delete-branch-protection'           => [ 204 ],
		'repos/delete-commit-comment'              => [ 204 ],
		'repos/delete-commit-signature-protection' => [ 204 ],
		'repos/delete-deploy-key'                  => [ 204 ],
		'repos/delete-deployment'                  => [ 204 ],
		'repos/delete-deployment-branch-policy'    => [ 204 ],
		'repos/delete-invitation'                  => [ 204 ],
		'repos/delete-org-ruleset'                 => [ 204 ],
		'repos/delete-pages-site'                  => [ 204 ],
		'repos/delete-pull-request-review-protection' => [ 204 ],
		'repos/delete-release'                     => [ 204 ],
		'repos/delete-release-asset'               => [ 204 ],
		'repos/delete-repo-ruleset'                => [ 204 ],
		'repos/delete-webhook'                     => [ 204 ],
		'repos/disable-automated-security-fixes'   => [ 204 ],
		'repos/disable-deployment-protection-rule' => [ 204 ],
		'repos/disable-immutable-releases'         => [ 204 ],
		'repos/disable-private-vulnerability-reporting' => [ 204 ],
		'repos/disable-vulnerability-alerts'       => [ 204 ],
		'repos/enable-automated-security-fixes'    => [ 204 ],
		'repos/enable-immutable-releases'          => [ 204 ],
		'repos/enable-private-vulnerability-reporting' => [ 204 ],
		'repos/enable-vulnerability-alerts'        => [ 202, 204 ],
		'repos/generate-release-notes'             => [ 200 ],
		'repos/merge'                              => [ 201, 204 ],
		'repos/merge-upstream'                     => [ 200 ],
		'repos/ping-webhook'                       => [ 204 ],
		'repos/redeliver-webhook-delivery'         => [ 202 ],
		'repos/remove-app-access-restrictions'     => [ 200 ],
		'repos/remove-collaborator'                => [ 204 ],
		'repos/remove-status-check-contexts'       => [ 200 ],
		'repos/remove-status-check-protection'     => [ 204 ],
		'repos/remove-team-access-restrictions'    => [ 200 ],
		'repos/remove-user-access-restrictions'    => [ 200 ],
		'repos/rename-branch'                      => [ 201 ],
		'repos/request-pages-build'                => [ 201 ],
		'repos/set-admin-branch-protection'        => [ 200 ],
		'repos/set-app-access-restrictions'        => [ 200 ],
		'repos/set-status-check-contexts'          => [ 200 ],
		'repos/set-team-access-restrictions'       => [ 200 ],
		'repos/set-user-access-restrictions'       => [ 200 ],
		'repos/test-push-webhook'                  => [ 204 ],
		'repos/transfer'                           => [ 202 ],
		'repos/update-branch-protection'           => [ 200 ],
		'repos/update-commit-comment'              => [ 200 ],
		'repos/update-deployment-branch-policy'    => [ 200 ],
		'repos/update-information-about-pages-site' => [ 204 ],
		'repos/update-invitation'                  => [ 200 ],
		'repos/update-org-ruleset'                 => [ 200 ],
		'repos/update-pull-request-review-protection' => [ 200 ],
		'repos/update-release'                     => [ 200 ],
		'repos/update-release-asset'               => [ 200 ],
		'repos/update-repo-ruleset'                => [ 200 ],
		'repos/update-status-check-protection'     => [ 200 ],
		'repos/update-webhook'                     => [ 200 ],
		'repos/update-webhook-config-for-repo'     => [ 200 ],
		'repos/upload-release-asset'               => [ 201 ],
		);

	foreach my $id ( sort keys %success ) {
		is_deeply $class->endpoints->{$id}{success}, $success{$id}, "$id success";
		}

	is_deeply $class->endpoints->{'repos/merge'}{media_types}, { 201 => [ 'application/json' ], 204 => [] }, 'a merge 204 has no body';
	is_deeply $class->endpoints->{'repos/redeliver-webhook-delivery'}{media_types}, { 202 => [ 'application/json' ] }, 'a redelivery answers JSON';

	my %delete_media_types = (
		'repos/decline-invitation-for-authenticated-user' => { 204 => [], 304 => [] },
		'repos/delete-file'                     => { 200 => [ 'application/json' ] },
		'repos/remove-app-access-restrictions'  => { 200 => [ 'application/json' ] },
		'repos/remove-status-check-contexts'    => { 200 => [ 'application/json' ] },
		'repos/remove-team-access-restrictions' => { 200 => [ 'application/json' ] },
		'repos/remove-user-access-restrictions' => { 200 => [ 'application/json' ] },
		);

	foreach my $id ( sort grep { $implemented{$_}[0] =~ m/\ADELETE / } keys %implemented ) {
		is_deeply $class->endpoints->{$id}{media_types}, $delete_media_types{$id} // { 204 => [] }, "$id media types";
		}

	my %put_media_types = (
		'repos/add-collaborator'                        => { 201 => [ 'application/json' ], 204 => [] },
		'repos/create-or-update-file-contents'          => { 200 => [ 'application/json' ], 201 => [ 'application/json' ] },
		'repos/enable-automated-security-fixes'         => { 204 => [] },
		'repos/enable-immutable-releases'               => { 204 => [] },
		'repos/enable-private-vulnerability-reporting'  => { 204 => [] },
		'repos/enable-vulnerability-alerts'             => { 202 => [], 204 => [] },
		'repos/update-information-about-pages-site'     => { 204 => [] },
		);

	foreach my $id ( sort grep { $implemented{$_}[0] =~ m/\APUT / } keys %implemented ) {
		is_deeply $class->endpoints->{$id}{media_types}, $put_media_types{$id} // { 200 => [ 'application/json' ] }, "$id media types";
		}

	my %patch_media_types = (
		'repos/accept-invitation-for-authenticated-user'                       => { 204 => [], 304 => [] },
		'repos/custom-properties-for-repos-create-or-update-repository-values' => { 204 => [] },
		);

	foreach my $id ( sort grep { $implemented{$_}[0] =~ m/\APATCH / } keys %implemented ) {
		is_deeply $class->endpoints->{$id}{media_types}, $patch_media_types{$id} // { 200 => [ 'application/json' ] }, "$id media types";
		}
	};

=item * body parameters

The POST, DELETE, PUT, and PATCH operations that send a body list what
goes in it, in GitHub's order, and mark the values GitHub requires.
Only the DELETE operations that remove apps, teams, users, or status
check contexts from a protected branch send a body. The PUT operations
that turn on a repository setting send none, and neither does
accepting an invitation.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'repos/accept-invitation-for-authenticated-user' => [],
		'repos/add-app-access-restrictions'        => [ qw(apps) ],
		'repos/add-collaborator'                   => [ qw(permission) ],
		'repos/add-status-check-contexts'          => [ qw(contexts) ],
		'repos/add-team-access-restrictions'       => [ qw(teams) ],
		'repos/add-user-access-restrictions'       => [ qw(users) ],
		'repos/cancel-pages-deployment'            => [],
		'repos/create-attestation'                 => [ qw(bundle) ],
		'repos/create-autolink'                    => [ qw(key_prefix url_template is_alphanumeric) ],
		'repos/create-commit-comment'              => [ qw(body path position line) ],
		'repos/create-commit-signature-protection' => [],
		'repos/create-commit-status'               => [ qw(state target_url description context) ],
		'repos/create-deploy-key'                  => [ qw(title key read_only) ],
		'repos/create-deployment'                  => [ qw(ref task auto_merge required_contexts payload environment description transient_environment production_environment) ],
		'repos/create-deployment-branch-policy'    => [ qw(name type) ],
		'repos/create-deployment-protection-rule'  => [ qw(integration_id) ],
		'repos/create-deployment-status'           => [ qw(state target_url log_url description environment environment_url auto_inactive) ],
		'repos/create-dispatch-event'              => [ qw(event_type client_payload) ],
		'repos/create-fork'                        => [ qw(organization name default_branch_only) ],
		'repos/create-org-ruleset'                 => [ qw(name target enforcement bypass_actors conditions rules) ],
		'repos/create-pages-deployment'            => [ qw(artifact_id artifact_url environment pages_build_version oidc_token) ],
		'repos/create-pages-site'                  => [ qw(build_type source) ],
		'repos/create-release'                     => [ qw(tag_name target_commitish name body draft prerelease discussion_category_name generate_release_notes make_latest) ],
		'repos/create-repo-ruleset'                => [ qw(name target enforcement bypass_actors conditions rules) ],
		'repos/create-using-template'              => [ qw(owner name description include_all_branches private custom_properties) ],
		'repos/create-webhook'                     => [ qw(name config events active) ],
		'repos/custom-properties-for-repos-create-or-update-repository-values' => [ qw(properties) ],
		'repos/decline-invitation-for-authenticated-user' => [],
		'repos/delete-access-restrictions'         => [],
		'repos/delete-admin-branch-protection'     => [],
		'repos/delete-autolink'                    => [],
		'repos/delete-branch-protection'           => [],
		'repos/delete-commit-comment'              => [],
		'repos/delete-commit-signature-protection' => [],
		'repos/delete-deploy-key'                  => [],
		'repos/delete-deployment'                  => [],
		'repos/delete-deployment-branch-policy'    => [],
		'repos/delete-invitation'                  => [],
		'repos/delete-org-ruleset'                 => [],
		'repos/delete-pages-site'                  => [],
		'repos/delete-pull-request-review-protection' => [],
		'repos/delete-release'                     => [],
		'repos/delete-release-asset'               => [],
		'repos/delete-repo-ruleset'                => [],
		'repos/delete-webhook'                     => [],
		'repos/disable-automated-security-fixes'   => [],
		'repos/disable-deployment-protection-rule' => [],
		'repos/disable-immutable-releases'         => [],
		'repos/disable-private-vulnerability-reporting' => [],
		'repos/disable-vulnerability-alerts'       => [],
		'repos/enable-automated-security-fixes'    => [],
		'repos/enable-immutable-releases'          => [],
		'repos/enable-private-vulnerability-reporting' => [],
		'repos/enable-vulnerability-alerts'        => [],
		'repos/generate-release-notes'             => [ qw(tag_name target_commitish previous_tag_name configuration_file_path) ],
		'repos/merge'                              => [ qw(base head commit_message) ],
		'repos/merge-upstream'                     => [ qw(branch) ],
		'repos/ping-webhook'                       => [],
		'repos/redeliver-webhook-delivery'         => [],
		'repos/remove-app-access-restrictions'     => [ qw(apps) ],
		'repos/remove-collaborator'                => [],
		'repos/remove-status-check-contexts'       => [ qw(contexts) ],
		'repos/remove-status-check-protection'     => [],
		'repos/remove-team-access-restrictions'    => [ qw(teams) ],
		'repos/remove-user-access-restrictions'    => [ qw(users) ],
		'repos/rename-branch'                      => [ qw(new_name) ],
		'repos/request-pages-build'                => [],
		'repos/set-admin-branch-protection'        => [],
		'repos/set-app-access-restrictions'        => [ qw(apps) ],
		'repos/set-status-check-contexts'          => [ qw(contexts) ],
		'repos/set-team-access-restrictions'       => [ qw(teams) ],
		'repos/set-user-access-restrictions'       => [ qw(users) ],
		'repos/test-push-webhook'                  => [],
		'repos/transfer'                           => [ qw(new_owner new_name team_ids) ],
		'repos/update-branch-protection'           => [ qw(required_status_checks enforce_admins required_pull_request_reviews restrictions required_linear_history allow_force_pushes allow_deletions block_creations required_conversation_resolution lock_branch allow_fork_syncing) ],
		'repos/update-commit-comment'              => [ qw(body) ],
		'repos/update-deployment-branch-policy'    => [ qw(name) ],
		'repos/update-information-about-pages-site' => [ qw(cname https_enforced build_type source) ],
		'repos/update-invitation'                  => [ qw(permissions) ],
		'repos/update-org-ruleset'                 => [ qw(name target enforcement bypass_actors conditions rules) ],
		'repos/update-pull-request-review-protection' => [ qw(dismissal_restrictions dismiss_stale_reviews require_code_owner_reviews required_approving_review_count require_last_push_approval bypass_pull_request_allowances) ],
		'repos/update-release'                     => [ qw(tag_name target_commitish name body draft prerelease make_latest discussion_category_name) ],
		'repos/update-release-asset'               => [ qw(name label state) ],
		'repos/update-repo-ruleset'                => [ qw(name target enforcement bypass_actors conditions rules) ],
		'repos/update-status-check-protection'     => [ qw(strict contexts checks) ],
		'repos/update-webhook'                     => [ qw(config events add_events remove_events active) ],
		'repos/update-webhook-config-for-repo'     => [ qw(url content_type secret insecure_ssl) ],
		'repos/upload-release-asset'               => [],
		);

	my %required = (
		'repos/add-app-access-restrictions'     => [ qw(apps) ],
		'repos/add-status-check-contexts'       => [ qw(contexts) ],
		'repos/add-team-access-restrictions'    => [ qw(teams) ],
		'repos/add-user-access-restrictions'    => [ qw(users) ],
		'repos/create-attestation'              => [ qw(bundle) ],
		'repos/create-autolink'                 => [ qw(key_prefix url_template) ],
		'repos/create-commit-comment'           => [ qw(body) ],
		'repos/create-commit-status'            => [ qw(state) ],
		'repos/create-deploy-key'               => [ qw(key) ],
		'repos/create-deployment'               => [ qw(ref) ],
		'repos/create-deployment-branch-policy' => [ qw(name) ],
		'repos/create-deployment-status'        => [ qw(state) ],
		'repos/create-dispatch-event'           => [ qw(event_type) ],
		'repos/create-org-ruleset'              => [ qw(name enforcement) ],
		'repos/create-pages-deployment'         => [ qw(pages_build_version oidc_token) ],
		'repos/create-release'                  => [ qw(tag_name) ],
		'repos/create-repo-ruleset'             => [ qw(name enforcement) ],
		'repos/create-using-template'           => [ qw(name) ],
		'repos/custom-properties-for-repos-create-or-update-repository-values' => [ qw(properties) ],
		'repos/generate-release-notes'          => [ qw(tag_name) ],
		'repos/merge'                           => [ qw(base head) ],
		'repos/merge-upstream'                  => [ qw(branch) ],
		'repos/remove-app-access-restrictions'  => [ qw(apps) ],
		'repos/remove-status-check-contexts'    => [ qw(contexts) ],
		'repos/remove-team-access-restrictions' => [ qw(teams) ],
		'repos/remove-user-access-restrictions' => [ qw(users) ],
		'repos/rename-branch'                   => [ qw(new_name) ],
		'repos/set-app-access-restrictions'     => [ qw(apps) ],
		'repos/set-status-check-contexts'       => [ qw(contexts) ],
		'repos/set-team-access-restrictions'    => [ qw(teams) ],
		'repos/set-user-access-restrictions'    => [ qw(users) ],
		'repos/transfer'                        => [ qw(new_owner) ],
		'repos/update-branch-protection'        => [ qw(required_status_checks enforce_admins required_pull_request_reviews restrictions) ],
		'repos/update-commit-comment'           => [ qw(body) ],
		'repos/update-deployment-branch-policy' => [ qw(name) ],
		);

	foreach my $id ( sort keys %body ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id}, "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $required{$id} // [], "$id required body parameters";
		}
	};

=item * scopes

The POST, DELETE, PUT, and PATCH operations whose GitHub docs name a
classic token scope list it. Creating or deleting a deployment needs
C<repo_deployment>, which C<repo> includes, creating a repository from
a template needs C<public_repo>, or C<repo> for a private one,
deleting a repository needs C<delete_repo>, and updating a webhook's
configuration needs C<repo> and C<write:repo_hook>.

=cut

subtest 'scopes' => sub {
	my %scopes = (
		'repos/create-deployment'                 => [ 'repo_deployment' ],
		'repos/create-deployment-branch-policy'   => [ 'repo' ],
		'repos/create-deployment-protection-rule' => [ 'repo' ],
		'repos/create-deployment-status'          => [ 'repo_deployment' ],
		'repos/create-dispatch-event'             => [ 'repo' ],
		'repos/create-for-authenticated-user'     => [ 'public_repo' ],
		'repos/create-in-org'                     => [ 'public_repo' ],
		'repos/create-or-update-environment'      => [ 'repo' ],
		'repos/create-or-update-file-contents'    => [ 'repo' ],
		'repos/create-pages-site'                 => [ 'repo' ],
		'repos/create-using-template'             => [ 'public_repo' ],
		'repos/delete'                            => [ 'delete_repo' ],
		'repos/delete-an-environment'             => [ 'repo' ],
		'repos/delete-deployment'                 => [ 'repo_deployment' ],
		'repos/delete-deployment-branch-policy'   => [ 'repo' ],
		'repos/delete-pages-site'                 => [ 'repo' ],
		'repos/disable-deployment-protection-rule' => [ 'repo' ],
		'repos/update-deployment-branch-policy'   => [ 'repo' ],
		'repos/update-information-about-pages-site' => [ 'repo' ],
		'repos/update-webhook-config-for-repo'    => [ 'repo', 'write:repo_hook' ],
		);

	foreach my $id ( sort grep { $implemented{$_}[0] =~ m/\A(?:POST|DELETE|PUT|PATCH) / } keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, $scopes{$id} // [], "$id scopes";
		}
	};

=item * base_url

Uploading a release asset goes to C<https://uploads.github.com>, and no
other operation has a C<base_url> of its own. Its body is the asset's
C<content>, sent byte for byte as C<application/octet-stream> unless
C<content_type> names another media type, and no other operation has a
C<content_type>.

=cut

subtest 'base_url' => sub {
	my $endpoints = $class->endpoints;
	my $upload    = $endpoints->{'repos/upload-release-asset'};
	is $upload->{base_url}, 'https://uploads.github.com', 'upload-release-asset base_url';
	is $upload->{content_type}, 'application/octet-stream', 'upload-release-asset content_type';
	is_deeply
		[ grep { $_->{in} eq 'raw' or $_->{in} eq 'header' } $upload->{parameters}->@* ],
		[
			{ name => 'content',      in => 'raw',    type => 'binary', required => false },
			{ name => 'content_type', in => 'header', type => 'string', required => false, field => 'Content-Type' },
		],
		'upload-release-asset raw body and header';
	is_deeply
		[ map { $_->{name} } grep { $_->{in} eq 'query' } $upload->{parameters}->@* ],
		[ qw(name label) ],
		'upload-release-asset query parameters';

	my @others = grep { $_ ne 'repos/upload-release-asset' and exists $endpoints->{$_}{base_url} } sort keys $endpoints->%*;
	is_deeply \@others, [], 'no other entry has a base_url';

	my @typed = grep { $_ ne 'repos/upload-release-asset' and exists $endpoints->{$_}{content_type} } sort keys $endpoints->%*;
	is_deeply \@typed, [], 'no other entry has a content_type';
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry
and C<stub>, and it lists each placeholder in its path as a required
path parameter. Only getting all status check contexts is a C<list>,
which adds that key to the entry, and no stub has C<any_of>. The
operations that need more scopes for a private repository have
C<private_scopes>.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 92, 'has 92 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub', ( $listed{$id} ? 'list' : () ), ( $any_of{$id} ? 'any_of' : () ), ( $private_scopes{$id} ? 'private_scopes' : () ), ( defined $endpoint->{base_url} ? 'base_url' : () ) ], "$id has every key and stub";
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

=item * Ghojo methods

Once L<Ghojo::Porcelain::Repos> loads, L<Ghojo> has a method and a
C<_p> twin for every operation, and a stub method returns a failure with
L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Repos';
	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( repos_list_branches => owner => 'octocat', repo => 'Hello-World' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * required values

Without a required body value, or without one of the C<any_of> sets,
each POST, DELETE, PUT, or PATCH operation returns a
L<Ghojo::Error::Validation> and sends nothing, and so does uploading a
release asset without its C<name>. The operations with no required
body or query value aren't here.

=cut

subtest 'required values' => sub {
	my %missing = (
		'repos/add-app-access-restrictions'     => [ @no_repo, branch => 'main' ],
		'repos/add-status-check-contexts'       => [ @no_repo, branch => 'main' ],
		'repos/add-team-access-restrictions'    => [ @no_repo, branch => 'main' ],
		'repos/add-user-access-restrictions'    => [ @no_repo, branch => 'main' ],
		'repos/create-attestation'              => [ @no_repo ],
		'repos/create-autolink'                 => [ @no_repo, key_prefix => 'TICKET-' ],
		'repos/create-commit-comment'           => [ @no_repo, commit_sha => 'abc123' ],
		'repos/create-commit-status'            => [ @no_repo, sha => 'abc123' ],
		'repos/create-deploy-key'               => [ @no_repo, title => 'ghojo' ],
		'repos/create-deployment'               => [ @no_repo, task => 'deploy' ],
		'repos/create-deployment-branch-policy' => [ @no_repo, environment_name => 'production' ],
		'repos/create-deployment-status'        => [ @no_repo, deployment_id => 1 ],
		'repos/create-dispatch-event'           => [ @no_repo ],
		'repos/create-org-ruleset'              => [ org => $no_org, name => 'ghojo' ],
		'repos/create-pages-deployment'         => [ @no_repo, pages_build_version => 'abc123', oidc_token => 'not-a-token' ],
		'repos/create-pages-site'               => [ @no_repo ],
		'repos/create-release'                  => [ @no_repo, name => 'ghojo' ],
		'repos/create-repo-ruleset'             => [ @no_repo, enforcement => 'disabled' ],
		'repos/create-using-template'           => [ template_owner => 'briandfoy', template_repo => 'ghojo-no-such-repo' ],
		'repos/custom-properties-for-repos-create-or-update-repository-values' => [ @no_repo ],
		'repos/generate-release-notes'          => [ @no_repo ],
		'repos/merge'                           => [ @no_repo, base => 'main' ],
		'repos/merge-upstream'                  => [ @no_repo ],
		'repos/remove-app-access-restrictions'  => [ @no_repo, branch => 'main' ],
		'repos/remove-status-check-contexts'    => [ @no_repo, branch => 'main' ],
		'repos/remove-team-access-restrictions' => [ @no_repo, branch => 'main' ],
		'repos/remove-user-access-restrictions' => [ @no_repo, branch => 'main' ],
		'repos/rename-branch'                   => [ @no_repo, branch => 'main' ],
		'repos/set-app-access-restrictions'     => [ @no_repo, branch => 'main' ],
		'repos/set-status-check-contexts'       => [ @no_repo, branch => 'main' ],
		'repos/set-team-access-restrictions'    => [ @no_repo, branch => 'main' ],
		'repos/set-user-access-restrictions'    => [ @no_repo, branch => 'main' ],
		'repos/transfer'                        => [ @no_repo, new_name => 'ghojo' ],
		'repos/update-branch-protection'        => [ @no_repo, branch => 'main', required_status_checks => undef, enforce_admins => undef, required_pull_request_reviews => undef ],
		'repos/update-commit-comment'           => [ @no_repo, comment_id => 1 ],
		'repos/update-deployment-branch-policy' => [ @no_repo, environment_name => 'production', branch_policy_id => 1 ],
		'repos/update-information-about-pages-site' => [ @no_repo ],
		'repos/upload-release-asset'            => [ @no_repo, release_id => 1, content => 'ghojo' ],
		);

	my $test = Local::Test::Ghojo->new->ghojo_ok;
	foreach my $id ( sort keys %missing ) {
		my $name = $id =~ tr{/-}{__}r;
		$test->call_ok( $name => $missing{$id}->@* )
			->error_isa_ok( 'Ghojo::Error::Validation', "$id without a required value" );
		}
	};

=item * unauthenticated

Without a token, Ghojo gets the test repository, its commit at the
default branch, and its topics; the languages of
C<octocat/Spoon-Knife>, each with a name and a byte count; and can't
find a repository that doesn't exist.

=cut

subtest 'unauthenticated' => sub {
	my $branch;
	Local::Test::Ghojo->new
		->ghojo_ok

		->can_call_ok( 'repos_get' )
		->call_ok( repos_get => owner => $owner, repo => $repo )
		->success_isa_ok( 'Ghojo::Type::Repository' )
		->interstitial( sub ( $ghojo, $result ) {
			my $repository = $result->objects->first;
			$branch = $repository->default_branch;
			$repository->name eq $repo and lc $repository->owner->login eq lc $owner;
			}, 'got the test repository' )

		->can_call_ok( 'repos_get_commit' )
		->call_ok( repos_get_commit => owner => $owner, repo => $repo, ref => $branch )
		->success_isa_ok( 'Ghojo::Type::Repository::Commit' )

		->can_call_ok( 'repos_list_languages' )
		->call_ok( repos_list_languages => owner => 'octocat', repo => 'Spoon-Knife' )
		->success_isa_ok( 'Ghojo::Type::Repository::Language' )
		->interstitial( sub ( $ghojo, $result ) {
			my $language = $result->objects->first;
			length $language->name and $language->bytes =~ m/\A[0-9]+\z/;
			}, 'got a language and its byte count' )

		->can_call_ok( 'repos_get_all_topics' )
		->call_ok( repos_get_all_topics => owner => $owner, repo => $repo )
		->success_isa_ok( 'Ghojo::Type::Repository::Topic' )

		->call_ok( repos_get => owner => $owner, repo => 'ghojo-no-such-repo-' . time )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

=item * authenticated

With the token, Ghojo gets the test repository. Each POST operation,
and each DELETE, PUT, and PATCH operation implemented with them, sent
to a repository or organization that doesn't exist, gets a
L<Ghojo::Error::NotFound>, so it reaches GitHub without changing
anything. Declining or accepting an invitation has no repository in
its path, so each names invitation 0, which can't exist. Uploading a release asset sends
its bytes to C<uploads.github.com>.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	my $test = Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'repos_get' )
		->call_ok( repos_get => owner => $owner, repo => $repo )
		->success_isa_ok( 'Ghojo::Type::Repository' )
		->interstitial( sub ( $ghojo, $result ) {
			$result->objects->first->name eq $repo;
			}, 'got the test repository' );

	my %calls = (
		'repos/accept-invitation-for-authenticated-user' => [ invitation_id => 0 ],
		'repos/add-app-access-restrictions'        => [ @no_repo, branch => 'main', apps => [ 'ghojo' ] ],
		'repos/add-collaborator'                   => [ @no_repo, username => 'ghojo-no-such-user' ],
		'repos/add-status-check-contexts'          => [ @no_repo, branch => 'main', contexts => [ 'ghojo' ] ],
		'repos/add-team-access-restrictions'       => [ @no_repo, branch => 'main', teams => [ 'ghojo' ] ],
		'repos/add-user-access-restrictions'       => [ @no_repo, branch => 'main', users => [ 'ghojo' ] ],
		'repos/cancel-pages-deployment'            => [ @no_repo, pages_deployment_id => 1 ],
		'repos/create-attestation'                 => [ @no_repo, bundle => {} ],
		'repos/create-autolink'                    => [ @no_repo, key_prefix => 'TICKET-', url_template => 'https://example.com/TICKET?query=<num>' ],
		'repos/create-commit-comment'              => [ @no_repo, commit_sha => 'abc123', body => 'ghojo' ],
		'repos/create-commit-signature-protection' => [ @no_repo, branch => 'main' ],
		'repos/create-commit-status'               => [ @no_repo, sha => 'abc123', state => 'success' ],
		'repos/create-deploy-key'                  => [ @no_repo, key => 'ssh-ed25519 AAAA' ],
		'repos/create-deployment'                  => [ @no_repo, ref => 'main' ],
		'repos/create-deployment-branch-policy'    => [ @no_repo, environment_name => 'production', name => 'main' ],
		'repos/create-deployment-protection-rule'  => [ @no_repo, environment_name => 'production', integration_id => 1 ],
		'repos/create-deployment-status'           => [ @no_repo, deployment_id => 1, state => 'success' ],
		'repos/create-dispatch-event'              => [ @no_repo, event_type => 'ghojo' ],
		'repos/create-fork'                        => [ @no_repo ],
		'repos/create-org-ruleset'                 => [ org => $no_org, name => 'ghojo', enforcement => 'disabled' ],
		'repos/create-pages-deployment'            => [ @no_repo, artifact_id => 1, pages_build_version => 'abc123', oidc_token => 'not-a-token' ],
		'repos/create-pages-site'                  => [ @no_repo, build_type => 'workflow' ],
		'repos/create-release'                     => [ @no_repo, tag_name => 'v0.0.0' ],
		'repos/create-repo-ruleset'                => [ @no_repo, name => 'ghojo', enforcement => 'disabled' ],
		'repos/create-using-template'              => [ template_owner => 'briandfoy', template_repo => 'ghojo-no-such-repo', name => 'ghojo-no-such-repo-copy' ],
		'repos/create-webhook'                     => [ @no_repo, config => { url => 'https://example.com/hook' } ],
		'repos/custom-properties-for-repos-create-or-update-repository-values' => [ @no_repo, properties => [ { property_name => 'ghojo', value => 'ghojo' } ] ],
		'repos/decline-invitation-for-authenticated-user' => [ invitation_id => 0 ],
		'repos/delete-access-restrictions'         => [ @no_repo, branch => 'main' ],
		'repos/delete-admin-branch-protection'     => [ @no_repo, branch => 'main' ],
		'repos/delete-autolink'                    => [ @no_repo, autolink_id => 1 ],
		'repos/delete-branch-protection'           => [ @no_repo, branch => 'main' ],
		'repos/delete-commit-comment'              => [ @no_repo, comment_id => 1 ],
		'repos/delete-commit-signature-protection' => [ @no_repo, branch => 'main' ],
		'repos/delete-deploy-key'                  => [ @no_repo, key_id => 1 ],
		'repos/delete-deployment'                  => [ @no_repo, deployment_id => 1 ],
		'repos/delete-deployment-branch-policy'    => [ @no_repo, environment_name => 'production', branch_policy_id => 1 ],
		'repos/delete-invitation'                  => [ @no_repo, invitation_id => 1 ],
		'repos/delete-org-ruleset'                 => [ org => $no_org, ruleset_id => 1 ],
		'repos/delete-pages-site'                  => [ @no_repo ],
		'repos/delete-pull-request-review-protection' => [ @no_repo, branch => 'main' ],
		'repos/delete-release'                     => [ @no_repo, release_id => 1 ],
		'repos/delete-release-asset'               => [ @no_repo, asset_id => 1 ],
		'repos/delete-repo-ruleset'                => [ @no_repo, ruleset_id => 1 ],
		'repos/delete-webhook'                     => [ @no_repo, hook_id => 1 ],
		'repos/disable-automated-security-fixes'   => [ @no_repo ],
		'repos/disable-deployment-protection-rule' => [ @no_repo, environment_name => 'production', protection_rule_id => 1 ],
		'repos/disable-immutable-releases'         => [ @no_repo ],
		'repos/disable-private-vulnerability-reporting' => [ @no_repo ],
		'repos/disable-vulnerability-alerts'       => [ @no_repo ],
		'repos/enable-automated-security-fixes'    => [ @no_repo ],
		'repos/enable-immutable-releases'          => [ @no_repo ],
		'repos/enable-private-vulnerability-reporting' => [ @no_repo ],
		'repos/enable-vulnerability-alerts'        => [ @no_repo ],
		'repos/generate-release-notes'             => [ @no_repo, tag_name => 'v0.0.0' ],
		'repos/merge'                              => [ @no_repo, base => 'main', head => 'ghojo' ],
		'repos/merge-upstream'                     => [ @no_repo, branch => 'main' ],
		'repos/ping-webhook'                       => [ @no_repo, hook_id => 1 ],
		'repos/redeliver-webhook-delivery'         => [ @no_repo, hook_id => 1, delivery_id => 1 ],
		'repos/remove-app-access-restrictions'     => [ @no_repo, branch => 'main', apps => [ 'ghojo' ] ],
		'repos/remove-collaborator'                => [ @no_repo, username => 'ghojo-no-such-user' ],
		'repos/remove-status-check-contexts'       => [ @no_repo, branch => 'main', contexts => [ 'ghojo' ] ],
		'repos/remove-status-check-protection'     => [ @no_repo, branch => 'main' ],
		'repos/remove-team-access-restrictions'    => [ @no_repo, branch => 'main', teams => [ 'ghojo' ] ],
		'repos/remove-user-access-restrictions'    => [ @no_repo, branch => 'main', users => [ 'ghojo' ] ],
		'repos/rename-branch'                      => [ @no_repo, branch => 'main', new_name => 'ghojo' ],
		'repos/request-pages-build'                => [ @no_repo ],
		'repos/set-admin-branch-protection'        => [ @no_repo, branch => 'main' ],
		'repos/set-app-access-restrictions'        => [ @no_repo, branch => 'main', apps => [ 'ghojo' ] ],
		'repos/set-status-check-contexts'          => [ @no_repo, branch => 'main', contexts => [ 'ghojo' ] ],
		'repos/set-team-access-restrictions'       => [ @no_repo, branch => 'main', teams => [ 'ghojo' ] ],
		'repos/set-user-access-restrictions'       => [ @no_repo, branch => 'main', users => [ 'ghojo' ] ],
		'repos/test-push-webhook'                  => [ @no_repo, hook_id => 1 ],
		'repos/transfer'                           => [ @no_repo, new_owner => 'octocat' ],
		'repos/update-branch-protection'           => [ @no_repo, branch => 'main', required_status_checks => undef, enforce_admins => undef, required_pull_request_reviews => undef, restrictions => undef ],
		'repos/update-commit-comment'              => [ @no_repo, comment_id => 1, body => 'ghojo' ],
		'repos/update-deployment-branch-policy'    => [ @no_repo, environment_name => 'production', branch_policy_id => 1, name => 'main' ],
		'repos/update-information-about-pages-site' => [ @no_repo, build_type => 'workflow' ],
		'repos/update-invitation'                  => [ @no_repo, invitation_id => 1, permissions => 'read' ],
		'repos/update-org-ruleset'                 => [ org => $no_org, ruleset_id => 1 ],
		'repos/update-pull-request-review-protection' => [ @no_repo, branch => 'main', dismiss_stale_reviews => true ],
		'repos/update-release'                     => [ @no_repo, release_id => 1, name => 'ghojo' ],
		'repos/update-release-asset'               => [ @no_repo, asset_id => 1, label => 'ghojo' ],
		'repos/update-repo-ruleset'                => [ @no_repo, ruleset_id => 1 ],
		'repos/update-status-check-protection'     => [ @no_repo, branch => 'main', strict => true ],
		'repos/update-webhook'                     => [ @no_repo, hook_id => 1, active => false ],
		'repos/update-webhook-config-for-repo'     => [ @no_repo, hook_id => 1, content_type => 'json' ],
		'repos/upload-release-asset'               => [ @no_repo, release_id => 1, name => 'ghojo.txt', content => 'ghojo', content_type => 'text/plain' ],
		);

	foreach my $id ( sort keys %calls ) {
		my $name = $id =~ tr{/-}{__}r;
		$test->call_ok( $name => $calls{$id}->@* )
			->error_isa_ok( 'Ghojo::Error::NotFound', "$id finds nothing to change" )
			->http_status_is( 404, "$id gets a 404" );
		}
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Repos>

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
