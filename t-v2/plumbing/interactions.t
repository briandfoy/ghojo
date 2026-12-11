#!perl

=encoding utf8

=head1 NAME

interactions.t - test Ghojo::Plumbing::Interactions

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::Interactions>, then send the implemented operations
to an organization or repository that doesn't exist.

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

my $class = 'Ghojo::Plumbing::Interactions';

my $missing_owner = 'briandfoy';
my $missing_repo  = 'ghojo-no-such-repo';
my $missing_org   = 'ghojo-no-such-org';
my $missing_user  = 'ghojo-no-such-user';

my %implemented = (
	'interactions/remove-pull-request-bypass-list-for-repo'   => [ 'DELETE /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list', undef ],
	'interactions/remove-restrictions-for-authenticated-user' => [ 'DELETE /user/interaction-limits',                                    undef ],
	'interactions/remove-restrictions-for-org'                => [ 'DELETE /orgs/{org}/interaction-limits',                              undef ],
	'interactions/remove-restrictions-for-repo'               => [ 'DELETE /repos/{owner}/{repo}/interaction-limits',                    undef ],
	'interactions/set-pull-request-bypass-list-for-repo'      => [ 'PUT /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list',    undef ],
	'interactions/set-restrictions-for-authenticated-user'    => [ 'PUT /user/interaction-limits',                                       'Ghojo::Type::InteractionLimit' ],
	'interactions/set-restrictions-for-org'                   => [ 'PUT /orgs/{org}/interaction-limits',                                 'Ghojo::Type::InteractionLimit' ],
	'interactions/set-restrictions-for-repo'                  => [ 'PUT /repos/{owner}/{repo}/interaction-limits',                       'Ghojo::Type::InteractionLimit' ],
	'interactions/update-pull-request-creation-cap-for-org'   => [ 'PATCH /orgs/{org}/interaction-limits/pulls/creation-cap',            'Ghojo::Type::Interactions::PullRequestCreationCap' ],
	'interactions/update-pull-request-creation-cap-for-repo'  => [ 'PATCH /repos/{owner}/{repo}/interaction-limits/pulls/creation-cap',  'Ghojo::Type::Interactions::PullRequestCreationCap' ],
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

The table has all 16 operations whose C<operationId> starts with
C<interactions/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 16, 'has 16 operations';
	is scalar( grep { ! m{\Ainteractions/} } @operations ), 0, 'every one is an interactions operation';
	};

=item * implemented

Each implemented operation has its method and path, every key of a
full entry, what it returns, and an C<interactions> doc link pinned to
the API version. It doesn't come in pages, and it lists each
placeholder in its path as a required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/interactions/\w+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Setting interaction restrictions and updating a pull request creation
cap succeed with a 200 and a JSON body. Every other implemented
operation succeeds with a 204 and no body.

=cut

subtest 'success' => sub {
	my %json = map { $_ => 1 } qw(
		interactions/set-restrictions-for-authenticated-user
		interactions/set-restrictions-for-org
		interactions/set-restrictions-for-repo
		interactions/update-pull-request-creation-cap-for-org
		interactions/update-pull-request-creation-cap-for-repo
		);

	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		if( $json{$id} ) {
			is_deeply $endpoint->{success}, [ 200 ], "$id success statuses";
			is_deeply $endpoint->{media_types}, { 200 => [ 'application/json' ] }, "$id media types";
			}
		else {
			is_deeply $endpoint->{success}, [ 204 ], "$id success statuses";
			is_deeply $endpoint->{media_types}, { 204 => [] }, "$id media types";
			}
		}
	};

=item * body parameters

Adding or removing users on the bypass list requires C<users> in the
body. Setting interaction restrictions requires C<limit> and takes an
optional C<expiry>. Updating a pull request creation cap requires
C<enabled> and takes an optional C<max_open_pull_requests> and
C<include_drafts>. The other implemented operations send no body.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'interactions/remove-pull-request-bypass-list-for-repo'  => [ qw(users) ],
		'interactions/set-pull-request-bypass-list-for-repo'     => [ qw(users) ],
		'interactions/set-restrictions-for-authenticated-user'   => [ qw(limit expiry) ],
		'interactions/set-restrictions-for-org'                  => [ qw(limit expiry) ],
		'interactions/set-restrictions-for-repo'                 => [ qw(limit expiry) ],
		'interactions/update-pull-request-creation-cap-for-org'  => [ qw(enabled max_open_pull_requests include_drafts) ],
		'interactions/update-pull-request-creation-cap-for-repo' => [ qw(enabled max_open_pull_requests include_drafts) ],
		);

	my %required = (
		'interactions/remove-pull-request-bypass-list-for-repo'  => [ qw(users) ],
		'interactions/set-pull-request-bypass-list-for-repo'     => [ qw(users) ],
		'interactions/set-restrictions-for-authenticated-user'   => [ qw(limit) ],
		'interactions/set-restrictions-for-org'                  => [ qw(limit) ],
		'interactions/set-restrictions-for-repo'                 => [ qw(limit) ],
		'interactions/update-pull-request-creation-cap-for-org'  => [ qw(enabled) ],
		'interactions/update-pull-request-creation-cap-for-repo' => [ qw(enabled) ],
		);

	foreach my $id ( sort keys %implemented ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id} // [], "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $required{$id} // [], "$id required body parameters";
		}
	};

=item * scopes

GitHub names no scope for any implemented operation, so none lists one.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, [], "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, an C<interactions> doc link pinned to the API version, and it
lists each placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 6, 'has 6 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/interactions/\w+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * token user restrictions

Getting the token user's interaction restrictions can answer 204 with
no body when there are none, so 204 is a success too.

=cut

subtest 'token user restrictions' => sub {
	my $endpoint = $class->endpoints->{'interactions/get-restrictions-for-authenticated-user'};
	is $endpoint->{returns}, 'Ghojo::Type::InteractionLimit', 'returns an interaction limit';
	is_deeply $endpoint->{success}, [ 200, 204 ], 'success statuses';
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Interactions';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( interactions_get_restrictions_for_repo => owner => 'briandfoy', repo => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing values

Adding or removing users on the bypass list without C<users>,
setting interaction restrictions without C<limit>, or updating a pull
request creation cap without C<enabled>, returns a
L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing values' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( interactions_remove_pull_request_bypass_list_for_repo => owner => $missing_owner, repo => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( interactions_set_pull_request_bypass_list_for_repo => owner => $missing_owner, repo => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( interactions_set_restrictions_for_authenticated_user => expiry => 'one_day' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( interactions_set_restrictions_for_org => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( interactions_set_restrictions_for_repo => owner => $missing_owner, repo => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( interactions_update_pull_request_creation_cap_for_org => org => $missing_org, max_open_pull_requests => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( interactions_update_pull_request_creation_cap_for_repo => owner => $missing_owner, repo => $missing_repo, max_open_pull_requests => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, removing or setting the restrictions or bypass list
users of a repository that doesn't exist, removing or setting the
restrictions of an organization that doesn't exist, or updating the
pull request creation cap of either, gets a 404, and changes nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'interactions_remove_pull_request_bypass_list_for_repo' )
		->call_ok( interactions_remove_pull_request_bypass_list_for_repo => owner => $missing_owner, repo => $missing_repo, users => [ $missing_user ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'interactions_remove_restrictions_for_org' )
		->call_ok( interactions_remove_restrictions_for_org => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'interactions_remove_restrictions_for_repo' )
		->call_ok( interactions_remove_restrictions_for_repo => owner => $missing_owner, repo => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'interactions_set_pull_request_bypass_list_for_repo' )
		->call_ok( interactions_set_pull_request_bypass_list_for_repo => owner => $missing_owner, repo => $missing_repo, users => [ $missing_user ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'interactions_set_restrictions_for_org' )
		->call_ok( interactions_set_restrictions_for_org => org => $missing_org, limit => 'collaborators_only' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'interactions_set_restrictions_for_repo' )
		->call_ok( interactions_set_restrictions_for_repo => owner => $missing_owner, repo => $missing_repo, limit => 'collaborators_only' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'interactions_update_pull_request_creation_cap_for_org' )
		->call_ok( interactions_update_pull_request_creation_cap_for_org => org => $missing_org, enabled => false )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'interactions_update_pull_request_creation_cap_for_repo' )
		->call_ok( interactions_update_pull_request_creation_cap_for_repo => owner => $missing_owner, repo => $missing_repo, enabled => false )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Interactions>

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
