#!perl

=encoding utf8

=head1 NAME

test_env.t - test the settings in t-v2/.env

=head1 DESCRIPTION

These tests check that F<t-v2/lib/TestEnv.pm> loads the settings in
F<t-v2/.env>.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(t-v2/lib);

=item * settings

Loading L<TestEnv> sets the owner, the repository, and the token file.

=cut

subtest 'settings' => sub {
	use_ok( 'TestEnv' ) or BAIL_OUT( 'TestEnv did not compile' );
	foreach my $name ( qw(GHOJO_TEST_OWNER GHOJO_TEST_REPO GHOJO_TEST_TOKEN_FILE) ) {
		ok( length $ENV{$name}, "$name is set" );
		}
	};

done_testing();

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
