#!perl

=encoding utf8

=head1 NAME

orgs.t - test Ghojo::Plumbing::Orgs

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Orgs>, then
fetch an organization from GitHub, and send requests that change things
to an organization that doesn't exist.

The tests that contact GitHub change nothing. They look up the public
C<github> organization, and send each request that changes something to
the organization C<ghojo-no-such-org>, which doesn't exist. The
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

my $class       = 'Ghojo::Plumbing::Orgs';
my $org         = 'github';
my $missing_org = 'ghojo-no-such-org';
my $digest      = 'sha256:' . ( '0' x 64 );

my %implemented = (
	'orgs/add-security-manager-team'                                                       => 'PUT /orgs/{org}/security-managers/teams/{team_slug}',
	'orgs/assign-team-to-org-role'                                                         => 'PUT /orgs/{org}/organization-roles/teams/{team_slug}/{role_id}',
	'orgs/assign-user-to-org-role'                                                         => 'PUT /orgs/{org}/organization-roles/users/{username}/{role_id}',
	'orgs/block-user'                                                                      => 'PUT /orgs/{org}/blocks/{username}',
	'orgs/cancel-invitation'                                                               => 'DELETE /orgs/{org}/invitations/{invitation_id}',
	'orgs/check-blocked-user'                                                              => 'GET /orgs/{org}/blocks/{username}',
	'orgs/check-membership-for-user'                                                       => 'GET /orgs/{org}/members/{username}',
	'orgs/check-public-membership-for-user'                                                => 'GET /orgs/{org}/public_members/{username}',
	'orgs/convert-member-to-outside-collaborator'                                          => 'PUT /orgs/{org}/outside_collaborators/{username}',
	'orgs/create-artifact-deployment-record'                                               => 'POST /orgs/{org}/artifacts/metadata/deployment-record',
	'orgs/create-artifact-storage-record'                                                  => 'POST /orgs/{org}/artifacts/metadata/storage-record',
	'orgs/create-cluster-deployment-records-job'                                           => 'POST /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs',
	'orgs/create-invitation'                                                               => 'POST /orgs/{org}/invitations',
	'orgs/create-issue-field'                                                              => 'POST /orgs/{org}/issue-fields',
	'orgs/create-issue-type'                                                               => 'POST /orgs/{org}/issue-types',
	'orgs/create-webhook'                                                                  => 'POST /orgs/{org}/hooks',
	'orgs/custom-properties-for-repos-create-or-update-organization-definition'            => 'PUT /orgs/{org}/properties/schema/{custom_property_name}',
	'orgs/custom-properties-for-repos-create-or-update-organization-definitions'           => 'PATCH /orgs/{org}/properties/schema',
	'orgs/custom-properties-for-repos-create-or-update-organization-values'                => 'PATCH /orgs/{org}/properties/values',
	'orgs/custom-properties-for-repos-delete-organization-definition'                      => 'DELETE /orgs/{org}/properties/schema/{custom_property_name}',
	'orgs/custom-properties-for-repos-get-organization-definition'                         => 'GET /orgs/{org}/properties/schema/{custom_property_name}',
	'orgs/custom-properties-for-repos-get-organization-definitions'                        => 'GET /orgs/{org}/properties/schema',
	'orgs/delete'                                                                          => 'DELETE /orgs/{org}',
	'orgs/delete-attestations-bulk'                                                        => 'POST /orgs/{org}/attestations/delete-request',
	'orgs/delete-attestations-by-id'                                                       => 'DELETE /orgs/{org}/attestations/{attestation_id}',
	'orgs/delete-attestations-by-subject-digest'                                           => 'DELETE /orgs/{org}/attestations/digest/{subject_digest}',
	'orgs/delete-issue-field'                                                              => 'DELETE /orgs/{org}/issue-fields/{issue_field_id}',
	'orgs/delete-issue-type'                                                               => 'DELETE /orgs/{org}/issue-types/{issue_type_id}',
	'orgs/delete-webhook'                                                                  => 'DELETE /orgs/{org}/hooks/{hook_id}',
	'orgs/disable-selected-repository-immutable-releases-organization'                     => 'DELETE /orgs/{org}/settings/immutable-releases/repositories/{repository_id}',
	'orgs/enable-or-disable-security-product-on-all-org-repos'                             => 'POST /orgs/{org}/{security_product}/{enablement}',
	'orgs/enable-selected-repository-immutable-releases-organization'                      => 'PUT /orgs/{org}/settings/immutable-releases/repositories/{repository_id}',
	'orgs/external-properties-for-repos-create-or-update-organization-values'              => 'PATCH /orgs/{org}/properties/installations/values',
	'orgs/external-properties-for-repos-create-or-update-values-for-organization-property' => 'PATCH /orgs/{org}/properties/installations/values/{property_name}',
	'orgs/external-properties-for-repos-delete-organization-values'                        => 'DELETE /orgs/{org}/properties/installations/values/{property_name}',
	'orgs/external-properties-for-repos-register-organization-app-installation'            => 'POST /orgs/{org}/properties/installations',
	'orgs/get'                                                                             => 'GET /orgs/{org}',
	'orgs/get-membership-for-authenticated-user'                                           => 'GET /user/memberships/orgs/{org}',
	'orgs/get-membership-for-user'                                                         => 'GET /orgs/{org}/memberships/{username}',
	'orgs/get-org-role'                                                                    => 'GET /orgs/{org}/organization-roles/{role_id}',
	'orgs/list'                                                                            => 'GET /organizations',
	'orgs/list-attestations-bulk'                                                          => 'POST /orgs/{org}/attestations/bulk-list',
	'orgs/list-blocked-users'                                                              => 'GET /orgs/{org}/blocks',
	'orgs/list-failed-invitations'                                                         => 'GET /orgs/{org}/failed_invitations',
	'orgs/list-for-authenticated-user'                                                     => 'GET /user/orgs',
	'orgs/list-for-user'                                                                   => 'GET /users/{username}/orgs',
	'orgs/list-invitation-teams'                                                           => 'GET /orgs/{org}/invitations/{invitation_id}/teams',
	'orgs/list-issue-types'                                                                => 'GET /orgs/{org}/issue-types',
	'orgs/list-members'                                                                    => 'GET /orgs/{org}/members',
	'orgs/list-memberships-for-authenticated-user'                                         => 'GET /user/memberships/orgs',
	'orgs/list-org-roles'                                                                  => 'GET /orgs/{org}/organization-roles',
	'orgs/list-outside-collaborators'                                                      => 'GET /orgs/{org}/outside_collaborators',
	'orgs/list-pending-invitations'                                                        => 'GET /orgs/{org}/invitations',
	'orgs/list-public-members'                                                             => 'GET /orgs/{org}/public_members',
	'orgs/list-security-manager-teams'                                                     => 'GET /orgs/{org}/security-managers',
	'orgs/ping-webhook'                                                                    => 'POST /orgs/{org}/hooks/{hook_id}/pings',
	'orgs/redeliver-webhook-delivery'                                                      => 'POST /orgs/{org}/hooks/{hook_id}/deliveries/{delivery_id}/attempts',
	'orgs/remove-member'                                                                   => 'DELETE /orgs/{org}/members/{username}',
	'orgs/remove-membership-for-user'                                                      => 'DELETE /orgs/{org}/memberships/{username}',
	'orgs/remove-outside-collaborator'                                                     => 'DELETE /orgs/{org}/outside_collaborators/{username}',
	'orgs/remove-public-membership-for-authenticated-user'                                 => 'DELETE /orgs/{org}/public_members/{username}',
	'orgs/remove-security-manager-team'                                                    => 'DELETE /orgs/{org}/security-managers/teams/{team_slug}',
	'orgs/review-pat-grant-request'                                                        => 'POST /orgs/{org}/personal-access-token-requests/{pat_request_id}',
	'orgs/review-pat-grant-requests-in-bulk'                                               => 'POST /orgs/{org}/personal-access-token-requests',
	'orgs/revoke-all-org-roles-team'                                                       => 'DELETE /orgs/{org}/organization-roles/teams/{team_slug}',
	'orgs/revoke-all-org-roles-user'                                                       => 'DELETE /orgs/{org}/organization-roles/users/{username}',
	'orgs/revoke-org-role-team'                                                            => 'DELETE /orgs/{org}/organization-roles/teams/{team_slug}/{role_id}',
	'orgs/revoke-org-role-user'                                                            => 'DELETE /orgs/{org}/organization-roles/users/{username}/{role_id}',
	'orgs/set-cluster-deployment-records'                                                  => 'POST /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}',
	'orgs/set-immutable-releases-settings'                                                 => 'PUT /orgs/{org}/settings/immutable-releases',
	'orgs/set-immutable-releases-settings-repositories'                                    => 'PUT /orgs/{org}/settings/immutable-releases/repositories',
	'orgs/set-membership-for-user'                                                         => 'PUT /orgs/{org}/memberships/{username}',
	'orgs/set-public-membership-for-authenticated-user'                                    => 'PUT /orgs/{org}/public_members/{username}',
	'orgs/unblock-user'                                                                    => 'DELETE /orgs/{org}/blocks/{username}',
	'orgs/update'                                                                          => 'PATCH /orgs/{org}',
	'orgs/update-issue-field'                                                              => 'PATCH /orgs/{org}/issue-fields/{issue_field_id}',
	'orgs/update-issue-type'                                                               => 'PUT /orgs/{org}/issue-types/{issue_type_id}',
	'orgs/update-membership-for-authenticated-user'                                        => 'PATCH /user/memberships/orgs/{org}',
	'orgs/update-pat-access'                                                               => 'POST /orgs/{org}/personal-access-tokens/{pat_id}',
	'orgs/update-pat-accesses'                                                             => 'POST /orgs/{org}/personal-access-tokens',
	'orgs/update-webhook'                                                                  => 'PATCH /orgs/{org}/hooks/{hook_id}',
	'orgs/update-webhook-config-for-org'                                                   => 'PATCH /orgs/{org}/hooks/{hook_id}/config',
	);

my %returns = (
	'orgs/get'                                                                   => 'Ghojo::Type::Organization',
	'orgs/list-for-user'                                                         => 'Ghojo::Type::Organization',
	'orgs/list-members'                                                          => 'Ghojo::Type::User',
	'orgs/get-membership-for-user'                                               => 'Ghojo::Type::Organization::Membership',
	'orgs/create-invitation'                                                     => 'Ghojo::Type::Organization::Invitation',
	'orgs/list-invitation-teams'                                                 => 'Ghojo::Type::Organization::Team',
	'orgs/get-org-role'                                                          => 'Ghojo::Type::Organization::Role',
	'orgs/list-issue-types'                                                      => 'Ghojo::Type::Organization::IssueType',
	'orgs/check-membership-for-user'                                             => 'boolean',
	'orgs/remove-member'                                                         => undef,
	'orgs/create-artifact-deployment-record'                                     => 'Ghojo::Type::Organization::ArtifactDeploymentRecord',
	'orgs/create-artifact-storage-record'                                        => 'Ghojo::Type::Organization::ArtifactStorageRecord',
	'orgs/create-cluster-deployment-records-job'                                 => 'Ghojo::Type::Organization::ClusterDeploymentRecordsJob',
	'orgs/create-issue-field'                                                    => 'Ghojo::Type::Organization::IssueField',
	'orgs/create-webhook'                                                        => 'Ghojo::Type::Hook',
	'orgs/delete-attestations-bulk'                                              => undef,
	'orgs/delete-attestations-by-id'                                             => undef,
	'orgs/delete-attestations-by-subject-digest'                                 => undef,
	'orgs/enable-or-disable-security-product-on-all-org-repos'                   => undef,
	'orgs/external-properties-for-repos-register-organization-app-installation'  => 'Ghojo::Type::Organization::ExternalPropertyInstallation',
	'orgs/list-attestations-bulk'                                                => 'Ghojo::Type::Attestation::BulkList',
	'orgs/ping-webhook'                                                          => undef,
	'orgs/redeliver-webhook-delivery'                                            => 'empty_object',
	'orgs/review-pat-grant-request'                                              => undef,
	'orgs/review-pat-grant-requests-in-bulk'                                     => 'empty_object',
	'orgs/set-cluster-deployment-records'                                        => 'Ghojo::Type::Organization::ArtifactDeploymentRecord',
	'orgs/update-pat-access'                                                     => undef,
	'orgs/update-pat-accesses'                                                   => 'empty_object',
	'orgs/convert-member-to-outside-collaborator'                                => 'empty_object',
	'orgs/external-properties-for-repos-create-or-update-organization-values'    => undef,
	'orgs/external-properties-for-repos-create-or-update-values-for-organization-property' => undef,
	'orgs/update'                                                                => 'Ghojo::Type::Organization',
	'orgs/update-issue-field'                                                    => 'Ghojo::Type::Organization::IssueField',
	'orgs/update-webhook'                                                        => 'Ghojo::Type::Hook',
	'orgs/update-webhook-config-for-org'                                         => 'Ghojo::Type::Hook::Config',
	);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

my %one_of = (
	'orgs/delete-attestations-bulk' => [ [ 'subject_digests' ], [ 'attestation_ids' ] ],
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

The table has all 107 operations whose C<operationId> starts with
C<orgs/>. The rest of GitHub's C<orgs> category is in
L<Ghojo::Plumbing::ApiInsights>, L<Ghojo::Plumbing::HostedCompute>,
and L<Ghojo::Plumbing::Repos>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 107, 'has 107 operations';
	is scalar( grep { ! m{\Aorgs/} } @operations ), 0, 'every one is an orgs operation';
	};

=item * implemented

Each of the implemented operations has its method and path, every key
of a full entry, and an C<orgs> doc link pinned to the API version. It
lists each placeholder in its path as a required path parameter, and
says which HTTP statuses mean it worked. Only deleting attestations in
bulk has C<one_of>, which adds that key to the entry.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $implemented{$id}, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, ( $one_of{$id} ? 'one_of' : () ) ], "$id has every key";
		is_deeply $endpoint->{one_of}, $one_of{$id}, "$id one_of";
		ok scalar $endpoint->{success}->@*, "$id has success statuses";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/orgs/\S+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * returns

A sample of the implemented operations return what GitHub sends: a
type, C<boolean> for a check, C<empty_object> for an empty JSON
object, or nothing.

=cut

subtest 'returns' => sub {
	foreach my $id ( sort keys %returns ) {
		is $class->endpoints->{$id}{returns}, $returns{$id}, "$id returns";
		}
	};

=item * lists

The paged lists say so, and the organization roles come in the
C<roles> key. The artifact records that a POST creates come in an
object too, under C<deployment_records> or C<storage_records>, and
don't page. Listing attestations in bulk pages with the C<per_page>,
C<before> and C<after> query values, and its one object per page has
no C<list_key>.

=cut

subtest 'lists' => sub {
	foreach my $id ( qw(orgs/list orgs/list-for-user orgs/list-members orgs/list-public-members) ) {
		ok $class->endpoints->{$id}{pages}, "$id pages";
		}
	ok ! $class->endpoints->{'orgs/get'}{pages}, 'orgs/get does not page';
	is $class->endpoints->{'orgs/list-org-roles'}{list_key}, 'roles', 'orgs/list-org-roles list_key';

	my %list_keys = (
		'orgs/create-artifact-deployment-record' => 'deployment_records',
		'orgs/create-artifact-storage-record'    => 'storage_records',
		'orgs/set-cluster-deployment-records'    => 'deployment_records',
		);

	foreach my $id ( sort keys %list_keys ) {
		is $class->endpoints->{$id}{list_key}, $list_keys{$id}, "$id list_key";
		ok ! $class->endpoints->{$id}{pages}, "$id does not page";
		}

	my $bulk = $class->endpoints->{'orgs/list-attestations-bulk'};
	ok $bulk->{pages}, 'orgs/list-attestations-bulk pages';
	ok ! defined $bulk->{list_key}, 'orgs/list-attestations-bulk has no list_key';
	is_deeply
		[ map { $_->{name} } grep { $_->{in} eq 'query' } $bulk->{parameters}->@* ],
		[ qw(per_page before after) ],
		'orgs/list-attestations-bulk query parameters';
	};

=item * success

Each operation that changes something with a POST, and each DELETE,
PATCH and immutable releases PUT implemented with them, succeeds with
the statuses GitHub lists, and each status says what its body holds:
JSON, or nothing. Deleting attestations by ID or by subject digest
succeeds with a 200 or a 204, neither with a body.

=cut

subtest 'success' => sub {
	my %success = (
		'orgs/create-artifact-deployment-record'                                               => [ 200 ],
		'orgs/create-artifact-storage-record'                                                  => [ 200 ],
		'orgs/create-cluster-deployment-records-job'                                           => [ 202 ],
		'orgs/create-invitation'                                                               => [ 201 ],
		'orgs/create-issue-field'                                                              => [ 200 ],
		'orgs/create-issue-type'                                                               => [ 200 ],
		'orgs/create-webhook'                                                                  => [ 201 ],
		'orgs/delete-attestations-bulk'                                                        => [ 200 ],
		'orgs/delete-attestations-by-id'                                                       => [ 200, 204 ],
		'orgs/delete-attestations-by-subject-digest'                                           => [ 200, 204 ],
		'orgs/delete-issue-field'                                                              => [ 204 ],
		'orgs/delete-webhook'                                                                  => [ 204 ],
		'orgs/disable-selected-repository-immutable-releases-organization'                     => [ 204 ],
		'orgs/enable-or-disable-security-product-on-all-org-repos'                             => [ 204 ],
		'orgs/enable-selected-repository-immutable-releases-organization'                      => [ 204 ],
		'orgs/external-properties-for-repos-create-or-update-organization-values'              => [ 204 ],
		'orgs/external-properties-for-repos-create-or-update-values-for-organization-property' => [ 204 ],
		'orgs/external-properties-for-repos-delete-organization-values'                        => [ 204 ],
		'orgs/external-properties-for-repos-register-organization-app-installation'            => [ 201 ],
		'orgs/list-attestations-bulk'                                                          => [ 200 ],
		'orgs/ping-webhook'                                                                    => [ 204 ],
		'orgs/redeliver-webhook-delivery'                                                      => [ 202 ],
		'orgs/review-pat-grant-request'                                                        => [ 204 ],
		'orgs/review-pat-grant-requests-in-bulk'                                               => [ 202 ],
		'orgs/set-cluster-deployment-records'                                                  => [ 200, 207 ],
		'orgs/set-immutable-releases-settings'                                                 => [ 204 ],
		'orgs/set-immutable-releases-settings-repositories'                                    => [ 204 ],
		'orgs/update'                                                                          => [ 200 ],
		'orgs/update-issue-field'                                                              => [ 200 ],
		'orgs/update-pat-access'                                                               => [ 204 ],
		'orgs/update-pat-accesses'                                                             => [ 202 ],
		'orgs/update-webhook'                                                                  => [ 200 ],
		'orgs/update-webhook-config-for-org'                                                   => [ 200 ],
		);

	my %no_body = map { $_ => true } qw(
		orgs/delete-attestations-bulk
		orgs/delete-attestations-by-id
		orgs/delete-attestations-by-subject-digest
		orgs/delete-issue-field
		orgs/delete-webhook
		orgs/disable-selected-repository-immutable-releases-organization
		orgs/enable-or-disable-security-product-on-all-org-repos
		orgs/enable-selected-repository-immutable-releases-organization
		orgs/external-properties-for-repos-create-or-update-organization-values
		orgs/external-properties-for-repos-create-or-update-values-for-organization-property
		orgs/external-properties-for-repos-delete-organization-values
		orgs/ping-webhook
		orgs/review-pat-grant-request
		orgs/set-immutable-releases-settings
		orgs/set-immutable-releases-settings-repositories
		orgs/update-pat-access
		);

	foreach my $id ( sort keys %success ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply $endpoint->{success}, $success{$id}, "$id success statuses";

		my $media = $no_body{$id} ? [] : [ 'application/json' ];
		is_deeply $endpoint->{media_types}, { map { $_ => $media } $success{$id}->@* }, "$id media types";
		}
	};

=item * other statuses

Checking a user's membership can also answer with a 302 and no body,
and updating the token user's membership can also answer with a 202
and JSON.

=cut

subtest 'other statuses' => sub {
	my $check = $class->endpoints->{'orgs/check-membership-for-user'};
	is_deeply $check->{success}, [ 204, 302 ], 'check success statuses';
	is_deeply $check->{media_types}, { 204 => [], 302 => [] }, 'check media types';

	my $update = $class->endpoints->{'orgs/update-membership-for-authenticated-user'};
	is_deeply $update->{success}, [ 200, 202 ], 'update success statuses';
	is_deeply $update->{media_types}, { 200 => [ 'application/json' ], 202 => [ 'application/json' ] }, 'update media types';
	};

=item * body parameters

Each operation that changes something with a POST or a PATCH lists
what goes in its body, and requires the values GitHub requires, and so
does each immutable releases PUT. The DELETEs implemented with them
send no body.

=cut

subtest 'body parameters' => sub {
	my @update = qw(
		billing_email company email twitter_username location name description
		has_organization_projects has_repository_projects default_repository_permission
		members_can_create_repositories members_can_create_internal_repositories
		members_can_create_private_repositories members_can_create_public_repositories
		members_allowed_repository_creation_type members_can_create_pages
		members_can_create_public_pages members_can_create_private_pages
		members_can_fork_private_repositories web_commit_signoff_required blog
		advanced_security_enabled_for_new_repositories
		dependabot_alerts_enabled_for_new_repositories
		dependabot_security_updates_enabled_for_new_repositories
		dependency_graph_enabled_for_new_repositories
		secret_scanning_enabled_for_new_repositories
		secret_scanning_push_protection_enabled_for_new_repositories
		secret_scanning_push_protection_custom_link
		deploy_keys_enabled_for_repositories
		);

	my %body = (
		'orgs/create-artifact-deployment-record'                                               => [ qw(name digest version status logical_environment physical_environment cluster deployment_name tags runtime_risks github_repository return_records) ],
		'orgs/create-artifact-storage-record'                                                  => [ qw(name digest version artifact_url path registry_url repository status github_repository return_records) ],
		'orgs/create-cluster-deployment-records-job'                                           => [ qw(logical_environment physical_environment deployments) ],
		'orgs/create-invitation'                                                               => [ qw(invitee_id email role team_ids) ],
		'orgs/create-issue-field'                                                              => [ qw(name description data_type visibility options) ],
		'orgs/create-issue-type'                                                               => [ qw(name is_enabled description color) ],
		'orgs/create-webhook'                                                                  => [ qw(name config events active) ],
		'orgs/delete-attestations-bulk'                                                        => [ qw(subject_digests attestation_ids) ],
		'orgs/delete-attestations-by-id'                                                       => [],
		'orgs/delete-attestations-by-subject-digest'                                           => [],
		'orgs/delete-issue-field'                                                              => [],
		'orgs/delete-webhook'                                                                  => [],
		'orgs/disable-selected-repository-immutable-releases-organization'                     => [],
		'orgs/enable-or-disable-security-product-on-all-org-repos'                             => [ qw(query_suite) ],
		'orgs/enable-selected-repository-immutable-releases-organization'                      => [],
		'orgs/external-properties-for-repos-create-or-update-organization-values'              => [ qw(repository_names properties) ],
		'orgs/external-properties-for-repos-create-or-update-values-for-organization-property' => [ qw(repository_values) ],
		'orgs/external-properties-for-repos-delete-organization-values'                        => [],
		'orgs/external-properties-for-repos-register-organization-app-installation'            => [ qw(installation_id display_name) ],
		'orgs/list-attestations-bulk'                                                          => [ qw(subject_digests predicate_type) ],
		'orgs/ping-webhook'                                                                    => [],
		'orgs/redeliver-webhook-delivery'                                                      => [],
		'orgs/review-pat-grant-request'                                                        => [ qw(action reason) ],
		'orgs/review-pat-grant-requests-in-bulk'                                               => [ qw(pat_request_ids action reason) ],
		'orgs/set-cluster-deployment-records'                                                  => [ qw(logical_environment physical_environment deployments partial_success return_records) ],
		'orgs/set-immutable-releases-settings'                                                 => [ qw(enforced_repositories selected_repository_ids) ],
		'orgs/set-immutable-releases-settings-repositories'                                    => [ qw(selected_repository_ids) ],
		'orgs/update'                                                                          => \@update,
		'orgs/update-issue-field'                                                              => [ qw(name description visibility options) ],
		'orgs/update-pat-access'                                                               => [ qw(action) ],
		'orgs/update-pat-accesses'                                                             => [ qw(action pat_ids) ],
		'orgs/update-webhook'                                                                  => [ qw(config events active name) ],
		'orgs/update-webhook-config-for-org'                                                   => [ qw(url content_type secret insecure_ssl) ],
		);

	my %required = (
		'orgs/create-artifact-deployment-record'                                               => [ qw(name digest status logical_environment deployment_name) ],
		'orgs/create-artifact-storage-record'                                                  => [ qw(name digest registry_url) ],
		'orgs/create-cluster-deployment-records-job'                                           => [ qw(logical_environment deployments) ],
		'orgs/create-invitation'                                                               => [],
		'orgs/create-issue-field'                                                              => [ qw(name data_type) ],
		'orgs/create-issue-type'                                                               => [ qw(name is_enabled) ],
		'orgs/create-webhook'                                                                  => [ qw(name config) ],
		'orgs/delete-attestations-bulk'                                                        => [],
		'orgs/delete-attestations-by-id'                                                       => [],
		'orgs/delete-attestations-by-subject-digest'                                           => [],
		'orgs/delete-issue-field'                                                              => [],
		'orgs/delete-webhook'                                                                  => [],
		'orgs/disable-selected-repository-immutable-releases-organization'                     => [],
		'orgs/enable-or-disable-security-product-on-all-org-repos'                             => [],
		'orgs/enable-selected-repository-immutable-releases-organization'                      => [],
		'orgs/external-properties-for-repos-create-or-update-organization-values'              => [ qw(repository_names properties) ],
		'orgs/external-properties-for-repos-create-or-update-values-for-organization-property' => [ qw(repository_values) ],
		'orgs/external-properties-for-repos-delete-organization-values'                        => [],
		'orgs/external-properties-for-repos-register-organization-app-installation'            => [ qw(display_name) ],
		'orgs/list-attestations-bulk'                                                          => [ qw(subject_digests) ],
		'orgs/ping-webhook'                                                                    => [],
		'orgs/redeliver-webhook-delivery'                                                      => [],
		'orgs/review-pat-grant-request'                                                        => [ qw(action) ],
		'orgs/review-pat-grant-requests-in-bulk'                                               => [ qw(action) ],
		'orgs/set-cluster-deployment-records'                                                  => [ qw(logical_environment deployments) ],
		'orgs/set-immutable-releases-settings'                                                 => [ qw(enforced_repositories) ],
		'orgs/set-immutable-releases-settings-repositories'                                    => [ qw(selected_repository_ids) ],
		'orgs/update'                                                                          => [],
		'orgs/update-issue-field'                                                              => [],
		'orgs/update-pat-access'                                                               => [ qw(action) ],
		'orgs/update-pat-accesses'                                                             => [ qw(action pat_ids) ],
		'orgs/update-webhook'                                                                  => [],
		'orgs/update-webhook-config-for-org'                                                   => [],
		);

	foreach my $id ( sort keys %body ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id}, "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $required{$id}, "$id required body parameters";
		}
	};

=item * scopes

The operations that change something with a POST, and the DELETEs,
PATCHes and immutable releases PUTs implemented with them, list the
classic scopes GitHub names for them. Turning a security feature on or
off lists three, and each immutable releases operation and updating an
organization lists two, which GitHub gives as alternatives.

=cut

subtest 'scopes' => sub {
	my %scopes = (
		'orgs/create-issue-field'                                          => [ 'admin:org' ],
		'orgs/create-issue-type'                                           => [ 'admin:org' ],
		'orgs/create-webhook'                                              => [ 'admin:org_hook' ],
		'orgs/delete-issue-field'                                          => [ 'admin:org' ],
		'orgs/delete-webhook'                                              => [ 'admin:org_hook' ],
		'orgs/disable-selected-repository-immutable-releases-organization' => [ 'admin:org', 'repo' ],
		'orgs/enable-or-disable-security-product-on-all-org-repos'         => [ 'admin:org', 'write:org', 'repo' ],
		'orgs/enable-selected-repository-immutable-releases-organization'  => [ 'admin:org', 'repo' ],
		'orgs/ping-webhook'                                                => [ 'admin:org_hook' ],
		'orgs/redeliver-webhook-delivery'                                  => [ 'admin:org_hook' ],
		'orgs/set-immutable-releases-settings'                             => [ 'admin:org', 'repo' ],
		'orgs/set-immutable-releases-settings-repositories'                => [ 'admin:org', 'repo' ],
		'orgs/update'                                                      => [ 'admin:org', 'repo' ],
		'orgs/update-issue-field'                                          => [ 'admin:org' ],
		'orgs/update-webhook'                                              => [ 'admin:org_hook' ],
		'orgs/update-webhook-config-for-org'                               => [ 'admin:org_hook' ],
		);

	my @deletes = qw(
		orgs/delete-attestations-by-id
		orgs/delete-attestations-by-subject-digest
		orgs/delete-issue-field
		orgs/delete-webhook
		orgs/disable-selected-repository-immutable-releases-organization
		orgs/external-properties-for-repos-delete-organization-values
		);

	my @puts = qw(
		orgs/enable-selected-repository-immutable-releases-organization
		orgs/set-immutable-releases-settings
		orgs/set-immutable-releases-settings-repositories
		);

	my @patches = qw(
		orgs/external-properties-for-repos-create-or-update-organization-values
		orgs/external-properties-for-repos-create-or-update-values-for-organization-property
		orgs/update
		orgs/update-issue-field
		orgs/update-webhook
		orgs/update-webhook-config-for-org
		);

	foreach my $id ( sort @deletes, @puts, @patches, grep { $implemented{$_} =~ m/\APOST / } keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, $scopes{$id} // [], "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry
and C<stub>, and it lists each placeholder in its path as a required
path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 25, 'has 25 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Orgs';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( orgs_list_issue_fields => org => $org )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * validation

Without sending anything, Ghojo refuses a call to an operation that
changes something with a POST, a PATCH or an immutable releases PUT, or to
listing attestations in bulk, when it leaves out a required body value,
and a call to delete attestations in bulk that gives neither or
both of C<subject_digests> and C<attestation_ids>.

=cut

subtest 'validation' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( orgs_create_artifact_deployment_record => org => $missing_org, name => 'ghojo', digest => $digest, status => 'deployed', logical_environment => 'test' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'create-artifact-deployment-record without deployment_name' )

		->call_ok( orgs_create_artifact_storage_record => org => $missing_org, name => 'ghojo', digest => $digest )
		->error_isa_ok( 'Ghojo::Error::Validation', 'create-artifact-storage-record without registry_url' )

		->call_ok( orgs_create_cluster_deployment_records_job => org => $missing_org, cluster => 'ghojo', logical_environment => 'test' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'create-cluster-deployment-records-job without deployments' )

		->call_ok( orgs_create_issue_field => org => $missing_org, name => 'Ghojo' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'create-issue-field without data_type' )

		->call_ok( orgs_create_webhook => org => $missing_org, name => 'web' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'create-webhook without config' )

		->call_ok( orgs_delete_attestations_bulk => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation', 'delete-attestations-bulk with no set' )
		->call_ok( orgs_delete_attestations_bulk => org => $missing_org, subject_digests => [ $digest ], attestation_ids => [ 1 ] )
		->error_isa_ok( 'Ghojo::Error::Validation', 'delete-attestations-bulk with two sets' )

		->call_ok( orgs_external_properties_for_repos_create_or_update_organization_values => org => $missing_org, repository_names => [ 'ghojo' ] )
		->error_isa_ok( 'Ghojo::Error::Validation', 'external-properties-for-repos-create-or-update-organization-values without properties' )
		->call_ok( orgs_external_properties_for_repos_create_or_update_organization_values => org => $missing_org, properties => [ { property_name => 'ghojo', value => 'ghojo' } ] )
		->error_isa_ok( 'Ghojo::Error::Validation', 'external-properties-for-repos-create-or-update-organization-values without repository_names' )

		->call_ok( orgs_external_properties_for_repos_create_or_update_values_for_organization_property => org => $missing_org, property_name => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'external-properties-for-repos-create-or-update-values-for-organization-property without repository_values' )

		->call_ok( orgs_external_properties_for_repos_register_organization_app_installation => org => $missing_org, installation_id => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation', 'external-properties-for-repos-register-organization-app-installation without display_name' )

		->call_ok( orgs_list_attestations_bulk => org => $missing_org, predicate_type => 'provenance' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'list-attestations-bulk without subject_digests' )

		->call_ok( orgs_review_pat_grant_request => org => $missing_org, pat_request_id => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation', 'review-pat-grant-request without action' )

		->call_ok( orgs_review_pat_grant_requests_in_bulk => org => $missing_org, pat_request_ids => [ 1 ] )
		->error_isa_ok( 'Ghojo::Error::Validation', 'review-pat-grant-requests-in-bulk without action' )

		->call_ok( orgs_set_cluster_deployment_records => org => $missing_org, cluster => 'ghojo', logical_environment => 'test' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'set-cluster-deployment-records without deployments' )

		->call_ok( orgs_set_immutable_releases_settings => org => $missing_org, selected_repository_ids => [ 1 ] )
		->error_isa_ok( 'Ghojo::Error::Validation', 'set-immutable-releases-settings without enforced_repositories' )

		->call_ok( orgs_set_immutable_releases_settings_repositories => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation', 'set-immutable-releases-settings-repositories without selected_repository_ids' )

		->call_ok( orgs_update_pat_access => org => $missing_org, pat_id => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation', 'update-pat-access without action' )

		->call_ok( orgs_update_pat_accesses => org => $missing_org, action => 'revoke' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'update-pat-accesses without pat_ids' );
	};

=item * unauthenticated

Without a token, Ghojo gets the C<github> organization and can't find
an organization that doesn't exist.

=cut

subtest 'unauthenticated' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->can_call_ok( 'orgs_get' )
		->call_ok( orgs_get => org => $org )
		->success_isa_ok( 'Ghojo::Type::Organization' )
		->interstitial( sub ( $ghojo, $result ) {
			$result->objects->first->login eq $org;
			}, "got $org" )

		->call_ok( orgs_get => org => 'ghojo-no-such-org-' . time )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

=item * authenticated

With the token, Ghojo gets the C<github> organization. Each operation
that changes something with a POST, and each DELETE, PATCH and
immutable releases PUT implemented with them, and listing attestations
in bulk, reaches GitHub, which can't find the organization that
doesn't exist. The fine-grained token operations are for GitHub Apps
only, so they aren't sent.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	my @deployments = ( { name => 'ghojo', digest => $digest, deployment_name => 'ghojo' } );

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'orgs_get' )
		->call_ok( orgs_get => org => $org )
		->success_isa_ok( 'Ghojo::Type::Organization' )
		->interstitial( sub ( $ghojo, $result ) {
			$result->objects->first->login eq $org;
			}, "got $org" )

		->can_call_ok( 'orgs_create_artifact_deployment_record' )
		->call_ok( orgs_create_artifact_deployment_record => org => $missing_org, name => 'ghojo', digest => $digest, status => 'deployed', logical_environment => 'test', deployment_name => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_create_artifact_storage_record' )
		->call_ok( orgs_create_artifact_storage_record => org => $missing_org, name => 'ghojo', digest => $digest, registry_url => 'https://registry.example.com/' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_create_cluster_deployment_records_job' )
		->call_ok( orgs_create_cluster_deployment_records_job => org => $missing_org, cluster => 'ghojo', logical_environment => 'test', deployments => \@deployments )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_create_issue_field' )
		->call_ok( orgs_create_issue_field => org => $missing_org, name => 'Ghojo', data_type => 'text' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_create_webhook' )
		->call_ok( orgs_create_webhook => org => $missing_org, name => 'web', config => { url => 'https://example.com/ghojo' } )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_delete_attestations_bulk' )
		->call_ok( orgs_delete_attestations_bulk => org => $missing_org, attestation_ids => [ 1 ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_delete_attestations_by_id' )
		->call_ok( orgs_delete_attestations_by_id => org => $missing_org, attestation_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_list_attestations_bulk' )
		->call_ok( orgs_list_attestations_bulk => org => $missing_org, subject_digests => [ $digest ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_delete_attestations_by_subject_digest' )
		->call_ok( orgs_delete_attestations_by_subject_digest => org => $missing_org, subject_digest => $digest )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_delete_issue_field' )
		->call_ok( orgs_delete_issue_field => org => $missing_org, issue_field_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_delete_webhook' )
		->call_ok( orgs_delete_webhook => org => $missing_org, hook_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_disable_selected_repository_immutable_releases_organization' )
		->call_ok( orgs_disable_selected_repository_immutable_releases_organization => org => $missing_org, repository_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_enable_or_disable_security_product_on_all_org_repos' )
		->call_ok( orgs_enable_or_disable_security_product_on_all_org_repos => org => $missing_org, security_product => 'dependabot_alerts', enablement => 'disable_all' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_external_properties_for_repos_delete_organization_values' )
		->call_ok( orgs_external_properties_for_repos_delete_organization_values => org => $missing_org, property_name => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_external_properties_for_repos_register_organization_app_installation' )
		->call_ok( orgs_external_properties_for_repos_register_organization_app_installation => org => $missing_org, installation_id => 1, display_name => 'Ghojo' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_ping_webhook' )
		->call_ok( orgs_ping_webhook => org => $missing_org, hook_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_redeliver_webhook_delivery' )
		->call_ok( orgs_redeliver_webhook_delivery => org => $missing_org, hook_id => 1, delivery_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_set_cluster_deployment_records' )
		->call_ok( orgs_set_cluster_deployment_records => org => $missing_org, cluster => 'ghojo', logical_environment => 'test', deployments => \@deployments )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_enable_selected_repository_immutable_releases_organization' )
		->call_ok( orgs_enable_selected_repository_immutable_releases_organization => org => $missing_org, repository_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_set_immutable_releases_settings' )
		->call_ok( orgs_set_immutable_releases_settings => org => $missing_org, enforced_repositories => 'none' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_set_immutable_releases_settings_repositories' )
		->call_ok( orgs_set_immutable_releases_settings_repositories => org => $missing_org, selected_repository_ids => [ 1 ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_external_properties_for_repos_create_or_update_organization_values' )
		->call_ok( orgs_external_properties_for_repos_create_or_update_organization_values => org => $missing_org, repository_names => [ 'ghojo' ], properties => [ { property_name => 'ghojo', value => 'ghojo' } ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_external_properties_for_repos_create_or_update_values_for_organization_property' )
		->call_ok( orgs_external_properties_for_repos_create_or_update_values_for_organization_property => org => $missing_org, property_name => 'ghojo', repository_values => [ { repository_name => 'ghojo', value => 'ghojo' } ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_update' )
		->call_ok( orgs_update => org => $missing_org, description => 'Ghojo' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_update_issue_field' )
		->call_ok( orgs_update_issue_field => org => $missing_org, issue_field_id => 1, name => 'Ghojo' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_update_webhook' )
		->call_ok( orgs_update_webhook => org => $missing_org, hook_id => 1, active => false )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'orgs_update_webhook_config_for_org' )
		->call_ok( orgs_update_webhook_config_for_org => org => $missing_org, hook_id => 1, content_type => 'json' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Orgs>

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
