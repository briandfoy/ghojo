#!perl

=encoding utf8

=head1 NAME

test_utils.t - test Local::TestUtils

=head1 DESCRIPTION

These tests check the helpers in F<t-v2/lib/Local/TestUtils.pm>.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(t-v2/lib);

use File::Path qw(make_path);
use File::Temp qw(tempdir tempfile);

my $class = 'Local::TestUtils';

# A home directory with no token in it, so the tests never read the
# real ~/.ghojo/github_token.
my $empty_home = tempdir( DIR => 'scratch', CLEANUP => 1 );

sub token_file ( $contents ) {
	my( $fh, $file ) = tempfile( DIR => 'scratch', UNLINK => 1 );
	print { $fh } $contents;
	close $fh;
	return $file;
	}

sub token_with ( %env ) {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	local $ENV{GHOJO_TEST_TOKEN}      = $env{GHOJO_TEST_TOKEN};
	local $ENV{GHOJO_TEST_TOKEN_FILE} = $env{GHOJO_TEST_TOKEN_FILE};
	local $ENV{PATH}                  = $env{PATH} // $ENV{PATH};
	local $ENV{HOME}                  = $env{HOME} // $empty_home;
	my $token = api_token();
	return ( $token, @warnings );
	}

=item * sanity

The module loads and exports C<api_token> on request.

=cut

subtest 'sanity' => sub {
	use_ok( $class, 'api_token' );
	can_ok( __PACKAGE__, 'api_token' );
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * from the environment

C<GHOJO_TEST_TOKEN> is the token, trimmed, and it wins over a token
file. An empty one doesn't count.

=cut

subtest 'from the environment' => sub {
	my( $token ) = token_with( GHOJO_TEST_TOKEN => "  abc123\n" );
	is( $token, 'abc123', 'trimmed token' );

	( $token ) = token_with( GHOJO_TEST_TOKEN => 'abc123', GHOJO_TEST_TOKEN_FILE => token_file( 'from_file' ) );
	is( $token, 'abc123', 'wins over the file' );

	( $token ) = token_with( GHOJO_TEST_TOKEN => ' ', GHOJO_TEST_TOKEN_FILE => token_file( 'from_file' ) );
	is( $token, 'from_file', 'an empty one does not count' );
	};

=item * from an untracked file

The first line of an untracked token file, trimmed, is the token.

=cut

subtest 'from an untracked file' => sub {
	my( $token, @warnings ) = token_with( GHOJO_TEST_TOKEN_FILE => token_file( "  def456  \nsecond line\n" ) );
	is( $token, 'def456', 'first line, trimmed' );
	is( scalar @warnings, 0, 'no warnings' );
	};

=item * the default file

Without C<GHOJO_TEST_TOKEN_FILE>, the token comes from
F<~/.ghojo/github_token>.

=cut

subtest 'the default file' => sub {
	my $home = tempdir( DIR => 'scratch', CLEANUP => 1 );
	make_path( "$home/.ghojo" );
	open my $fh, '>', "$home/.ghojo/github_token" or BAIL_OUT( "Could not write the token file: $!" );
	print { $fh } "jkl012\n";
	close $fh;

	my( $token, @warnings ) = token_with( HOME => $home );
	is( $token, 'jkl012', 'reads the default file' );
	is( scalar @warnings, 0, 'no warnings' );

	( $token ) = token_with( HOME => $home, GHOJO_TEST_TOKEN_FILE => token_file( 'mno345' ) );
	is( $token, 'mno345', 'GHOJO_TEST_TOKEN_FILE wins' );
	};

=item * from a tracked file

A token file that git tracks gives no token, with a warning.

=cut

subtest 'from a tracked file' => sub {
	my( $token, @warnings ) = token_with( GHOJO_TEST_TOKEN_FILE => 't-v2/.env' );
	ok( ! defined $token, 'no token' );
	is( scalar @warnings, 1, 'one warning' );
	like( $warnings[0], qr/because git tracks it/, 'says the file is tracked' );
	};

=item * without git

If git can't run, a token file gives no token, with a warning.

=cut

subtest 'without git' => sub {
	my( $token, @warnings ) = token_with( GHOJO_TEST_TOKEN_FILE => token_file( 'ghi789' ), PATH => '' );
	ok( ! defined $token, 'no token' );
	is( scalar @warnings, 1, 'one warning' );
	like( $warnings[0], qr/Could not run git/, 'says git did not run' );
	};

=item * no token

With no token variable, a token file that doesn't exist, or a token
file with no token in it, there's no token and no warning.

=cut

subtest 'no token' => sub {
	my %cases = (
		'no variables' => {},
		'missing file' => { GHOJO_TEST_TOKEN_FILE => 'scratch/no/such/file' },
		'empty file'   => { GHOJO_TEST_TOKEN_FILE => token_file( '' ) },
		'blank file'   => { GHOJO_TEST_TOKEN_FILE => token_file( "  \n" ) },
		);

	foreach my $label ( sort keys %cases ) {
		my( $token, @warnings ) = token_with( $cases{$label}->%* );
		ok( ! defined $token, "$label gives no token" );
		is( scalar @warnings, 0, "$label gives no warning" );
		}
	};

done_testing();

=back

=head1 SEE ALSO

L<Local::TestUtils>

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
