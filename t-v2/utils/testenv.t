#!perl

=encoding utf8

=head1 NAME

testenv.t - test TestEnv and the settings in t-v2/.env

=head1 DESCRIPTION

These tests check that F<t-v2/.env> names the real test account and
repository and holds no token, and that F<t-v2/lib/TestEnv.pm> loads
it.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(t-v2/lib);

use File::Temp qw(tempfile);

my $class    = 'TestEnv';
my $env_file = 't-v2/.env';

my %expected = (
	GHOJO_TEST_OWNER      => 'BurnItToTheGround',
	GHOJO_TEST_REPO       => 'test_repo',
	GHOJO_TEST_TOKEN_FILE => '~/.ghojo/github_token',
	);

sub load ( $file ) {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	$class->can( 'load' )->( $file );
	return @warnings;
	}

sub temp_env ( $contents ) {
	my( $fh, $file ) = tempfile( DIR => 'scratch', UNLINK => 1 );
	print { $fh } $contents;
	close $fh;
	return $file;
	}

=item * sanity

The module loads, and loading it sets the owner, the repository, and
the token file.

=cut

subtest 'sanity' => sub {
	use_ok( $class );
	can_ok( $class, 'load' );
	foreach my $name ( sort keys %expected ) {
		ok( length $ENV{$name}, "$name is set" );
		}
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * the .env file

F<t-v2/.env> names the real test account, C<BurnItToTheGround>, and
its real repository, C<test_repo>, and names the token file instead of
holding a token. Nothing in it ends in C<TOKEN>.

=cut

subtest 'the .env file' => sub {
	open my $fh, '<:encoding(UTF-8)', $env_file or BAIL_OUT( "Could not open <$env_file>: $!" );

	my %settings;
	while( my $line = <$fh> ) {
		chomp $line;
		next if $line =~ m/\A\s*(?:#|\z)/a;
		my( $key, $value ) = split /=/, $line, 2;
		$settings{$key} = $value;
		}

	is_deeply( \%settings, \%expected, 'has the account, the repository, and the token file' );
	is_deeply( [ grep { /TOKEN\z/ } keys %settings ], [], 'has no token' );
	};

=item * loads the settings

With none of the variables set, C<load> sets each one from F<t-v2/.env>,
without warnings.

=cut

subtest 'loads the settings' => sub {
	local @ENV{ keys %expected };
	delete @ENV{ keys %expected };

	my @warnings = load( $env_file );
	is( scalar @warnings, 0, 'no warnings' );
	foreach my $name ( sort keys %expected ) {
		is( $ENV{$name}, $expected{$name}, $name );
		}
	};

=item * the environment wins

Each variable already set in the environment keeps its value, even an
empty one.

=cut

subtest 'the environment wins' => sub {
	local @ENV{ keys %expected };

	foreach my $value ( 'from the environment', '' ) {
		$ENV{$_} = $value for keys %expected;
		load( $env_file );
		foreach my $name ( sort keys %expected ) {
			is( $ENV{$name}, $value, "$name keeps <$value>" );
			}
		}
	};

=item * no tokens

C<load> never sets a variable whose name ends in C<TOKEN>, and warns
about it.

=cut

subtest 'no tokens' => sub {
	local $ENV{GHOJO_TEST_SOMETHING_TOKEN};
	local $ENV{GHOJO_TEST_SOMETHING};

	my @warnings = load( temp_env( "GHOJO_TEST_SOMETHING_TOKEN=abc123\nGHOJO_TEST_SOMETHING=def\n" ) );
	ok( ! defined $ENV{GHOJO_TEST_SOMETHING_TOKEN}, 'does not set the token' );
	is( $ENV{GHOJO_TEST_SOMETHING}, 'def', 'sets the other variable' );
	is( scalar @warnings, 1, 'one warning' );
	like( $warnings[0], qr/Not setting <GHOJO_TEST_SOMETHING_TOKEN>/, 'names the variable' );
	};

=item * bad lines and files

C<load> warns about a line with no C<=> and skips it, and warns about a
file it can't open.

=cut

subtest 'bad lines and files' => sub {
	local $ENV{GHOJO_TEST_SOMETHING};

	my @warnings = load( temp_env( "no equals sign\nGHOJO_TEST_SOMETHING=def\n" ) );
	is( $ENV{GHOJO_TEST_SOMETHING}, 'def', 'sets the good line' );
	is( scalar @warnings, 1, 'one warning' );
	like( $warnings[0], qr/Line 1 of <.+> has no =/, 'names the line' );

	@warnings = load( 'scratch/no/such/file' );
	is( scalar @warnings, 1, 'one warning for a missing file' );
	like( $warnings[0], qr/Could not open <scratch\/no\/such\/file>/, 'names the file' );
	};

done_testing();

=back

=head1 SEE ALSO

L<TestEnv>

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
