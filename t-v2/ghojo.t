#!perl

=encoding utf8

=head1 NAME

ghojo.t - test Ghojo

=head1 DESCRIPTION

These tests check L<Ghojo> against a fake GitHub, so they never contact
GitHub.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

use File::Temp qw(tempfile);
use Mojolicious;
use Mojo::UserAgent;

my $class = 'Ghojo';

my %overview = (
	resources => {
		core   => { limit => 5000, used => 1,  remaining => 4999, reset => 1691591363 },
		search => { limit => 30,   used => 12, remaining => 18,   reset => 1691591091 },
		},
	);

# The fake GitHub accepts only the token "good", or no token at all,
# and remembers the request it got.
my $request;

my $app = Mojolicious->new;
$app->log->level( 'fatal' );
$app->routes->get( '/rate_limit' => sub ( $c ) {
	$request = $c->req;
	my $auth = $c->req->headers->header( 'Authorization' );
	return $c->render( json => { message => 'Bad credentials' }, status => 401 )
		if defined $auth and $auth ne 'Bearer good';
	$c->render( json => \%overview );
	} );

my $ua = Mojo::UserAgent->new;
$ua->server->app( $app );

sub ghojo ( %args ) {
	$class->new( { ua => $ua, base_url => $ua->server->nb_url, %args } );
	}

sub token_file ( $contents ) {
	my( $fh, $file ) = tempfile( DIR => 'scratch', UNLINK => 1 );
	print { $fh } $contents;
	close $fh;
	return $file;
	}

=item * sanity

The module loads and has C<new> and the plumbing methods.

=cut

subtest 'sanity' => sub {
	use_ok( $class );
	can_ok( $class, qw(new rate_limit_get rate_limit_get_p) );
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

C<new> works with a token, with a token file, and with neither, and it
asks for the rate limit.

=cut

subtest 'new' => sub {
	undef $request;
	my $gh = ghojo( token => 'good' );
	isa_ok( $gh, $class, 'with a token' );
	is( $request->url->path, '/rate_limit', 'asks for the rate limit' );
	is( $request->headers->header( 'Authorization' ), 'Bearer good', 'sends the token' );

	isa_ok( ghojo( token_file => token_file( "  good  \nsecond line\n" ) ), $class, 'with a token file' );
	is( $request->headers->header( 'Authorization' ), 'Bearer good', 'sends the first line, trimmed' );

	isa_ok( ghojo(), $class, 'without a token' );
	ok( ! defined $request->headers->header( 'Authorization' ), 'sends no token' );
	};

=item * plumbing methods

Each plumbing method returns a result, and its C<_p> twin returns a
promise of one.

=cut

subtest 'plumbing methods' => sub {
	my $gh = ghojo( token => 'good' );

	my $result = $gh->rate_limit_get;
	ok( $result->is_success, 'rate_limit_get is a success' );
	isa_ok( $result->objects->first, 'Ghojo::Type::RateLimit' );

	my $promise = $gh->rate_limit_get_p;
	isa_ok( $promise, 'Mojo::Promise' );
	my $resolved;
	$promise->then( sub ( $r ) { $resolved = $r } )->wait;
	ok( $resolved->is_success, 'rate_limit_get_p resolves to a success' );
	};

=item * unimplemented endpoints

C<unimplemented_endpoints> maps each plumbing module that has stubs to
the paths of its stubs, and leaves out a module that has none.

=cut

subtest 'unimplemented endpoints' => sub {
	my $unimplemented = ghojo( token => 'good' )->unimplemented_endpoints;
	is ref $unimplemented, 'HASH', 'returns a hash reference';
	is_deeply $unimplemented->{'Ghojo::Plumbing::Emojis'}, [ '/emojis' ], 'has the Emojis stub';
	ok ! exists $unimplemented->{'Ghojo::Plumbing::RateLimit'}, 'leaves out RateLimit, which has no stubs';
	};

=item * rejected token

If GitHub rejects the token, C<new> returns a false failure that needs
auth.

=cut

subtest 'rejected token' => sub {
	my $gh = ghojo( token => 'bad' );
	ok( ! $gh, 'is false' );
	ok( $gh->is_failure, 'is a failure' );
	isa_ok( $gh->errors->first, 'Ghojo::Error::NeedsAuth' );
	is( "$gh", 'Bad credentials', 'says why' );
	};

=item * bad arguments

C<new> returns a failure for both C<token> and C<token_file>, for an
unknown key, and for a token file with no token in it or that can't be
read.

=cut

subtest 'bad arguments' => sub {
	my $gh = ghojo( token => 'good', token_file => token_file( 'good' ) );
	ok( $gh->is_failure, 'both token and token_file' );
	isa_ok( $gh->errors->first, 'Ghojo::Error::Validation' );

	$gh = ghojo( tokn => 'good' );
	ok( $gh->is_failure, 'unknown key' );
	isa_ok( $gh->errors->first, 'Ghojo::Error::Validation' );
	is( $gh->errors->first->message, 'Unknown key <tokn>', 'names the key' );

	foreach my $file ( token_file( '' ), token_file( "  \n" ), 'scratch/no/such/file' ) {
		$gh = ghojo( token_file => $file );
		ok( $gh->is_failure, "no token in <$file>" );
		isa_ok( $gh->errors->first, 'Ghojo::Error::NeedsAuth' );
		}
	};

done_testing();

=back

=head1 SEE ALSO

L<Ghojo>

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
