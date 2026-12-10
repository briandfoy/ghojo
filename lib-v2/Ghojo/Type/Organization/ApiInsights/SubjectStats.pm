package Ghojo::Type::Organization::ApiInsights::SubjectStats;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		last_rate_limited_timestamp
		last_request_timestamp
		rate_limited_request_count
		subject_id
		subject_name
		subject_type
		total_request_count
		);
	}

sub _datetime_fields ( $class ) { qw(last_rate_limited_timestamp last_request_timestamp) }

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::ApiInsights::SubjectStats - one subject's API use in an organization

=head1 SYNOPSIS

	use Ghojo::Type::Organization::ApiInsights::SubjectStats;

	my $stats = Ghojo::Type::Organization::ApiInsights::SubjectStats->new( {
		subject_type               => 'installation',
		subject_id                 => 954453,
		subject_name               => 'GitHub Actions',
		total_request_count        => 544665,
		rate_limited_request_count => 13,
		} );

	say $stats->subject_name;         # GitHub Actions
	say $stats->total_request_count;  # 544665

=head1 DESCRIPTION

This represents how much one subject, such as an app installation or a
user, used an organization's API during a period: how many requests it
made, how many GitHub rate limited, and when the last of each happened.

GitHub sends a list of these from
C</orgs/{org}/insights/api/subject-stats>, one for each subject.

It comes from these API schemas:

=over 4

=item * C<api-insights-subject-stats>, which is a list of these

=back

=over 4

=item * new( HASH_REF )

Create new subject stats from HASH_REF, one item of the list GitHub
sends. It warns about each key that is not a subject stats field and
leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * last_rate_limited_timestamp

A L<Ghojo::Type::Value::DateTime>. When GitHub last rate limited a
request from the subject, or C<undef> if it never did in the period.

=item * last_request_timestamp

A L<Ghojo::Type::Value::DateTime>. When the subject last made a
request.

=item * rate_limited_request_count

An integer. How many of the subject's requests GitHub rate limited in
the period.

=item * subject_id

An integer. The subject's ID.

=item * subject_name

A string. The subject's name, such as C<GitHub Actions>.

=item * subject_type

A string. The kind of subject, such as C<installation>.

=item * total_request_count

An integer. How many requests the subject made in the period.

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

=item * GitHub's OpenAPI description of the REST API, which defines the C<api-insights-subject-stats> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
