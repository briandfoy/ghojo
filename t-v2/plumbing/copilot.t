#!perl

=encoding utf8

=head1 NAME

copilot.t - test Ghojo::Plumbing::Copilot

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Copilot>,
then send each implemented operation to an organization, enterprise
or repository that doesn't exist.

The tests that ask GitHub change nothing. The authenticated ones use
the token from L<Local::TestUtils/api_token>, and fail if there is no
token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Copilot';

my $missing_org        = 'ghojo-no-such-org';
my $missing_enterprise = 'ghojo-no-such-enterprise';
my $missing_owner      = 'briandfoy';
my $missing_repo       = 'ghojo-no-such-repo';

my $seats          = 'Ghojo::Type::Copilot::SeatsCreated';
my $cancelled      = 'Ghojo::Type::Copilot::SeatsCancelled';
my $customizations = 'Ghojo::Type::Organization::Team::CopilotCustomizations';
my $runner         = 'Ghojo::Type::Organization::CopilotCodeReviewRunner';
my $org_review     = 'Ghojo::Type::Organization::CopilotCodeReviewSettings';
my $repo_review    = 'Ghojo::Type::Repository::CopilotCodeReviewSettings';

my %implemented = (
	'copilot/add-copilot-seats-for-teams'                                     => [ 'POST /orgs/{org}/copilot/billing/selected_teams', $seats ],
	'copilot/add-copilot-seats-for-users'                                     => [ 'POST /orgs/{org}/copilot/billing/selected_users', $seats ],
	'copilot/add-organizations-to-enterprise-coding-agent-policy'             => [ 'POST /enterprises/{enterprise}/copilot/policies/coding_agent/organizations', undef ],
	'copilot/cancel-copilot-seat-assignment-for-teams'                        => [ 'DELETE /orgs/{org}/copilot/billing/selected_teams', $cancelled ],
	'copilot/cancel-copilot-seat-assignment-for-users'                        => [ 'DELETE /orgs/{org}/copilot/billing/selected_users', $cancelled ],
	'copilot/delete-copilot-team-customizations'                              => [ 'DELETE /orgs/{org}/teams/{team_slug}/copilot/customizations', undef ],
	'copilot/disable-copilot-coding-agent-for-repository-in-organization'     => [ 'DELETE /orgs/{org}/copilot/coding-agent/permissions/repositories/{repository_id}', undef ],
	'copilot/enable-copilot-coding-agent-for-repository-in-organization'      => [ 'PUT /orgs/{org}/copilot/coding-agent/permissions/repositories/{repository_id}', undef ],
	'copilot/remove-organizations-from-enterprise-coding-agent-policy'        => [ 'DELETE /enterprises/{enterprise}/copilot/policies/coding_agent/organizations', undef ],
	'copilot/set-copilot-coding-agent-permissions-organization'               => [ 'PUT /orgs/{org}/copilot/coding-agent/permissions', undef ],
	'copilot/set-copilot-coding-agent-selected-repositories-for-organization' => [ 'PUT /orgs/{org}/copilot/coding-agent/permissions/repositories', undef ],
	'copilot/set-copilot-team-customizations'                                 => [ 'PUT /orgs/{org}/teams/{team_slug}/copilot/customizations', $customizations ],
	'copilot/set-enterprise-code-review-policy'                               => [ 'PUT /enterprises/{enterprise}/copilot/policies/code-review', undef ],
	'copilot/set-enterprise-coding-agent-policy'                              => [ 'PUT /enterprises/{enterprise}/copilot/policies/coding_agent', undef ],
	'copilot/set-organization-code-review-policy'                             => [ 'PUT /orgs/{org}/copilot/policies/code-review', undef ],
	'copilot/set-organization-code-review-runner'                             => [ 'PUT /orgs/{org}/copilot/code-review/runner', $runner ],
	'copilot/update-organization-code-review-settings'                        => [ 'PATCH /orgs/{org}/copilot/code-review/settings', $org_review ],
	'copilot/update-repository-code-review-settings'                          => [ 'PATCH /repos/{owner}/{repo}/copilot/code-review/settings', $repo_review ],
	);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

my %mapped = map { $_ => 1 } qw(
	copilot/copilot-content-exclusion-for-organization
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

The table has all 44 operations whose C<operationId> starts with
C<copilot/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 44, 'has 44 operations';
	is scalar( grep { ! m{\Acopilot/} } @operations ), 0, 'every one is a copilot operation';
	};

=item * implemented

Each of the 18 implemented operations has its method and path, every
key of a full entry, what it returns, its media types, and a
C<copilot> doc link pinned to the API version. It doesn't come in
pages, and it lists each placeholder in its path as a required path
parameter.

=cut

subtest 'implemented' => sub {
	my %media_types = (
		'copilot/add-copilot-seats-for-teams'                                     => { 201 => [ 'application/json' ] },
		'copilot/add-copilot-seats-for-users'                                     => { 201 => [ 'application/json' ] },
		'copilot/add-organizations-to-enterprise-coding-agent-policy'             => { 204 => [] },
		'copilot/cancel-copilot-seat-assignment-for-teams'                        => { 200 => [ 'application/json' ] },
		'copilot/cancel-copilot-seat-assignment-for-users'                        => { 200 => [ 'application/json' ] },
		'copilot/delete-copilot-team-customizations'                              => { 204 => [] },
		'copilot/disable-copilot-coding-agent-for-repository-in-organization'     => { 204 => [] },
		'copilot/enable-copilot-coding-agent-for-repository-in-organization'      => { 204 => [] },
		'copilot/remove-organizations-from-enterprise-coding-agent-policy'        => { 204 => [] },
		'copilot/set-copilot-coding-agent-permissions-organization'               => { 204 => [] },
		'copilot/set-copilot-coding-agent-selected-repositories-for-organization' => { 204 => [] },
		'copilot/set-copilot-team-customizations'                                 => { 200 => [ 'application/json' ] },
		'copilot/set-enterprise-code-review-policy'                               => { 204 => [] },
		'copilot/set-enterprise-coding-agent-policy'                              => { 204 => [] },
		'copilot/set-organization-code-review-policy'                             => { 204 => [] },
		'copilot/set-organization-code-review-runner'                             => { 200 => [ 'application/json' ] },
		'copilot/update-organization-code-review-settings'                        => { 200 => [ 'application/json' ] },
		'copilot/update-repository-code-review-settings'                          => { 200 => [ 'application/json' ] },
		);

	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys ], "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		is_deeply $endpoint->{media_types}, $media_types{$id}, "$id media types";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/copilot/[\w-]+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Adding seats succeeds with a 201, and cancelling them with a 200.
Setting a team's customizations or the code review runner, or updating
an organization's or repository's code review settings, succeeds with
a 200. Adding organizations to or removing them from the
enterprise's cloud agent policy, deleting a team's customizations,
enabling or disabling a repository for the cloud agent, and setting
the cloud agent permissions, its selected repositories, or a code
review or cloud agent policy succeed with a 204.

=cut

subtest 'success' => sub {
	my %success = (
		'copilot/add-copilot-seats-for-teams'                                     => [ 201 ],
		'copilot/add-copilot-seats-for-users'                                     => [ 201 ],
		'copilot/add-organizations-to-enterprise-coding-agent-policy'             => [ 204 ],
		'copilot/cancel-copilot-seat-assignment-for-teams'                        => [ 200 ],
		'copilot/cancel-copilot-seat-assignment-for-users'                        => [ 200 ],
		'copilot/delete-copilot-team-customizations'                              => [ 204 ],
		'copilot/disable-copilot-coding-agent-for-repository-in-organization'     => [ 204 ],
		'copilot/enable-copilot-coding-agent-for-repository-in-organization'      => [ 204 ],
		'copilot/remove-organizations-from-enterprise-coding-agent-policy'        => [ 204 ],
		'copilot/set-copilot-coding-agent-permissions-organization'               => [ 204 ],
		'copilot/set-copilot-coding-agent-selected-repositories-for-organization' => [ 204 ],
		'copilot/set-copilot-team-customizations'                                 => [ 200 ],
		'copilot/set-enterprise-code-review-policy'                               => [ 204 ],
		'copilot/set-enterprise-coding-agent-policy'                              => [ 204 ],
		'copilot/set-organization-code-review-policy'                             => [ 204 ],
		'copilot/set-organization-code-review-runner'                             => [ 200 ],
		'copilot/update-organization-code-review-settings'                        => [ 200 ],
		'copilot/update-repository-code-review-settings'                          => [ 200 ],
		);

	foreach my $id ( sort keys %success ) {
		is_deeply $class->endpoints->{$id}{success}, $success{$id}, "$id success statuses";
		}
	};

=item * body parameters

Each implemented operation lists what goes in its body, and which of
those it requires.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'copilot/add-copilot-seats-for-teams'                                     => [ qw(selected_teams) ],
		'copilot/add-copilot-seats-for-users'                                     => [ qw(selected_usernames) ],
		'copilot/add-organizations-to-enterprise-coding-agent-policy'             => [ qw(organizations custom_properties) ],
		'copilot/cancel-copilot-seat-assignment-for-teams'                        => [ qw(selected_teams) ],
		'copilot/cancel-copilot-seat-assignment-for-users'                        => [ qw(selected_usernames) ],
		'copilot/delete-copilot-team-customizations'                              => [],
		'copilot/disable-copilot-coding-agent-for-repository-in-organization'     => [],
		'copilot/enable-copilot-coding-agent-for-repository-in-organization'      => [],
		'copilot/remove-organizations-from-enterprise-coding-agent-policy'        => [ qw(organizations custom_properties) ],
		'copilot/set-copilot-coding-agent-permissions-organization'               => [ qw(enabled_repositories) ],
		'copilot/set-copilot-coding-agent-selected-repositories-for-organization' => [ qw(selected_repository_ids) ],
		'copilot/set-copilot-team-customizations'                                 => [ qw(pluginAssignments extraKnownMarketplaces) ],
		'copilot/set-enterprise-code-review-policy'                               => [ qw(policy_state) ],
		'copilot/set-enterprise-coding-agent-policy'                              => [ qw(policy_state) ],
		'copilot/set-organization-code-review-policy'                             => [ qw(state) ],
		'copilot/set-organization-code-review-runner'                             => [ qw(runner_type runner_labels runner_group_name allow_repository_customization) ],
		'copilot/update-organization-code-review-settings'                        => [ qw(default_review_effort) ],
		'copilot/update-repository-code-review-settings'                          => [ qw(review_effort severity_filter custom_instructions_enabled mcp_enabled cross_repo_context_enabled) ],
		);

	my %required = (
		'copilot/add-copilot-seats-for-teams'                                     => [ qw(selected_teams) ],
		'copilot/add-copilot-seats-for-users'                                     => [ qw(selected_usernames) ],
		'copilot/add-organizations-to-enterprise-coding-agent-policy'             => [],
		'copilot/cancel-copilot-seat-assignment-for-teams'                        => [ qw(selected_teams) ],
		'copilot/cancel-copilot-seat-assignment-for-users'                        => [ qw(selected_usernames) ],
		'copilot/delete-copilot-team-customizations'                              => [],
		'copilot/disable-copilot-coding-agent-for-repository-in-organization'     => [],
		'copilot/enable-copilot-coding-agent-for-repository-in-organization'      => [],
		'copilot/remove-organizations-from-enterprise-coding-agent-policy'        => [],
		'copilot/set-copilot-coding-agent-permissions-organization'               => [ qw(enabled_repositories) ],
		'copilot/set-copilot-coding-agent-selected-repositories-for-organization' => [ qw(selected_repository_ids) ],
		'copilot/set-copilot-team-customizations'                                 => [],
		'copilot/set-enterprise-code-review-policy'                               => [ qw(policy_state) ],
		'copilot/set-enterprise-coding-agent-policy'                              => [ qw(policy_state) ],
		'copilot/set-organization-code-review-policy'                             => [ qw(state) ],
		'copilot/set-organization-code-review-runner'                             => [ qw(runner_type) ],
		'copilot/update-organization-code-review-settings'                        => [],
		'copilot/update-repository-code-review-settings'                          => [],
		);

	foreach my $id ( sort keys %body ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id}, "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $required{$id}, "$id required body parameters";
		}
	};

=item * scopes

Each implemented operation lists the classic scopes GitHub names for
it.

=cut

subtest 'scopes' => sub {
	my %scopes = (
		'copilot/add-copilot-seats-for-teams'                                     => [ 'manage_billing:copilot', 'admin:org' ],
		'copilot/add-copilot-seats-for-users'                                     => [ 'manage_billing:copilot', 'admin:org' ],
		'copilot/add-organizations-to-enterprise-coding-agent-policy'             => [ 'manage_billing:copilot', 'admin:enterprise' ],
		'copilot/cancel-copilot-seat-assignment-for-teams'                        => [ 'manage_billing:copilot', 'admin:org' ],
		'copilot/cancel-copilot-seat-assignment-for-users'                        => [ 'manage_billing:copilot', 'admin:org' ],
		'copilot/delete-copilot-team-customizations'                              => [ 'admin:org' ],
		'copilot/disable-copilot-coding-agent-for-repository-in-organization'     => [ 'admin:org' ],
		'copilot/enable-copilot-coding-agent-for-repository-in-organization'      => [ 'admin:org' ],
		'copilot/remove-organizations-from-enterprise-coding-agent-policy'        => [ 'manage_billing:copilot', 'admin:enterprise' ],
		'copilot/set-copilot-coding-agent-permissions-organization'               => [ 'admin:org' ],
		'copilot/set-copilot-coding-agent-selected-repositories-for-organization' => [ 'admin:org' ],
		'copilot/set-copilot-team-customizations'                                 => [ 'admin:org' ],
		'copilot/set-enterprise-code-review-policy'                               => [ 'admin:enterprise' ],
		'copilot/set-enterprise-coding-agent-policy'                              => [ 'manage_billing:copilot', 'admin:enterprise' ],
		'copilot/set-organization-code-review-policy'                             => [ 'manage_billing:copilot', 'admin:org' ],
		'copilot/set-organization-code-review-runner'                             => [ 'manage_billing:copilot', 'admin:org' ],
		'copilot/update-organization-code-review-settings'                        => [ 'manage_billing:copilot', 'admin:org' ],
		'copilot/update-repository-code-review-settings'                          => [ 'repo' ],
		);

	foreach my $id ( sort keys %scopes ) {
		is_deeply $class->endpoints->{$id}{scopes}, $scopes{$id}, "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a C<copilot> doc link pinned to the API version, and it lists
each placeholder in its path as a required path parameter. Only the
content exclusion rules are a C<map>, which adds that key to the entry.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 26, 'has 26 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub', ( $mapped{$id} ? 'map' : () ) ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		is !! $endpoint->{map}, !! $mapped{$id}, "$id map";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/copilot/[\w-]+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * list keys

The two lists that GitHub wraps in an object come in pages and name
the key that holds the list.

=cut

subtest 'list keys' => sub {
	my %list_keys = (
		'copilot/list-copilot-coding-agent-selected-repositories-for-organization' => 'repositories',
		'copilot/list-copilot-seats'                                               => 'seats',
		);

	foreach my $id ( sort keys %list_keys ) {
		my $endpoint = $class->endpoints->{$id};
		ok $endpoint->{pages}, "$id pages";
		is $endpoint->{list_key}, $list_keys{$id}, "$id list_key";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Copilot';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( copilot_list_copilot_seats => org => 'briandfoy' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing values

Adding or cancelling seats without the teams or users, setting the
cloud agent permissions or its selected repositories without them,
setting a code review or cloud agent policy without its state, or
setting the code review runner without its type returns a
L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing values' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( copilot_add_copilot_seats_for_teams => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( copilot_add_copilot_seats_for_users => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( copilot_cancel_copilot_seat_assignment_for_teams => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( copilot_cancel_copilot_seat_assignment_for_users => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( copilot_set_copilot_coding_agent_permissions_organization => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( copilot_set_copilot_coding_agent_selected_repositories_for_organization => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( copilot_set_enterprise_code_review_policy => enterprise => $missing_enterprise )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( copilot_set_enterprise_coding_agent_policy => enterprise => $missing_enterprise )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( copilot_set_organization_code_review_policy => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( copilot_set_organization_code_review_runner => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, adding or cancelling seats, setting or deleting a
team's customizations, enabling or disabling a repository for the
cloud agent, setting the cloud agent permissions or its selected
repositories, or setting the code review policy or runner or updating
the code review settings in an organization that doesn't exist, or
adding or removing organizations in the policy of an enterprise that
doesn't exist, or setting its code review or cloud agent policy, or
updating the code review settings of a repository that doesn't exist,
gets a 404, and changes nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'copilot_add_copilot_seats_for_teams' )
		->call_ok( copilot_add_copilot_seats_for_teams => org => $missing_org, selected_teams => [ 'ghojo-no-such-team' ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_add_copilot_seats_for_users' )
		->call_ok( copilot_add_copilot_seats_for_users => org => $missing_org, selected_usernames => [ 'ghojo-no-such-user' ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_add_organizations_to_enterprise_coding_agent_policy' )
		->call_ok( copilot_add_organizations_to_enterprise_coding_agent_policy => enterprise => $missing_enterprise, organizations => [ $missing_org ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_cancel_copilot_seat_assignment_for_teams' )
		->call_ok( copilot_cancel_copilot_seat_assignment_for_teams => org => $missing_org, selected_teams => [ 'ghojo-no-such-team' ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_cancel_copilot_seat_assignment_for_users' )
		->call_ok( copilot_cancel_copilot_seat_assignment_for_users => org => $missing_org, selected_usernames => [ 'ghojo-no-such-user' ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_delete_copilot_team_customizations' )
		->call_ok( copilot_delete_copilot_team_customizations => org => $missing_org, team_slug => 'ghojo-no-such-team' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_disable_copilot_coding_agent_for_repository_in_organization' )
		->call_ok( copilot_disable_copilot_coding_agent_for_repository_in_organization => org => $missing_org, repository_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_remove_organizations_from_enterprise_coding_agent_policy' )
		->call_ok( copilot_remove_organizations_from_enterprise_coding_agent_policy => enterprise => $missing_enterprise, organizations => [ $missing_org ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_enable_copilot_coding_agent_for_repository_in_organization' )
		->call_ok( copilot_enable_copilot_coding_agent_for_repository_in_organization => org => $missing_org, repository_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_set_copilot_coding_agent_permissions_organization' )
		->call_ok( copilot_set_copilot_coding_agent_permissions_organization => org => $missing_org, enabled_repositories => 'none' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_set_copilot_coding_agent_selected_repositories_for_organization' )
		->call_ok( copilot_set_copilot_coding_agent_selected_repositories_for_organization => org => $missing_org, selected_repository_ids => [ 1 ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_set_copilot_team_customizations' )
		->call_ok( copilot_set_copilot_team_customizations => org => $missing_org, team_slug => 'ghojo-no-such-team', pluginAssignments => {} )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_set_enterprise_code_review_policy' )
		->call_ok( copilot_set_enterprise_code_review_policy => enterprise => $missing_enterprise, policy_state => 'disabled_for_all_organizations' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_set_enterprise_coding_agent_policy' )
		->call_ok( copilot_set_enterprise_coding_agent_policy => enterprise => $missing_enterprise, policy_state => 'disabled_for_all_orgs' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_set_organization_code_review_policy' )
		->call_ok( copilot_set_organization_code_review_policy => org => $missing_org, state => 'disabled' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_set_organization_code_review_runner' )
		->call_ok( copilot_set_organization_code_review_runner => org => $missing_org, runner_type => 'standard' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_update_organization_code_review_settings' )
		->call_ok( copilot_update_organization_code_review_settings => org => $missing_org, default_review_effort => 'inherit' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_update_repository_code_review_settings' )
		->call_ok( copilot_update_repository_code_review_settings => owner => $missing_owner, repo => $missing_repo, review_effort => 'inherit' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Copilot>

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
