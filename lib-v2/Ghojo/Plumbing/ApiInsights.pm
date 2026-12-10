package Ghojo::Plumbing::ApiInsights;
use v5.40;

my %Endpoints = (
	'api-insights/get-route-stats-by-actor' => {
		method      => 'GET',
		path        => '/orgs/{org}/insights/api/route-stats/{actor_type}/{actor_id}',
		parameters  => [
			{ name => 'org',                 in => 'path',  type => 'string',  required => true  },
			{ name => 'actor_type',          in => 'path',  type => 'string',  required => true  },
			{ name => 'actor_id',            in => 'path',  type => 'integer', required => true  },
			{ name => 'min_timestamp',       in => 'query', type => 'string',  required => true  },
			{ name => 'max_timestamp',       in => 'query', type => 'string',  required => false },
			{ name => 'page',                in => 'query', type => 'integer', required => false },
			{ name => 'per_page',            in => 'query', type => 'integer', required => false },
			{ name => 'direction',           in => 'query', type => 'string',  required => false },
			{ name => 'sort',                in => 'query', type => 'array',   required => false },
			{ name => 'api_route_substring', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::ApiInsights::RouteStats',
		scopes      => [],
		summary     => 'Get route stats by actor',
		docs        => 'https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-route-stats-by-actor',
		},
	'api-insights/get-subject-stats' => {
		method      => 'GET',
		path        => '/orgs/{org}/insights/api/subject-stats',
		parameters  => [
			{ name => 'org',                    in => 'path',  type => 'string',  required => true  },
			{ name => 'min_timestamp',          in => 'query', type => 'string',  required => true  },
			{ name => 'max_timestamp',          in => 'query', type => 'string',  required => false },
			{ name => 'page',                   in => 'query', type => 'integer', required => false },
			{ name => 'per_page',               in => 'query', type => 'integer', required => false },
			{ name => 'direction',              in => 'query', type => 'string',  required => false },
			{ name => 'sort',                   in => 'query', type => 'array',   required => false },
			{ name => 'subject_name_substring', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::ApiInsights::SubjectStats',
		scopes      => [],
		summary     => 'Get subject stats',
		docs        => 'https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-subject-stats',
		},
	'api-insights/get-summary-stats' => {
		method      => 'GET',
		path        => '/orgs/{org}/insights/api/summary-stats',
		parameters  => [
			{ name => 'org',           in => 'path',  type => 'string', required => true  },
			{ name => 'min_timestamp', in => 'query', type => 'string', required => true  },
			{ name => 'max_timestamp', in => 'query', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::ApiInsights::SummaryStats',
		scopes      => [],
		summary     => 'Get summary stats',
		docs        => 'https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-summary-stats',
		},
	'api-insights/get-summary-stats-by-actor' => {
		method      => 'GET',
		path        => '/orgs/{org}/insights/api/summary-stats/{actor_type}/{actor_id}',
		parameters  => [
			{ name => 'org',           in => 'path',  type => 'string',  required => true  },
			{ name => 'min_timestamp', in => 'query', type => 'string',  required => true  },
			{ name => 'max_timestamp', in => 'query', type => 'string',  required => false },
			{ name => 'actor_type',    in => 'path',  type => 'string',  required => true  },
			{ name => 'actor_id',      in => 'path',  type => 'integer', required => true  },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::ApiInsights::SummaryStats',
		scopes      => [],
		summary     => 'Get summary stats by actor',
		docs        => 'https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-summary-stats-by-actor',
		},
	'api-insights/get-summary-stats-by-user' => {
		method      => 'GET',
		path        => '/orgs/{org}/insights/api/summary-stats/users/{user_id}',
		parameters  => [
			{ name => 'org',           in => 'path',  type => 'string', required => true  },
			{ name => 'user_id',       in => 'path',  type => 'string', required => true  },
			{ name => 'min_timestamp', in => 'query', type => 'string', required => true  },
			{ name => 'max_timestamp', in => 'query', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::ApiInsights::SummaryStats',
		scopes      => [],
		summary     => 'Get summary stats by user',
		docs        => 'https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-summary-stats-by-user',
		},
	'api-insights/get-time-stats' => {
		method      => 'GET',
		path        => '/orgs/{org}/insights/api/time-stats',
		parameters  => [
			{ name => 'org',                 in => 'path',  type => 'string', required => true  },
			{ name => 'min_timestamp',       in => 'query', type => 'string', required => true  },
			{ name => 'max_timestamp',       in => 'query', type => 'string', required => false },
			{ name => 'timestamp_increment', in => 'query', type => 'string', required => true  },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::ApiInsights::TimeStats',
		scopes      => [],
		summary     => 'Get time stats',
		docs        => 'https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-time-stats',
		},
	'api-insights/get-time-stats-by-actor' => {
		method      => 'GET',
		path        => '/orgs/{org}/insights/api/time-stats/{actor_type}/{actor_id}',
		parameters  => [
			{ name => 'org',                 in => 'path',  type => 'string',  required => true  },
			{ name => 'actor_type',          in => 'path',  type => 'string',  required => true  },
			{ name => 'actor_id',            in => 'path',  type => 'integer', required => true  },
			{ name => 'min_timestamp',       in => 'query', type => 'string',  required => true  },
			{ name => 'max_timestamp',       in => 'query', type => 'string',  required => false },
			{ name => 'timestamp_increment', in => 'query', type => 'string',  required => true  },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::ApiInsights::TimeStats',
		scopes      => [],
		summary     => 'Get time stats by actor',
		docs        => 'https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-time-stats-by-actor',
		},
	'api-insights/get-time-stats-by-user' => {
		method      => 'GET',
		path        => '/orgs/{org}/insights/api/time-stats/users/{user_id}',
		parameters  => [
			{ name => 'org',                 in => 'path',  type => 'string', required => true  },
			{ name => 'user_id',             in => 'path',  type => 'string', required => true  },
			{ name => 'min_timestamp',       in => 'query', type => 'string', required => true  },
			{ name => 'max_timestamp',       in => 'query', type => 'string', required => false },
			{ name => 'timestamp_increment', in => 'query', type => 'string', required => true  },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::ApiInsights::TimeStats',
		scopes      => [],
		summary     => 'Get time stats by user',
		docs        => 'https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-time-stats-by-user',
		},
	'api-insights/get-user-stats' => {
		method      => 'GET',
		path        => '/orgs/{org}/insights/api/user-stats/{user_id}',
		parameters  => [
			{ name => 'org',                  in => 'path',  type => 'string',  required => true  },
			{ name => 'user_id',              in => 'path',  type => 'string',  required => true  },
			{ name => 'min_timestamp',        in => 'query', type => 'string',  required => true  },
			{ name => 'max_timestamp',        in => 'query', type => 'string',  required => false },
			{ name => 'page',                 in => 'query', type => 'integer', required => false },
			{ name => 'per_page',             in => 'query', type => 'integer', required => false },
			{ name => 'direction',            in => 'query', type => 'string',  required => false },
			{ name => 'sort',                 in => 'query', type => 'array',   required => false },
			{ name => 'actor_name_substring', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::ApiInsights::UserStats',
		scopes      => [],
		summary     => 'Get user stats',
		docs        => 'https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-user-stats',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::ApiInsights - the API insights operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::ApiInsights;

	my $endpoint = Ghojo::Plumbing::ApiInsights->endpoints->{'api-insights/get-summary-stats'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /orgs/{org}/insights/api/summary-stats

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<api-insights/>. They report how an organization uses GitHub's API:
its requests by route, subject, user and actor, as a summary or over
time.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</orgs/{org}/insights/api/summary-stats>.

=item * parameters

An array reference of the operation's parameters. Each is a hash
reference with the parameter's C<name>, where it goes (C<in>), its
C<type>, and whether it is C<required>.

=item * success

An array reference of the HTTP statuses that mean the operation
worked.

=item * pages

True if the response is a list that comes in pages.

=item * list_key

For a list that GitHub wraps in an object, the key that holds the
list. Otherwise C<undef>.

=item * media_types

A hash reference whose keys are the HTTP statuses of a successful
response and whose values are array references of the media types a
response with that status can have. A status whose response has no
body has an empty array reference.

=item * returns

The L<Ghojo::Type> class of a successful response, C<boolean> for an
operation that answers yes or no with its status, or C<undef> for an
operation that sends no body.

=item * scopes

An array reference of the classic token scopes that every call of the
operation needs. The token needs every listed scope, not just one of
them. It is empty when GitHub names none.

=item * stub

True if Ghojo doesn't implement the operation yet. A stub has every
key a full entry has, and calling it returns a failure without sending
anything.

=item * summary

GitHub's one-line summary of the operation.

=item * docs

The URL of GitHub's documentation for the operation.

=back

=head2 Methods

=over 4

=item * endpoints

Returns the endpoint table, a hash reference of each C<operationId> to
its entry.

=cut

sub endpoints ( $class ) { \%Endpoints }

=back

=head2 Operations

=over 4

=item * api-insights/get-route-stats-by-actor

C<GET /orgs/{org}/insights/api/route-stats/{actor_type}/{actor_id}>.
Get route stats by actor. It takes a required C<min_timestamp> and the
optional C<max_timestamp>, C<direction>, C<sort>,
C<api_route_substring>, C<per_page> and C<page>, and returns a list of
L<Ghojo::Type::Organization::ApiInsights::RouteStats>, in pages.
C<sort> takes one field name, or several in an array reference, such as
C<< sort => [ 'total_request_count', 'last_request_timestamp' ] >>.

L<https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-route-stats-by-actor>

=item * api-insights/get-subject-stats

C<GET /orgs/{org}/insights/api/subject-stats>. Get subject stats. It
takes a required C<min_timestamp> and the optional C<max_timestamp>,
C<direction>, C<sort>, C<subject_name_substring>, C<per_page> and
C<page>, and returns a list of
L<Ghojo::Type::Organization::ApiInsights::SubjectStats>, in pages.
C<sort> takes one field name, or several in an array reference, such as
C<< sort => [ 'subject_name', 'total_request_count' ] >>.

L<https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-subject-stats>

=item * api-insights/get-summary-stats

C<GET /orgs/{org}/insights/api/summary-stats>. Get summary stats. It
takes a required C<min_timestamp> and an optional C<max_timestamp>, and
returns a L<Ghojo::Type::Organization::ApiInsights::SummaryStats>.

L<https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-summary-stats>

=item * api-insights/get-summary-stats-by-actor

C<GET /orgs/{org}/insights/api/summary-stats/{actor_type}/{actor_id}>.
Get summary stats by actor. It takes a required C<min_timestamp> and an
optional C<max_timestamp>, and returns a
L<Ghojo::Type::Organization::ApiInsights::SummaryStats>.

L<https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-summary-stats-by-actor>

=item * api-insights/get-summary-stats-by-user

C<GET /orgs/{org}/insights/api/summary-stats/users/{user_id}>. Get
summary stats by user. It takes a required C<min_timestamp> and an
optional C<max_timestamp>, and returns a
L<Ghojo::Type::Organization::ApiInsights::SummaryStats>.

L<https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-summary-stats-by-user>

=item * api-insights/get-time-stats

C<GET /orgs/{org}/insights/api/time-stats>. Get time stats. It takes
the required C<min_timestamp> and C<timestamp_increment> and an
optional C<max_timestamp>, and returns a list of
L<Ghojo::Type::Organization::ApiInsights::TimeStats>.

L<https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-time-stats>

=item * api-insights/get-time-stats-by-actor

C<GET /orgs/{org}/insights/api/time-stats/{actor_type}/{actor_id}>.
Get time stats by actor. It takes the required C<min_timestamp> and
C<timestamp_increment> and an optional C<max_timestamp>, and returns a
list of L<Ghojo::Type::Organization::ApiInsights::TimeStats>.

L<https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-time-stats-by-actor>

=item * api-insights/get-time-stats-by-user

C<GET /orgs/{org}/insights/api/time-stats/users/{user_id}>. Get time
stats by user. It takes the required C<min_timestamp> and
C<timestamp_increment> and an optional C<max_timestamp>, and returns a
list of L<Ghojo::Type::Organization::ApiInsights::TimeStats>.

L<https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-time-stats-by-user>

=item * api-insights/get-user-stats

C<GET /orgs/{org}/insights/api/user-stats/{user_id}>. Get user stats.
It takes a required C<min_timestamp> and the optional C<max_timestamp>,
C<direction>, C<sort>, C<actor_name_substring>, C<per_page> and
C<page>, and returns a list of
L<Ghojo::Type::Organization::ApiInsights::UserStats>, in pages.
C<sort> takes one field name, or several in an array reference, such as
C<< sort => [ 'total_request_count', 'last_request_timestamp' ] >>.

L<https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-user-stats>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<api-insights> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

L<https://github.com/github/rest-api-description>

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
