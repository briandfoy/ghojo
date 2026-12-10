package Ghojo::Type::Organization::ApiInsights::TimeStats;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		rate_limited_request_count
		timestamp
		total_request_count
		);
	}

sub _datetime_fields ( $class ) { qw(timestamp) }

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::ApiInsights::TimeStats - API use in an organization during one slice of time

=head1 SYNOPSIS

	use Ghojo::Type::Organization::ApiInsights::TimeStats;

	my $stats = Ghojo::Type::Organization::ApiInsights::TimeStats->new( {
		timestamp                  => '2024-09-11T15:00:00Z',
		total_request_count        => 34225,
		rate_limited_request_count => 0,
		} );

	say $stats->timestamp->as_utc_string;  # 2024-09-11T15:00:00Z
	say $stats->total_request_count;       # 34225

=head1 DESCRIPTION

This represents how many API requests went to an organization during
one slice of time, such as five minutes or an hour, and how many of
those GitHub rate limited. It covers the whole organization, one user,
or one actor, such as an app installation or a personal access token.

GitHub sends a list of these, one for each slice in the period, from
C</orgs/{org}/insights/api/time-stats>,
C</orgs/{org}/insights/api/time-stats/users/{user_id}>, and
C</orgs/{org}/insights/api/time-stats/{actor_type}/{actor_id}>.

It comes from these API schemas:

=over 4

=item * C<api-insights-time-stats>, which is a list of these

=back

=over 4

=item * new( HASH_REF )

Create new time stats from HASH_REF, one item of the list GitHub
sends. It warns about each key that is not a time stats field and
leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * rate_limited_request_count

An integer. How many of the requests GitHub rate limited in the slice.

=item * timestamp

A L<Ghojo::Type::Value::DateTime>. When the slice starts.

=item * total_request_count

An integer. How many requests there were in the slice.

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

=item * GitHub's OpenAPI description of the REST API, which defines the C<api-insights-time-stats> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
