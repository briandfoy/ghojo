#!perl

=encoding utf8

=head1 NAME

daemon.t - test the mock GitHub app on a real port

=head1 DESCRIPTION

These tests run a few scenarios against the mock GitHub app listening
on a port, through C<base_url>, so the app answers the same as a server
as it does in a test's process.

If C<GHOJO_MOCK_URL> is set, the tests use the app already running at
that URL, such as one started with

	% perl t-v2/bin/mock-github daemon -l http://127.0.0.1:3000
	% GHOJO_MOCK_URL=http://127.0.0.1:3000 prove t-v2/mock/daemon.t

Otherwise they start the app on a free port themselves.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Mojo::Server::Daemon;
use Mojo::UserAgent;

use Local::Mock::GitHub;

my( $daemon, $url );
if( defined $ENV{GHOJO_MOCK_URL} ) {
	$url = $ENV{GHOJO_MOCK_URL};
	}
else {
	$daemon = Mojo::Server::Daemon->new(
		app    => Local::Mock::GitHub->app,
		listen => [ 'http://127.0.0.1' ],
		silent => true,
		)->start;
	$url = 'http://127.0.0.1:' . $daemon->ports->[0];
	}

my $tester = Local::Mock::GitHub->tester( { ua => Mojo::UserAgent->new, base_url => $url } );

=item * sanity

The tester has a Ghojo object.

=cut

subtest 'sanity' => sub {
	$tester->ghojo_ok;
	} or do {
		diag "sanity failed, cannot continue: is the mock at <$url>?";
		done_testing;
		exit 1;
		};

=item * scenarios

A real entry, a rate limit, and a download answer as they do in
process.

=cut

subtest 'scenarios' => sub {
	$tester->call_ok( users_get_by_username => username => 'mock-user' )
		->user_is( 'mock-user' );

	$tester->call_ok( shapes_object => scenario => 'mock-rate-limited' )
		->error_isa_ok( 'Ghojo::Error::RateLimited' )
		->http_status_is( 403 );

	$tester->call_ok( shapes_download => scenario => 'mock-302' )
		->success_isa_ok( 'Ghojo::Type::Download' )
		->subtest( 'file' => sub ( $ghojo, $result ) {
			is $result->objects->first->content, "mock file contents\n", 'content';
			} );
	};

=back

=cut

done_testing;
