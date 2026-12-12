#!perl

=encoding utf8

=head1 NAME

errors.t - test how the engine handles GitHub's errors, with the mock

=head1 DESCRIPTION

These tests send each error scenario of the mock GitHub app through a
Ghojo call and check the error the engine makes of it, and its HTTP
status. They check what the engine does today.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::Mock::GitHub;

my $tester = Local::Mock::GitHub->tester;

sub first_error ( $result ) { $result->errors->first }

=item * sanity

The tester has a Ghojo object with the Shapes methods.

=cut

subtest 'sanity' => sub {
	$tester->ghojo_ok->can_call_ok( 'shapes_object' );
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * error classes

Each error scenario gives its error class, HTTP status and message.

=cut

subtest 'error classes' => sub {
	my @rows = (
		# scenario                   class           code  message
		[ 'mock-needs-auth',           'NeedsAuth',    401, 'Bad credentials' ],
		[ 'mock-rate-limited',         'RateLimited',  403, 'API rate limit exceeded' ],
		[ 'mock-secondary-rate-limit', 'RateLimited',  403, 'You have exceeded a secondary rate limit' ],
		[ 'mock-too-many-requests',    'RateLimited',  429, 'Too Many Requests' ],
		[ 'mock-429-bare',             'Unclassified', 429, 'Too Many Requests' ],
		[ 'mock-missing-scope',        'MissingScope', 403, 'Resource not accessible by personal access token (needs repo)' ],
		[ 'mock-not-found',            'NotFound',     404, 'Not Found' ],
		[ '404',                       'NotFound',     404, 'Not Found' ],
		# items 89 and 124: the 409's details aren't surfaced
		[ 'mock-conflict',             'Unclassified', 409, 'Conflict' ],
		[ 'mock-gone',                 'Unclassified', 410, 'Gone' ],
		[ 'mock-validation',           'Validation',   422, 'Validation Failed' ],
		[ 'mock-server-error',         'ServerError',  500, 'Server Error' ],
		[ 'mock-bad-gateway',          'ServerError',  502, 'Bad Gateway' ],
		[ 'mock-unavailable',          'ServerError',  503, 'Service Unavailable' ],
		[ 'mock-html-error',           'ServerError',  500, 'Internal Server Error' ],
		[ 'mock-nope',                 'Unclassified', 418, 'Unknown mock scenario <mock-nope>' ],
		);

	foreach my $row ( @rows ) {
		my( $scenario, $kind, $code, $message ) = $row->@*;
		$tester->call_ok( shapes_object => scenario => $scenario )
			->error_isa_ok( "Ghojo::Error::$kind", "$scenario is $kind" )
			->http_status_is( $code, "$scenario status is $code" )
			->subtest( "$scenario message" => sub ( $ghojo, $result ) {
				is first_error( $result )->message, $message, 'message';
				} );
		}
	};

=item * rate limited

The rate limits say when the next request is allowed: at the reset
time, or after C<Retry-After>.

=cut

subtest 'rate limited' => sub {
	foreach my $scenario ( qw(mock-rate-limited mock-secondary-rate-limit) ) {
		$tester->call_ok( shapes_object => scenario => $scenario )
			->subtest( "$scenario next allowed" => sub ( $ghojo, $result ) {
				my $next = first_error( $result )->next_allowed;
				ok abs( $next - ( time + 60 ) ) <= 5, 'in a minute';
				} );
		}
	};

=item * missing scope

The missing-scope error says which scopes are needed and which the
token has.

=cut

subtest 'missing scope' => sub {
	$tester->call_ok( shapes_object => scenario => 'mock-missing-scope' )
		->subtest( 'scopes' => sub ( $ghojo, $result ) {
			my $error = first_error( $result );
			is_deeply $error->needed, [ 'repo' ],      'needed';
			is_deeply $error->has,    [ 'read:user' ], 'has';
			} );
	};

=item * dropped connection

A connection that closes without an answer is a ServerError with no
status.

=cut

subtest 'dropped connection' => sub {
	$tester->call_ok( shapes_object => scenario => 'mock-drop' )
		->error_isa_ok( 'Ghojo::Error::ServerError' )
		->subtest( 'no answer' => sub ( $ghojo, $result ) {
			my $error = first_error( $result );
			like $error->message, qr/\ACould not reach GitHub/, 'message';
			ok ! defined $error->code, 'no status';
			} );
	};

=item * token

A token that names a scenario applies to C<new>'s rate-limit request,
so C<new> fails.

=cut

subtest 'token' => sub {
	Local::Mock::GitHub->tester( { token => 'mock-needs-auth' } )
		->error_isa_ok( 'Ghojo::Error::NeedsAuth' )
		->http_status_is( 401 );
	Local::Mock::GitHub->tester( { token => 'mock-rate-limited' } )
		->error_isa_ok( 'Ghojo::Error::RateLimited' )
		->http_status_is( 403 );
	};

=back

=cut

done_testing;
