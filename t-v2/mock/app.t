#!perl

=encoding utf8

=head1 NAME

app.t - test the mock GitHub app by itself

=head1 DESCRIPTION

These tests check C<t-v2/bin/mock-github> with L<Test::Mojo>: how it
chooses a scenario, its defaults, and what each scenario answers.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use Mojo::File;
use Mojo::JSON;
use Mojo::Server;
use Mojo::UserAgent;
use Test::Mojo;

my $file = Mojo::File->new( __FILE__ )->to_abs->dirname->dirname->child( 'bin', 'mock-github' );

sub load_app () { Mojo::Server->new->load_app( "$file" ) }

my $t = Test::Mojo->new( load_app() );

=item * sanity

The app loads.

=cut

subtest 'sanity' => sub {
	ok -e $file, 'the app file exists';
	isa_ok $t->app, 'Mojolicious';
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * default rate limit

With no scenario, C<GET /rate_limit> answers a healthy rate limit.

=cut

subtest 'default rate limit' => sub {
	$t->get_ok( '/rate_limit' )
		->status_is( 200 )
		->json_is( '/resources/core/limit',       5000 )
		->json_is( '/resources/core/remaining',   4999 )
		->json_is( '/resources/search/limit',     30 )
		->json_is( '/resources/search/remaining', 30 );
	ok $t->tx->res->json( '/resources/core/reset' ) > time, 'core resets later';
	};

=item * default not found

With no scenario, any other path answers GitHub's 404.

=cut

subtest 'default not found' => sub {
	$t->get_ok( '/users/octocat' )
		->status_is( 404 )
		->json_is( '/message', 'Not Found' )
		->json_is( '/documentation_url', 'https://docs.github.com/rest' );
	};

=item * healthy headers

Every response has healthy rate-limit headers unless its scenario sets
them.

=cut

subtest 'healthy headers' => sub {
	$t->get_ok( '/users/octocat' )
		->header_is( 'X-RateLimit-Limit'     => 5000 )
		->header_is( 'X-RateLimit-Remaining' => 4999 )
		->header_is( 'X-RateLimit-Used'      => 1 )
		->header_is( 'X-RateLimit-Resource'  => 'core' );
	ok $t->tx->res->headers->header( 'X-RateLimit-Reset' ) > time, 'resets later';
	};

=item * error scenarios

Each error scenario answers its status, headers and message.

=cut

subtest 'error scenarios' => sub {
	my @errors = (
		[ 'mock-needs-auth',           401, 'Bad credentials' ],
		[ 'mock-rate-limited',         403, 'API rate limit exceeded' ],
		[ 'mock-secondary-rate-limit', 403, 'You have exceeded a secondary rate limit' ],
		[ 'mock-too-many-requests',    429, 'Too Many Requests' ],
		[ 'mock-429-bare',             429, 'Too Many Requests' ],
		[ 'mock-missing-scope',        403, 'Resource not accessible by personal access token' ],
		[ 'mock-not-found',            404, 'Not Found' ],
		[ 'mock-conflict',             409, 'Conflict' ],
		[ 'mock-gone',                 410, 'Gone' ],
		[ 'mock-validation',           422, 'Validation Failed' ],
		[ 'mock-server-error',         500, 'Server Error' ],
		[ 'mock-bad-gateway',          502, 'Bad Gateway' ],
		[ 'mock-unavailable',          503, 'Service Unavailable' ],
		);

	foreach my $row ( @errors ) {
		my( $name, $code, $message ) = $row->@*;
		$t->get_ok( "/users/$name" )
			->status_is( $code, "$name status" )
			->json_is( '/message', $message, "$name message" );
		}
	};

=item * rate limited

C<mock-rate-limited> has no requests remaining and resets in a minute.

=cut

subtest 'rate limited' => sub {
	$t->get_ok( '/users/mock-rate-limited' )
		->header_is( 'X-RateLimit-Remaining' => 0 )
		->header_is( 'X-RateLimit-Used'      => 5000 );
	my $reset = $t->tx->res->headers->header( 'X-RateLimit-Reset' );
	ok abs( $reset - ( time + 60 ) ) <= 5, 'resets in a minute';
	};

=item * retry after

The secondary rate limit and the 429 say to retry in a minute; the bare
429 has no rate-limit headers and no C<Retry-After>.

=cut

subtest 'retry after' => sub {
	$t->get_ok( '/users/mock-secondary-rate-limit' )->header_is( 'Retry-After' => 60 );
	$t->get_ok( '/users/mock-too-many-requests' )->header_is( 'Retry-After' => 60 );
	$t->get_ok( '/users/mock-429-bare' )
		->header_is( 'Retry-After' => undef )
		->header_is( 'X-RateLimit-Remaining' => undef );
	};

=item * missing scope

C<mock-missing-scope> says the request needs C<repo> and the token has
C<read:user>.

=cut

subtest 'missing scope' => sub {
	$t->get_ok( '/users/mock-missing-scope' )
		->header_is( 'X-Accepted-OAuth-Scopes' => 'repo' )
		->header_is( 'X-OAuth-Scopes'          => 'read:user' );
	};

=item * error bodies

The conflict carries C<details>, the validation failure an C<errors>
list, and the HTML error an HTML body.

=cut

subtest 'error bodies' => sub {
	$t->get_ok( '/users/mock-conflict' )->json_is( '/details/uuid', 'mock-uuid' );
	$t->get_ok( '/users/mock-validation' )
		->json_is( '/errors/0/field', 'title' )
		->json_is( '/errors/0/code',  'missing_field' );
	$t->get_ok( '/users/mock-html-error' )
		->status_is( 500 )
		->content_type_like( qr{\Atext/html} )
		->content_is( '<html><body>Server Error</body></html>' );
	};

=item * numeric

A whole number from 400 to 599, except 418, or 204, 205 or 304 names a
plain status scenario. Other numbers don't.

=cut

subtest 'numeric' => sub {
	$t->get_ok( '/users/404' )->status_is( 404 )->json_is( '/message', 'Not Found' );
	$t->get_ok( '/users/503' )->status_is( 503 )->json_is( '/message', 'Service Unavailable' );
	$t->get_ok( '/users/204' )->status_is( 204 )->content_is( '' );

	foreach my $number ( qw(418 200 302 150) ) {
		$t->get_ok( "/users/$number" )->status_is( 404, "$number isn't a scenario" );
		}
	};

=item * left to right

The first path part that names a scenario wins.

=cut

subtest 'left to right' => sub {
	$t->get_ok( '/repos/mock-needs-auth/mock-not-found' )->status_is( 401 );
	};

=item * unknown name

A C<mock-> name the app doesn't know answers 418.

=cut

subtest 'unknown name' => sub {
	$t->get_ok( '/users/mock-nope' )
		->status_is( 418 )
		->json_is( '/message', 'Unknown mock scenario <mock-nope>' );
	};

=item * token

A token of C<mock-NAME>, in either form, names a scenario when the
path names none.

=cut

subtest 'token' => sub {
	$t->get_ok( '/rate_limit' => { Authorization => 'Bearer mock-needs-auth' } )->status_is( 401 );
	$t->get_ok( '/rate_limit' => { Authorization => 'token mock-needs-auth' } )->status_is( 401 );
	$t->get_ok( '/rate_limit' => { Authorization => 'Bearer mock-nope' } )->status_is( 418 );
	$t->get_ok( '/rate_limit' => { Authorization => 'Bearer ghp_real' } )->status_is( 200 );
	};

=item * path beats token

A scenario in the path wins over one in the token.

=cut

subtest 'path beats token' => sub {
	$t->get_ok( '/users/mock-not-found' => { Authorization => 'Bearer mock-needs-auth' } )
		->status_is( 404 );
	};

=item * odd requests

An escaped C</> in a path part doesn't stop the scan, a query string
never names a scenario, every method gets the scenario, and a part
that only contains C<mock-> isn't a scenario.

=cut

subtest 'odd requests' => sub {
	$t->get_ok( '/repos/a%2Fb/mock-gone' )->status_is( 410 );
	$t->get_ok( '/users/x?s=mock-needs-auth' )->status_is( 404 );
	$t->post_ok( '/users/mock-needs-auth' )->status_is( 401 );
	$t->delete_ok( '/users/mock-needs-auth' )->status_is( 401 );
	$t->get_ok( '/users/not-mock-user' )->status_is( 404 );
	};

=item * drop

C<mock-drop> closes a non-blocking request's connection without an
answer, and tells a blocking request from a plain user agent, whose
server is on its own event loop, that it can't.

=cut

subtest 'drop' => sub {
	my $error;
	$t->ua->get_p( '/users/mock-drop' )
		->then( sub ( $tx ) { $error = $tx->error } )
		->catch( sub ( $e ) { $error = $e } )
		->wait;
	ok $error, 'no answer';

	my $ua = Mojo::UserAgent->new;
	$ua->server->app( load_app() );
	my $res = $ua->get( '/users/mock-drop' )->res;
	is $res->code, 500, 'blocking status';
	is $res->json( '/message' ), 'mock-drop needs a non-blocking request', 'blocking message';
	};

=item * json successes

Each JSON success scenario answers its status and body.

=cut

subtest 'json successes' => sub {
	my %user = (
		login      => 'mock-user',
		id         => 1,
		node_id    => 'U_mock1',
		type       => 'User',
		site_admin => Mojo::JSON::false,
		created_at => '2026-01-01T00:00:00Z',
		);
	my %user2 = ( %user, login => 'mock-user-2', id => 2, node_id => 'U_mock2' );

	$t->get_ok( '/users/mock-user' )->status_is( 200 )->json_is( '' => \%user );
	$t->get_ok( '/users/mock-users' )->status_is( 200 )->json_is( '' => [ \%user, \%user2 ] );
	$t->get_ok( '/users/mock-wrapped-users' )
		->status_is( 200 )
		->json_is( '/total_count', 2 )
		->json_is( '/incomplete_results', Mojo::JSON::false )
		->json_is( '/items', [ \%user, \%user2 ] );
	$t->get_ok( '/users/mock-strings' )->json_is( '' => [ 'alpha', 'beta' ] );
	$t->get_ok( '/users/mock-mixed-list' )->json_is( '' => [ 'alpha', 1, undef, { a => 1 } ] );
	$t->get_ok( '/users/mock-emojis' )->json_is( '' => {
		'+1' => 'https://example.com/1.png',
		'-1' => 'https://example.com/2.png',
		} );
	$t->get_ok( '/users/mock-empty-object' )->status_is( 200 )->content_is( '{}' );
	$t->get_ok( '/users/mock-object-with-fields' )->json_is( '' => { a => 1 } );
	$t->get_ok( '/users/mock-null' )
		->status_is( 200 )
		->content_type_like( qr{\Aapplication/json} )
		->content_is( 'null' );
	$t->get_ok( '/users/mock-201' )->status_is( 201 )->json_is( '/login', 'mock-user' );
	$t->get_ok( '/users/mock-202' )->status_is( 202 )->json_is( '/login', 'mock-user' );
	};

=item * other successes

The scenarios without a JSON body answer their status, type and body.

=cut

subtest 'other successes' => sub {
	$t->get_ok( '/users/mock-no-body' )->status_is( 200 )->content_is( '' );
	$t->get_ok( '/users/mock-text' )
		->status_is( 200 )
		->content_type_like( qr{\Atext/plain} )
		->content_is( 'mock text' );
	$t->get_ok( '/users/mock-not-json' )
		->status_is( 200 )
		->content_type_like( qr{\Atext/html} )
		->content_is( '<html></html>' );
	$t->get_ok( '/users/mock-file' )
		->status_is( 200 )
		->content_type_is( 'application/octet-stream' )
		->content_is( "mock file contents\n" );

	foreach my $code ( qw(204 205 304) ) {
		$t->get_ok( "/users/mock-$code" )->status_is( $code )->content_is( '' );
		}
	};

=item * redirects

The redirect scenarios point at absolute URLs of other scenarios, and
those answer.

=cut

subtest 'redirects' => sub {
	$t->get_ok( '/users/mock-301' )
		->status_is( 301 )
		->header_like( Location => qr{\Ahttp://[^/]+/users/mock-user\z} );
	$t->get_ok( '/users/mock-302' )
		->status_is( 302 )
		->header_like( Location => qr{\Ahttp://[^/]+/downloads/mock-file\z} );
	$t->get_ok( '/users/mock-302-no-location' )
		->status_is( 302 )
		->header_is( Location => undef );
	$t->get_ok( '/users/mock-302-to-404' )
		->header_like( Location => qr{\Ahttp://[^/]+/downloads/404\z} );
	$t->get_ok( '/users/mock-302-to-500' )
		->header_like( Location => qr{\Ahttp://[^/]+/downloads/500\z} );

	$t->get_ok( '/downloads/mock-file' )->status_is( 200 )->content_is( "mock file contents\n" );
	$t->get_ok( '/downloads/404' )->status_is( 404 )->json_is( '/message', 'Not Found' );
	$t->get_ok( '/downloads/500' )->status_is( 500 );
	};

=item * paged

C<mock-paged> answers the two users and a C<Link> header to page 2.

=cut

subtest 'paged' => sub {
	$t->get_ok( '/users/mock-paged' )
		->status_is( 200 )
		->json_is( '/1/login', 'mock-user-2' )
		->header_like( Link => qr{<http://[^>]+/users/mock-paged\?page=2>; rel="next"} )
		->header_like( Link => qr{rel="last"} );
	};

=item * extending

A test can put its own route ahead of the catch-all in its own copy of
the app.

=cut

subtest 'extending' => sub {
	my $app       = load_app();
	my $catch_all = $app->routes->find( 'scenario' )->remove;
	$app->routes->get( '/users/special' => sub ( $c ) {
		$c->render( json => { special => 1 } );
		} );
	$app->routes->add_child( $catch_all );

	my $own = Test::Mojo->new( $app );
	$own->get_ok( '/users/special' )->json_is( '' => { special => 1 } );
	$own->get_ok( '/users/mock-gone' )->status_is( 410 );

	$t->get_ok( '/users/special' )->status_is( 404, 'the first app is unchanged' );
	};

=back

=cut

done_testing;
