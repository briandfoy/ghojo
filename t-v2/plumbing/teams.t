#!perl

=encoding utf8

=head1 NAME

teams.t - test Ghojo::Plumbing::Teams

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Teams>, then
send the implemented operations to an organization that doesn't exist.

The tests that ask GitHub change nothing. The authenticated ones use
the token from L<Local::TestUtils/api_token>, and fail if there is no
token. The operations that name a team by its C<team_id> get no live
test, since no team id is certain not to exist.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Teams';

my $missing_org  = 'ghojo-no-such-org';
my $missing_team = 'ghojo-no-such-team';
my $missing_user = 'ghojo-no-such-user';
my $missing_repo = 'ghojo-no-such-repo';

my %implemented = (
	'teams/add-member-legacy'                        => [ 'PUT /teams/{team_id}/members/{username}', undef ],
	'teams/add-or-update-membership-for-user-in-org' => [ 'PUT /orgs/{org}/teams/{team_slug}/memberships/{username}', 'Ghojo::Type::Organization::Team::Membership' ],
	'teams/add-or-update-membership-for-user-legacy' => [ 'PUT /teams/{team_id}/memberships/{username}', 'Ghojo::Type::Organization::Team::Membership' ],
	'teams/add-or-update-repo-permissions-in-org'    => [ 'PUT /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}', undef ],
	'teams/add-or-update-repo-permissions-legacy'    => [ 'PUT /teams/{team_id}/repos/{owner}/{repo}', undef ],
	'teams/create'                                   => [ 'POST /orgs/{org}/teams', 'Ghojo::Type::Organization::Team' ],
	'teams/delete-in-org'                            => [ 'DELETE /orgs/{org}/teams/{team_slug}', undef ],
	'teams/delete-legacy'                            => [ 'DELETE /teams/{team_id}', undef ],
	'teams/remove-member-legacy'                     => [ 'DELETE /teams/{team_id}/members/{username}', undef ],
	'teams/remove-membership-for-user-in-org'        => [ 'DELETE /orgs/{org}/teams/{team_slug}/memberships/{username}', undef ],
	'teams/remove-membership-for-user-legacy'        => [ 'DELETE /teams/{team_id}/memberships/{username}', undef ],
	'teams/remove-repo-in-org'                       => [ 'DELETE /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}', undef ],
	'teams/remove-repo-legacy'                       => [ 'DELETE /teams/{team_id}/repos/{owner}/{repo}', undef ],
	'teams/update-in-org'                            => [ 'PATCH /orgs/{org}/teams/{team_slug}', 'Ghojo::Type::Organization::Team' ],
	'teams/update-legacy'                            => [ 'PATCH /teams/{team_id}', 'Ghojo::Type::Organization::Team' ],
	);

my %private_scopes = (
	'teams/check-permissions-for-repo-in-org' => [ 'repo', 'admin:org' ],
	);

my %accept = (
	'teams/check-permissions-for-repo-in-org' => [ 'application/vnd.github.v3.repository+json' ],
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

The table has all 32 operations whose C<operationId> starts with
C<teams/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 32, 'has 32 operations';
	is scalar( grep { ! m{\Ateams/} } @operations ), 0, 'every one is a teams operation';
	};

=item * implemented

Each implemented operation has its method and path, every key of a
full entry, what it returns, and a C<teams> doc link pinned to the API
version. None comes in pages, and each lists every placeholder in its
path as a required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/teams/\w+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Creating a team succeeds with a 201 and a JSON body. Updating a team
succeeds with a 200 or a 201, each with a JSON body. Adding or
updating a membership succeeds with a 200 and a JSON body. Adding a
member, giving a team a repository, and the deletions and removals
succeed with a 204 and no body.

=cut

subtest 'success' => sub {
	my %success = (
		'teams/add-member-legacy'                        => [ [ 204 ], [] ],
		'teams/add-or-update-membership-for-user-in-org' => [ [ 200 ], [ 'application/json' ] ],
		'teams/add-or-update-membership-for-user-legacy' => [ [ 200 ], [ 'application/json' ] ],
		'teams/add-or-update-repo-permissions-in-org'    => [ [ 204 ], [] ],
		'teams/add-or-update-repo-permissions-legacy'    => [ [ 204 ], [] ],
		'teams/create'                                   => [ [ 201 ], [ 'application/json' ] ],
		'teams/delete-in-org'                            => [ [ 204 ], [] ],
		'teams/delete-legacy'                            => [ [ 204 ], [] ],
		'teams/remove-member-legacy'                     => [ [ 204 ], [] ],
		'teams/remove-membership-for-user-in-org'        => [ [ 204 ], [] ],
		'teams/remove-membership-for-user-legacy'        => [ [ 204 ], [] ],
		'teams/remove-repo-in-org'                       => [ [ 204 ], [] ],
		'teams/remove-repo-legacy'                       => [ [ 204 ], [] ],
		'teams/update-in-org'                            => [ [ 200, 201 ], [ 'application/json' ] ],
		'teams/update-legacy'                            => [ [ 200, 201 ], [ 'application/json' ] ],
		);

	foreach my $id ( sort keys %implemented ) {
		my( $statuses, $media_types ) = $success{$id}->@*;
		my $endpoint = $class->endpoints->{$id};
		is_deeply $endpoint->{success}, $statuses, "$id success statuses";
		is_deeply $endpoint->{media_types}, { map { $_ => $media_types } $statuses->@* }, "$id media types";
		}
	};

=item * body parameters

Creating a team sends its settings in the body, and requires only
C<name>. Updating a team sends its settings in the body; the legacy
route requires C<name>, and the other requires nothing. Adding or
updating a membership can send a C<role>, and giving a team a
repository can send a C<permission>; neither is required. Adding a
member, and the deletions and removals, send no body.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'teams/add-or-update-membership-for-user-in-org' => [ qw(role) ],
		'teams/add-or-update-membership-for-user-legacy' => [ qw(role) ],
		'teams/add-or-update-repo-permissions-in-org'    => [ qw(permission) ],
		'teams/add-or-update-repo-permissions-legacy'    => [ qw(permission) ],
		'teams/create'                                   => [ qw(name description maintainers repo_names privacy notification_setting parent_team_id parent_team_slug) ],
		'teams/update-in-org'                            => [ qw(name description privacy notification_setting permission parent_team_id parent_team_slug) ],
		'teams/update-legacy'                            => [ qw(name description privacy notification_setting permission parent_team_id parent_team_slug) ],
		);

	my %required = (
		'teams/create'        => [ qw(name) ],
		'teams/update-legacy' => [ qw(name) ],
		);

	foreach my $id ( sort keys %implemented ) {
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@* ],
			$body{$id} // [],
			"$id body parameters";
		}

	foreach my $id ( sort keys %implemented ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply
			[ map { $_->{name} } grep { $_->{required} } @body ],
			$required{$id} // [],
			"$id required body parameters";
		}
	};

=item * scopes

GitHub names no scope for any implemented operation.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, [], "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a C<teams> doc link pinned to the API version, and it lists
each placeholder in its path as a required path parameter. Only
checking a team's permissions for a repository has C<private_scopes>
and C<accept>, which add those keys to the entry.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 17, 'has 17 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub', ( $private_scopes{$id} ? 'private_scopes' : () ), ( $accept{$id} ? 'accept' : () ) ], "$id has every key and stub";
		is_deeply $endpoint->{private_scopes}, $private_scopes{$id}, "$id private_scopes";
		is_deeply $endpoint->{accept}, $accept{$id}, "$id accept";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/teams/\w+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * yes-or-no checks

The three checks answer yes or no with their status, so a 404 is a
success. The two permission checks can also answer with a 200 holding
the repository.

=cut

subtest 'yes-or-no checks' => sub {
	my %success = (
		'teams/check-permissions-for-repo-in-org' => [ 200, 204, 404 ],
		'teams/check-permissions-for-repo-legacy' => [ 200, 204, 404 ],
		'teams/get-member-legacy'                 => [ 204, 404 ],
		);

	foreach my $id ( sort keys %success ) {
		my $endpoint = $class->endpoints->{$id};
		is $endpoint->{returns}, 'boolean', "$id returns a boolean";
		is_deeply $endpoint->{success}, $success{$id}, "$id success statuses";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Teams';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( teams_get_by_name => org => 'github', team_slug => 'justice-league' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing values

Creating a team, or updating one by its C<team_id>, without a C<name>
returns a L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing values' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( teams_create => org => $missing_org, description => 'no name' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( teams_update_legacy => team_id => 0, description => 'no name' )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, creating a team in an organization that doesn't exist,
and updating or deleting a team, adding or removing a member, or
giving or removing a repository in one, gets a 404, and changes
nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok
		->can_call_ok( 'teams_create' )
		->call_ok( teams_create => org => $missing_org, name => $missing_team )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'teams_delete_in_org' )
		->call_ok( teams_delete_in_org => org => $missing_org, team_slug => $missing_team )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'teams_remove_membership_for_user_in_org' )
		->call_ok( teams_remove_membership_for_user_in_org => org => $missing_org, team_slug => $missing_team, username => $missing_user )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'teams_remove_repo_in_org' )
		->call_ok( teams_remove_repo_in_org => org => $missing_org, team_slug => $missing_team, owner => 'briandfoy', repo => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'teams_add_or_update_membership_for_user_in_org' )
		->call_ok( teams_add_or_update_membership_for_user_in_org => org => $missing_org, team_slug => $missing_team, username => $missing_user, role => 'member' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'teams_add_or_update_repo_permissions_in_org' )
		->call_ok( teams_add_or_update_repo_permissions_in_org => org => $missing_org, team_slug => $missing_team, owner => 'briandfoy', repo => $missing_repo, permission => 'pull' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'teams_update_in_org' )
		->call_ok( teams_update_in_org => org => $missing_org, team_slug => $missing_team, description => 'ghojo test' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Teams>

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
