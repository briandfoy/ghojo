#!perl

=encoding utf8

=head1 NAME

rate_limit.t - test Ghojo::Plumbing::RateLimit

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::RateLimit>,
then fetch the rate limit from GitHub.

The tests that fetch contact GitHub. The unauthenticated ones always
run. The authenticated ones use the token from
L<Local::TestUtils/api_token>, and are TODO if there is no token. Asking for the rate limit doesn't count against it.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Ghojo;

my $class = 'Ghojo::Plumbing::RateLimit';

sub endpoints () {
	no strict 'refs';
	return \ "${class}::Endpoints"->%*;
	}

sub check_rate_limit ( $gh ) {
	my $result = $gh->rate_limit_get;
	ok( $result->is_success, 'rate_limit_get is a success' ) or return diag( "$result" );

	my $rate_limit = $result->objects->first;
	isa_ok( $rate_limit, 'Ghojo::Type::RateLimit' );

	foreach my $name ( qw(core search) ) {
		my $budget = $rate_limit->resources->{$name};
		isa_ok( $budget, 'Ghojo::Type::RateLimitResource', $name );
		is( $budget->name, $name, "$name knows its name" );
		ok( $budget->limit > 0, "$name has a limit" );
		ok( $budget->remaining <= $budget->limit, "$name remaining is at most the limit" );
		ok( $budget->reset > 0, "$name has a reset time" );
		}

	return $rate_limit;
	}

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
	is_deeply( [ sort keys endpoints()->%* ], [ 'rate-limit/get' ], 'has rate-limit/get' );
	};

=item * rate-limit/get

The C<rate-limit/get> entry has what GitHub's description says about
the operation.

=cut

subtest 'rate-limit/get' => sub {
	my $endpoint = endpoints()->{'rate-limit/get'};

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

=item * unauthenticated

C<new> starts without a token, and C<rate_limit_get> returns the rate
limit for this IP address, with C<core> and C<search> budgets.

=cut

subtest 'unauthenticated' => sub {
	my $gh = Ghojo->new;
	isa_ok( $gh, 'Ghojo' ) or return diag( "$gh" );

	my $rate_limit = check_rate_limit( $gh ) or return;
	diag( 'Unauthenticated core limit is ', $rate_limit->resources->{core}->limit );
	};

=item * random token

GitHub rejects a random token that looks like a classic personal access
token, so C<new> returns a false failure that needs auth.

=cut

subtest 'random token' => sub {
	my @chars = ( 'a' .. 'z', 'A' .. 'Z', 0 .. 9 );
	my $token = 'ghp_' . join '', map { $chars[ rand @chars ] } 1 .. 36;

	my $gh = Ghojo->new( { token => $token } );
	ok( ! $gh, 'is false' );
	ok( $gh->is_failure, 'is a failure' ) or return;

	my $error = $gh->errors->first;
	isa_ok( $error, 'Ghojo::Error::NeedsAuth' );
	is( $error->code, 401, 'code is 401' );
	diag( "GitHub says: $error" );
	};

=item * authenticated

C<new> starts with the token, and C<rate_limit_get> returns the rate
limit for the token's user, with C<core> and C<search> budgets and a
higher C<core> limit than without a token. Without a token, these tests
are TODO.

=cut

subtest 'authenticated' => sub {
	my $token = api_token();
	our $TODO;
	local $TODO = 'No API token' unless defined $token;
	ok( defined $token, 'has an API token' ) or return;

	my $gh = Ghojo->new( { token => $token } );
	isa_ok( $gh, 'Ghojo' ) or return diag( "$gh" );

	my $rate_limit = check_rate_limit( $gh ) or return;
	my $limit = $rate_limit->resources->{core}->limit;
	ok( $limit > 60, 'core limit is higher than without a token' );
	diag( "Authenticated core limit is $limit" ) if defined $token;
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
