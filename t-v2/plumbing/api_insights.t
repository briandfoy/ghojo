#!perl

=encoding utf8

=head1 NAME

api_insights.t - test Ghojo::Plumbing::ApiInsights

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::ApiInsights>,
then fetch API insights from GitHub.

The tests that fetch need a token from an administrator of the
test organization in C<$org>. There is no test organization yet, so
C<$org> is undefined and those tests skip; set it to an organization
the token's user administers to run them. They use the token from
L<Local::TestUtils/api_token>, and fail if there is no token. They ask
about the day before the test runs.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Mojo::Date;

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::ApiInsights';
my $org   = undef;
my $since = Mojo::Date->new( time - 24 * 60 * 60 )->to_datetime;

my %implemented = (
	'api-insights/get-route-stats-by-actor'   => [ 'GET /orgs/{org}/insights/api/route-stats/{actor_type}/{actor_id}',   'RouteStats'   ],
	'api-insights/get-subject-stats'          => [ 'GET /orgs/{org}/insights/api/subject-stats',                         'SubjectStats' ],
	'api-insights/get-summary-stats'          => [ 'GET /orgs/{org}/insights/api/summary-stats',                         'SummaryStats' ],
	'api-insights/get-summary-stats-by-actor' => [ 'GET /orgs/{org}/insights/api/summary-stats/{actor_type}/{actor_id}', 'SummaryStats' ],
	'api-insights/get-summary-stats-by-user'  => [ 'GET /orgs/{org}/insights/api/summary-stats/users/{user_id}',         'SummaryStats' ],
	'api-insights/get-time-stats'             => [ 'GET /orgs/{org}/insights/api/time-stats',                            'TimeStats'    ],
	'api-insights/get-time-stats-by-actor'    => [ 'GET /orgs/{org}/insights/api/time-stats/{actor_type}/{actor_id}',    'TimeStats'    ],
	'api-insights/get-time-stats-by-user'     => [ 'GET /orgs/{org}/insights/api/time-stats/users/{user_id}',            'TimeStats'    ],
	'api-insights/get-user-stats'             => [ 'GET /orgs/{org}/insights/api/user-stats/{user_id}',                  'UserStats'    ],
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

The table has all 9 operations whose C<operationId> starts with
C<api-insights/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 9, 'has 9 operations';
	is scalar( grep { ! m{\Aapi-insights/} } @operations ), 0, 'every one is an api-insights operation';
	};

=item * implemented

Each operation has its method and path, every key of a full entry, and
an C<api-insights> doc link pinned to the API version. It returns its
C<Ghojo::Type::Organization::ApiInsights> type, succeeds with a 200,
needs no scopes, takes a required C<min_timestamp> query parameter,
and lists each placeholder in its path as a required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		my( $method_path, $type ) = $implemented{$id}->@*;
		my $returns = "Ghojo::Type::Organization::ApiInsights::$type";

		is "$endpoint->{method} $endpoint->{path}", $method_path, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns $returns";
		ok scalar( grep { $_ == 200 } $endpoint->{success}->@* ), "$id succeeds with 200";
		is_deeply $endpoint->{scopes}, [], "$id needs no scopes";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/orgs/api-insights\?apiVersion=2026-03-10#}, "$id docs";

		my( $min ) = grep { $_->{name} eq 'min_timestamp' } $endpoint->{parameters}->@*;
		ok $min->{in} eq 'query' && $min->{required}, "$id requires the min_timestamp query parameter";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * pages

Only C<api-insights/get-route-stats-by-actor>,
C<api-insights/get-subject-stats>, and C<api-insights/get-user-stats>
come in pages. GitHub sends each as a plain list, so none has a list
key.

=cut

subtest 'pages' => sub {
	my %paged = map { $_ => 1 } qw(
		api-insights/get-route-stats-by-actor
		api-insights/get-subject-stats
		api-insights/get-user-stats
		);

	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		if( $paged{$id} ) {
			ok $endpoint->{pages}, "$id has pages";
			}
		else {
			ok ! $endpoint->{pages}, "$id has no pages";
			}
		ok ! defined $endpoint->{list_key}, "$id has no list key";
		}
	};

=item * sort

The three operations that come in pages take an optional C<sort> query
parameter whose type is C<array>, so several fields go in the query
string as repeated C<sort> keys. No other operation takes C<sort>.

=cut

subtest 'sort' => sub {
	my %sorted = map { $_ => 1 } qw(
		api-insights/get-route-stats-by-actor
		api-insights/get-subject-stats
		api-insights/get-user-stats
		);

	foreach my $id ( sort keys %implemented ) {
		my( $sort ) = grep { $_->{name} eq 'sort' } $class->endpoints->{$id}{parameters}->@*;
		unless( $sorted{$id} ) {
			ok ! defined $sort, "$id takes no sort";
			next;
			}
		ok defined $sort, "$id takes sort" or next;
		is $sort->{in},   'query', "$id sort is a query parameter";
		is $sort->{type}, 'array', "$id sort is an array";
		ok ! $sort->{required},    "$id sort is optional";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::ApiInsights';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}
	};

=item * get summary stats

With the token, Ghojo gets the summary of the test organization's API
use, and the summary of the authenticated user's API use in it.

=cut

subtest 'get summary stats' => sub {
	plan skip_all => 'there is no test organization yet' unless defined $org;

	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	my $user_id;
	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'api_insights_get_summary_stats' )
		->call_ok( api_insights_get_summary_stats => org => $org, min_timestamp => $since )
		->success_isa_ok( 'Ghojo::Type::Organization::ApiInsights::SummaryStats' )
		->interstitial( sub ( $ghojo, $result ) {
			my $stats = $result->objects->first;
			defined $stats->total_request_count and defined $stats->rate_limited_request_count;
			}, 'got the counts' )

		->call_ok( 'users_get_authenticated' )
		->success_isa_ok( 'Ghojo::Type::User' )
		->interstitial( sub ( $ghojo, $result ) {
			$user_id = $result->objects->first->id;
			}, 'got the user id' )

		->can_call_ok( 'api_insights_get_summary_stats_by_user' )
		->call_ok( api_insights_get_summary_stats_by_user => org => $org, user_id => $user_id, min_timestamp => $since )
		->success_isa_ok( 'Ghojo::Type::Organization::ApiInsights::SummaryStats' );
	};

=item * get stats for an actor

With the token, Ghojo gets the authenticated user's stats in
the test organization, which name the actors that made requests, then
gets the summary, route stats and time stats for the first of those
actors. If the user made no requests in the organization since the day
before, there is no actor and the test skips.

=cut

subtest 'get stats for an actor' => sub {
	plan skip_all => 'there is no test organization yet' unless defined $org;

	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	my $ghojo = Local::Test::Ghojo->new( { token => $token } )->ghojo;
	my $user  = $ghojo->users_get_authenticated->objects->first;
	my $stats = defined $user
		? $ghojo->api_insights_get_user_stats( org => $org, user_id => $user->id, min_timestamp => $since )->objects->first
		: undef;
	plan skip_all => "the token user made no requests in $org since $since" unless defined $stats;

	my( $actor_type, $actor_id ) = ( $stats->actor_type, $stats->actor_id );

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'api_insights_get_user_stats' )
		->call_ok( api_insights_get_user_stats => org => $org, user_id => $user->id, min_timestamp => $since )
		->success_isa_ok( 'Ghojo::Type::Organization::ApiInsights::UserStats' )

		->can_call_ok( 'api_insights_get_summary_stats_by_actor' )
		->call_ok( api_insights_get_summary_stats_by_actor => org => $org, actor_type => $actor_type, actor_id => $actor_id, min_timestamp => $since )
		->success_isa_ok( 'Ghojo::Type::Organization::ApiInsights::SummaryStats' )

		->can_call_ok( 'api_insights_get_route_stats_by_actor' )
		->call_ok( api_insights_get_route_stats_by_actor => org => $org, actor_type => $actor_type, actor_id => $actor_id, min_timestamp => $since )
		->success_isa_ok( 'Ghojo::Type::Organization::ApiInsights::RouteStats' )

		->can_call_ok( 'api_insights_get_time_stats_by_actor' )
		->call_ok( api_insights_get_time_stats_by_actor => org => $org, actor_type => $actor_type, actor_id => $actor_id, min_timestamp => $since, timestamp_increment => '1h' )
		->success_isa_ok( 'Ghojo::Type::Organization::ApiInsights::TimeStats' );
	};

=item * get lists of stats

With the token, Ghojo gets the test organization's stats by subject,
and its API use by the hour for the whole organization and for the
authenticated user. The stats by subject can be an empty list, so
that check only needs a success.

=cut

subtest 'get lists of stats' => sub {
	plan skip_all => 'there is no test organization yet' unless defined $org;

	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	my $user_id;
	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'api_insights_get_subject_stats' )
		->call_ok( api_insights_get_subject_stats => org => $org, min_timestamp => $since )
		->success_ok

		->can_call_ok( 'api_insights_get_time_stats' )
		->call_ok( api_insights_get_time_stats => org => $org, min_timestamp => $since, timestamp_increment => '1h' )
		->success_isa_ok( 'Ghojo::Type::Organization::ApiInsights::TimeStats' )

		->call_ok( 'users_get_authenticated' )
		->interstitial( sub ( $ghojo, $result ) {
			$user_id = $result->objects->first->id;
			}, 'got the user id' )

		->can_call_ok( 'api_insights_get_time_stats_by_user' )
		->call_ok( api_insights_get_time_stats_by_user => org => $org, user_id => $user_id, min_timestamp => $since, timestamp_increment => '1h' )
		->success_isa_ok( 'Ghojo::Type::Organization::ApiInsights::TimeStats' );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::ApiInsights>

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
