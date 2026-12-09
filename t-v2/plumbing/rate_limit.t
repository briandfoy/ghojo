#!perl

=encoding utf8

=head1 NAME

rate_limit.t - test Ghojo::Plumbing::RateLimit

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::RateLimit>,
then fetch the rate limit from GitHub.

The tests that fetch contact GitHub. The unauthenticated ones always
run. The authenticated ones use the token from
L<Local::TestUtils/api_token>, and fail if there is no token. Asking for the rate limit doesn't count against it.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::RateLimit';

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

The table has only the C<rate-limit/get> operation.

=cut

subtest 'operations' => sub {
	my $endpoints = $class->endpoints;
	is scalar keys $endpoints->%*, 1, 'has one operation';
	ok exists $endpoints->{'rate-limit/get'}, 'has rate-limit/get';
	};

=item * rate-limit/get

The C<rate-limit/get> entry is C<GET /rate_limit> with no parameters,
has every key of a full entry, returns a L<Ghojo::Type::RateLimit>,
succeeds with a 200, and has a doc link pinned to the API version.

=cut

subtest 'rate-limit/get' => sub {
	my $endpoint = $class->endpoints->{'rate-limit/get'};

	is "$endpoint->{method} $endpoint->{path}", 'GET /rate_limit', 'method and path';
	is_deeply
		[ sort keys $endpoint->%* ],
		[ qw(docs list_key media_types method pages parameters path returns scopes success summary) ],
		'has every key';
	is_deeply $endpoint->{parameters}, [], 'no parameters';
	is $endpoint->{returns}, 'Ghojo::Type::RateLimit', 'returns a rate limit';
	ok scalar( grep { $_ == 200 } $endpoint->{success}->@* ), 'succeeds with 200';
	like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/rate-limit/\S+\?apiVersion=2026-03-10#}, 'docs';
	};

=item * unauthenticated

C<new> starts without a token, and C<rate_limit_get> returns the rate
limit for this IP address, with C<core> and C<search> budgets.

=cut

subtest 'unauthenticated' => sub {
	Local::Test::Ghojo->new->ghojo_ok->rate_limit_ok;
	};

=item * random token

GitHub rejects a random token that looks like a classic personal access
token, so C<new> returns a false failure that needs auth.

=cut

subtest 'random token' => sub {
	my @chars = ( 'a' .. 'z', 'A' .. 'Z', 0 .. 9 );
	my $token = 'ghp_' . join '', map { $chars[ rand @chars ] } 1 .. 36;

	my $gh = Local::Test::Ghojo->new( { token => $token } )
		->failure_ok
		->http_status_is( 401 );

	ok ! $gh->ghojo, 'new is false';
	isa_ok $_, 'Ghojo::Error::NeedsAuth' foreach $gh->errors;
	};

=item * authenticated

C<new> starts with the token, and C<rate_limit_get> returns the rate
limit for the token's user, with C<core> and C<search> budgets and a
higher C<core> limit than without a token.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	my $gh = Local::Test::Ghojo->new( { token => $token } )->ghojo_ok->rate_limit_ok;
	ok $_->resources->{core}->limit > 60, 'core limit is higher than without a token' foreach $gh->objects;
	};

done_testing;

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
