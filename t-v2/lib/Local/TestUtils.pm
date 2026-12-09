package Local::TestUtils;
use v5.40;

use Carp qw(carp);
use Exporter qw(import);
use File::Basename qw(basename dirname);
use File::Spec;

use TestEnv;

our @EXPORT_OK = qw(api_token);

=encoding utf8

=head1 NAME

Local::TestUtils - helpers for the t-v2 tests

=head1 SYNOPSIS

	use lib qw(t-v2/lib);
	use Local::TestUtils qw(api_token);

	my $token = api_token();
	plan skip_all => 'No API token' unless defined $token;

=head1 DESCRIPTION

Helpers that the t-v2 tests share. Loading this module also loads the
settings in F<t-v2/.env> (see L<TestEnv>).

=over 4

=item * api_token

Return the GitHub API token for the tests, or nothing if there isn't
one. It tries, in order:

=over 4

=item * the C<GHOJO_TEST_TOKEN> environment variable

=item * the first line of the file that C<GHOJO_TEST_TOKEN_FILE> names,
or of F<~/.ghojo/github_token> if that variable isn't set. A leading
C<~> means your home directory.

=back

It never reads a token from a file that git tracks. If the token file
is tracked, it warns and returns nothing. It also returns nothing if
it can't run git to check.

=cut

sub api_token () {
	my $token = $ENV{GHOJO_TEST_TOKEN};
	return trim( $token ) if defined $token and length trim( $token );

	my $file = $ENV{GHOJO_TEST_TOKEN_FILE} // '~/.ghojo/github_token';
	$file =~ s/\A~/$ENV{HOME}/;
	return unless -e $file;

	my $tracked = _is_tracked( $file );
	unless( defined $tracked ) {
		carp "Could not run git to check that <$file> is not tracked";
		return;
		}
	if( $tracked ) {
		carp "Not reading a token from <$file> because git tracks it";
		return;
		}

	open my $fh, '<:encoding(UTF-8)', $file or do {
		carp "Could not open <$file>: $!";
		return;
		};
	$token = <$fh>;
	return unless defined $token;

	$token = trim( $token );
	return length $token ? $token : ();
	}

=back

=cut

# true if git tracks the file, false if it doesn't (including when the
# file isn't in a repository), and undef if git can't run.
sub _is_tracked ( $file ) {
	open my $saved_stderr, '>&', \*STDERR or return;
	open STDERR, '>', File::Spec->devnull or return;

	my $pid = open my $fh, '-|', 'git', '-C', dirname( $file ), 'ls-files', '--', basename( $file );

	open STDERR, '>&', $saved_stderr;
	return unless $pid;

	my $output = do { local $/; <$fh> } // '';
	close $fh;

	return length $output ? true : false;
	}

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

__PACKAGE__
