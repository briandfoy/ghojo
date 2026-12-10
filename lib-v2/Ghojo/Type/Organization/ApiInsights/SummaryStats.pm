package Ghojo::Type::Organization::ApiInsights::SummaryStats;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		rate_limited_request_count
		total_request_count
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::ApiInsights::SummaryStats - a summary of API use in an organization

=head1 SYNOPSIS

	use Ghojo::Type::Organization::ApiInsights::SummaryStats;

	my $stats = Ghojo::Type::Organization::ApiInsights::SummaryStats->new( {
		total_request_count        => 34225,
		rate_limited_request_count => 23,
		} );

	say $stats->total_request_count;         # 34225
	say $stats->rate_limited_request_count;  # 23

=head1 DESCRIPTION

This represents how many API requests went to an organization during a
period, and how many of those GitHub rate limited. It covers the whole
organization, one user, or one actor, such as an app installation or a
personal access token.

GitHub sends it from C</orgs/{org}/insights/api/summary-stats>,
C</orgs/{org}/insights/api/summary-stats/users/{user_id}>, and
C</orgs/{org}/insights/api/summary-stats/{actor_type}/{actor_id}>.

It comes from these API schemas:

=over 4

=item * C<api-insights-summary-stats>

=back

=over 4

=item * new( HASH_REF )

Create new summary stats from HASH_REF, the summary as GitHub sends
it. It warns about each key that is not a summary stats field and
leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * rate_limited_request_count

An integer. How many of the requests GitHub rate limited in the period.

=item * total_request_count

An integer. How many requests there were in the period.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for API insights

L<https://docs.github.com/en/rest/orgs/api-insights?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<api-insights-summary-stats> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
