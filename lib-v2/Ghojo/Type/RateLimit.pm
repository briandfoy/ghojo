package Ghojo::Type::RateLimit;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{rate} = $class->new( $data{rate} )
		if defined $data{rate};

	$data{resources} = { map { $_ => $class->new( $data{resources}{$_} ) } keys $data{resources}->%* }
		if defined $data{resources};

	$class->SUPER::new( \%data );
	}

sub _accepts ( $class ) {
	qw(
		limit
		rate
		remaining
		reset
		resources
		used
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::RateLimit - the rate-limit status of every budget

=head1 SYNOPSIS

	use Ghojo::Type::RateLimit;

	my $overview = Ghojo::Type::RateLimit->new( {
		resources => {
			core   => { limit => 5000, used => 1,  remaining => 4999, reset => 1691591363 },
			search => { limit => 30,   used => 12, remaining => 18,   reset => 1691591091 },
			},
		} );

	my $core = $overview->resources->{core};
	say $core->remaining, ' of ', $core->limit;  # 4999 of 5000
	say 'Resets at ', scalar localtime $core->reset;

=head1 DESCRIPTION

GitHub limits how many requests you can make in a period of time, and
it keeps separate budgets for different kinds of requests, such as the
core REST API, search, and GraphQL. Requests as a user share that
user's budgets, whichever credentials they use, and requests without
authentication share the budgets of their IP address.

This type holds two shapes. The overview from the C</rate_limit>
endpoint has C<resources>, which has a budget for each kind of request.
Each budget has C<limit>, C<used>, C<remaining>, and C<reset>. The
overview and each budget are L<Ghojo::Type::RateLimit> objects.
Checking the overview does not use up any of the budgets.

It comes from these API schemas:

=over 4

=item * C<rate-limit-overview>

=item * C<rate-limit>

=back

=over 4

=item * new( HASH_REF )

Create a new rate limit from HASH_REF, an overview or a single budget
as GitHub sends it. It warns about each key that is not a rate-limit
field and leaves it out.

In an overview, C<rate> and each budget in C<resources> come back as
L<Ghojo::Type::RateLimit> objects. A field that is C<undef> stays
C<undef>. HASH_REF itself is not changed.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * limit

An integer. The most requests the budget allows in its period. Only in
a budget.

=item * rate

A L<Ghojo::Type::RateLimit>. The same budget as C<core> in
C<resources>. GitHub still sends it but has deprecated it, and the
current schema leaves it out, so use C<core> instead. Only in an
overview.

=item * remaining

An integer. How many requests are left in the budget for this period.
Only in a budget.

=item * reset

An integer. The time, in epoch seconds, when the budget's period ends
and C<remaining> goes back up to C<limit>. Only in a budget.

=item * resources

A hash reference of budget names to L<Ghojo::Type::RateLimit> objects.
It always has C<core> and C<search>, and it may have others, such as
C<graphql>, C<code_search>, C<integration_manifest>, C<source_import>,
C<actions_runner_registration>, C<scim>, C<dependency_snapshots>,
C<dependency_sbom>, C<code_scanning_autofix>, and
C<copilot_usage_records>. Only in an overview.

=item * used

An integer. How many requests the budget has used in this period. Only
in a budget.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::RateLimit>

=back

=head1 SEE ALSO

=over 4

=item * Rate limits for the REST API

L<https://docs.github.com/en/rest/using-the-rest-api/rate-limits-for-the-rest-api>

=item * The REST endpoint for rate limits

L<https://docs.github.com/en/rest/rate-limit/rate-limit>

=item * GitHub's OpenAPI description of the REST API, which defines the C<rate-limit> and C<rate-limit-overview> schemas in F<descriptions/api.github.com/api.github.com.json>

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
