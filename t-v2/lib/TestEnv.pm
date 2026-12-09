package TestEnv;
use v5.40;

use Carp qw(carp);
use File::Basename qw(dirname);
use File::Spec::Functions qw(catfile);

load( catfile( dirname( __FILE__ ), '..', '.env' ) );

=encoding utf8

=head1 NAME

TestEnv - load the settings for the t-v2 tests

=head1 SYNOPSIS

	use lib qw(t-v2/lib);
	use TestEnv;

	my $owner = $ENV{GHOJO_TEST_OWNER};
	my $repo  = $ENV{GHOJO_TEST_REPO};
	my $token = TestEnv::token();

=head1 DESCRIPTION

Loading this module sets environment variables from F<t-v2/.env>. A
variable that is already set keeps its value.

=over 4

=item * load( FILE )

Set environment variables from FILE, which has one C<KEY=VALUE> per
line. Blank lines and lines that start with C<#> are skipped. It warns
about a line that has no C<=>, and about a FILE it can't open.

=cut

sub load ( $file ) {
	open my $fh, '<:encoding(UTF-8)', $file or do {
		carp "Could not open <$file>: $!";
		return;
		};

	while( my $line = <$fh> ) {
		chomp $line;
		next if $line =~ m/\A\s*(?:#|\z)/a;

		my( $key, $value ) = split /=/, $line, 2;
		unless( defined $value ) {
			carp "Line $. of <$file> has no =";
			next;
			}

		$ENV{$key} //= $value;
		}
	}

=item * token

Return the token in the file that C<GHOJO_TEST_TOKEN_FILE> names, or
nothing if that variable is not set or the file can't be read. A
leading C<~> in the path means your home directory.

=cut

sub token () {
	my $file = $ENV{GHOJO_TEST_TOKEN_FILE};
	return unless defined $file;
	$file =~ s/\A~/$ENV{HOME}/;

	open my $fh, '<:encoding(UTF-8)', $file or return;
	my $token = <$fh>;
	return unless defined $token;
	$token =~ s/\s+\z//a;
	return $token;
	}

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

__PACKAGE__
