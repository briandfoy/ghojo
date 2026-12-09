#!perl

=encoding utf8

=head1 NAME

rate_limit.t - test Ghojo::Plumbing::RateLimit

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::RateLimit>.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Plumbing::RateLimit';

=item * sanity

The module loads.

=cut

subtest 'sanity' => sub {
	use_ok( $class ) or BAIL_OUT( "$class did not compile" );
	};

=item * operations

The table has only the C<rate-limit/get> operation.

=cut

subtest 'operations' => sub {
	is_deeply( [ sort keys %Ghojo::Plumbing::RateLimit::Endpoints ], [ 'rate-limit/get' ], 'has rate-limit/get' );
	};

=item * rate-limit/get

The C<rate-limit/get> entry has what GitHub's description says about
the operation.

=cut

subtest 'rate-limit/get' => sub {
	my $endpoint = $Ghojo::Plumbing::RateLimit::Endpoints{'rate-limit/get'};

	my %expected = (
		method      => 'GET',
		path        => '/rate_limit',
		parameters  => [],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::RateLimit',
		scopes      => [],
		summary     => 'Get rate limit status for the authenticated user',
		docs        => 'https://docs.github.com/rest/rate-limit/rate-limit?apiVersion=2026-03-10#get-rate-limit-status-for-the-authenticated-user',
		);

	is_deeply( [ sort keys $endpoint->%* ], [ sort keys %expected ], 'has every key' );
	foreach my $key ( sort keys %expected ) {
		is_deeply( $endpoint->{$key}, $expected{$key}, $key );
		}
	};

done_testing();

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::RateLimit>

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
