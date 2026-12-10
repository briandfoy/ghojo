package Ghojo::Type::Organization::ApiInsights::UserStats;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		actor_id
		actor_name
		actor_type
		integration_id
		last_rate_limited_timestamp
		last_request_timestamp
		oauth_application_id
		rate_limited_request_count
		total_request_count
		);
	}

sub _datetime_fields ( $class ) { qw(last_rate_limited_timestamp last_request_timestamp) }

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::ApiInsights::UserStats - one actor's API use for a user in an organization

=head1 SYNOPSIS

	use Ghojo::Type::Organization::ApiInsights::UserStats;

	my $stats = Ghojo::Type::Organization::ApiInsights::UserStats->new( {
		actor_type                 => 'oauth_app',
		actor_id                   => 954453,
		actor_name                 => 'GitHub Actions',
		oauth_application_id       => 1245,
		total_request_count        => 544665,
		rate_limited_request_count => 13,
		} );

	say $stats->actor_name;           # GitHub Actions
	say $stats->total_request_count;  # 544665

=head1 DESCRIPTION

This represents how much one actor, such as an app or a personal access
token, used an organization's API for a user during a period: how many
requests it made, how many GitHub rate limited, and when the last of
each happened.

GitHub sends a list of these from
C</orgs/{org}/insights/api/user-stats/{user_id}>, one for each actor
that made requests for the user.

It comes from these API schemas:

=over 4

=item * C<api-insights-user-stats>, which is a list of these

=back

=over 4

=item * new( HASH_REF )

Create new user stats from HASH_REF, one item of the list GitHub
sends. It warns about each key that is not a user stats field and
leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * actor_id

An integer. The actor's ID.

=item * actor_name

A string. The actor's name, such as C<GitHub Actions>.

=item * actor_type

A string. The kind of actor, such as C<oauth_app>.

=item * integration_id

An integer. The ID of the GitHub App behind the actor, or C<undef> if
there is none.

=item * last_rate_limited_timestamp

A L<Ghojo::Type::Value::DateTime>. When GitHub last rate limited a
request from the actor, or C<undef> if it never did in the period.

=item * last_request_timestamp

A L<Ghojo::Type::Value::DateTime>. When the actor last made a request.

=item * oauth_application_id

An integer. The ID of the OAuth app behind the actor, or C<undef> if
there is none.

=item * rate_limited_request_count

An integer. How many of the actor's requests GitHub rate limited in
the period.

=item * total_request_count

An integer. How many requests the actor made in the period.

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

=item * GitHub's OpenAPI description of the REST API, which defines the C<api-insights-user-stats> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
