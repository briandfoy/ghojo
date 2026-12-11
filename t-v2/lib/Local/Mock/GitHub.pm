package Local::Mock::GitHub;
use v5.40;

use Mojo::File;
use Mojo::Server;
use Mojo::UserAgent;

use Local::Test::Ghojo;

my $file = Mojo::File->new( __FILE__ )->to_abs->dirname->dirname->dirname->dirname->child( 'bin', 'mock-github' );

=encoding utf8

=head1 NAME

Local::Mock::GitHub - run the mock GitHub app in a test's process

=head1 SYNOPSIS

	use lib qw(lib-v2 t-v2/lib);
	use Local::Mock::GitHub;

	Local::Mock::GitHub->tester
		->ghojo_ok
		->call_ok( shapes_object => scenario => 'mock-rate-limited' )
		->error_isa_ok( 'Ghojo::Error::RateLimited' )
		->http_status_is( 403 );

=head1 DESCRIPTION

This loads C<t-v2/bin/mock-github>, the mock GitHub app, and makes a
L<Local::Test::Ghojo> tester whose Ghojo object talks to it, with no
port. The tester's Ghojo also has the test-only methods from
L<Local::Mock::Porcelain::Shapes>. See C<t-v2/bin/mock-github> for how
a request chooses its scenario.

=head2 Class methods

=over 4

=item * app

Returns a freshly loaded copy of the mock GitHub app. Changing one copy,
such as by adding a route, doesn't change any other.

=cut

sub app ( $class ) { Mojo::Server->new->load_app( "$file" ) }

=item * ua( [APP] )

Returns a new L<Mojo::UserAgent> whose server runs APP, or a fresh
C<app> if there is no APP.

=cut

sub ua ( $class, $app = $class->app ) {
	my $ua = Mojo::UserAgent->new;
	$ua->server->app( $app );
	return $ua;
	}

=item * tester( [HASH_REF] )

Returns the L<Local::Test::Ghojo> tester that C<new> makes for
HASH_REF, with C<ua> from C<ua>, C<base_url> from that user agent's
server, and C<namespaces> of C<Ghojo::Porcelain> and
C<Local::Mock::Porcelain> filled in. A key in HASH_REF wins, so it can
give a C<token>, or its own C<ua> and C<base_url> for the app on a real
port.

=cut

sub tester ( $class, $args = {} ) {
	my $ua = $args->{ua} // $class->ua;
	return Local::Test::Ghojo->new( {
		ua         => $ua,
		base_url   => $args->{base_url} // $ua->server->nb_url->to_string,
		namespaces => [ 'Ghojo::Porcelain', 'Local::Mock::Porcelain' ],
		$args->%*,
		} );
	}

=back

=head1 SEE ALSO

=over 4

=item * L<Local::Test::Ghojo>

=item * L<Local::Mock::Porcelain::Shapes>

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

__PACKAGE__;
