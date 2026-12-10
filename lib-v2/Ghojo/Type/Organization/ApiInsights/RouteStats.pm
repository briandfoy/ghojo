package Ghojo::Type::Organization::ApiInsights::RouteStats;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		api_route
		http_method
		last_rate_limited_timestamp
		last_request_timestamp
		rate_limited_request_count
		total_request_count
		);
	}

sub _datetime_fields ( $class ) { qw(last_rate_limited_timestamp last_request_timestamp) }

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::ApiInsights::RouteStats - an actor's API use of one route

=head1 SYNOPSIS

	use Ghojo::Type::Organization::ApiInsights::RouteStats;

	my $stats = Ghojo::Type::Organization::ApiInsights::RouteStats->new( {
		http_method                => 'GET',
		api_route                  => '/repositories/:repository_id',
		total_request_count        => 544665,
		rate_limited_request_count => 13,
		} );

	say $stats->api_route;            # /repositories/:repository_id
	say $stats->total_request_count;  # 544665

=head1 DESCRIPTION

This represents how much one actor, such as an app installation or a
personal access token, used one API route in an organization during a
period: how many requests it made, how many GitHub rate limited, and
when the last of each happened.

GitHub sends a list of these from
C</orgs/{org}/insights/api/route-stats/{actor_type}/{actor_id}>, one
for each route the actor used.

It comes from these API schemas:

=over 4

=item * C<api-insights-route-stats>, which is a list of these

=back

=over 4

=item * new( HASH_REF )

Create new route stats from HASH_REF, one item of the list GitHub
sends. It warns about each key that is not a route stats field and
leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * api_route

A string. The route template of the API path, such as
C</repositories/:repository_id>.

=item * http_method

A string. The HTTP method, such as C<GET>.

=item * last_rate_limited_timestamp

A L<Ghojo::Type::Value::DateTime>. When GitHub last rate limited a
request to the route, or C<undef> if it never did in the period.

=item * last_request_timestamp

A L<Ghojo::Type::Value::DateTime>. When the actor last made a request
to the route.

=item * rate_limited_request_count

An integer. How many of the requests GitHub rate limited in the period.

=item * total_request_count

An integer. How many requests the actor made to the route in the
period.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for API insights

L<https://docs.github.com/en/rest/orgs/api-insights?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<api-insights-route-stats> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
