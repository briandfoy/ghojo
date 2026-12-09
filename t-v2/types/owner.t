#!perl

=encoding utf8

=head1 NAME

owner.t - test Ghojo::Type::Owner

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Owner>, which holds the login of a
user or an organization.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Owner';

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has C<new>.

=cut

subtest 'sanity' => sub {
	use_ok( $class );
	isa_ok( $class, 'Ghojo::Type::Base' );
	isa_ok( $class, 'Hash::AsObject' );
	can_ok( $class, qw(new) );
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * login

The owner keeps its login, without warnings.

=cut

subtest 'login' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $owner = $class->new( { login => 'octocat' } );
	isa_ok( $owner, $class );
	is( $owner->login, 'octocat', 'login' );
	is( scalar @warnings, 0, 'does not warn' );
	};

=item * unknown keys

A key that is not an owner field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $owner = $class->new( { login => 'octocat', bogus => 1 } );
	is_deeply( [ keys $owner->%* ], [ 'login' ], 'leaves out the unknown key' );
	is( scalar @warnings, 1, 'warns once' );
	like( $warnings[0], qr/does not accept key <bogus>/, 'warning names the key' );
	};

done_testing();

=back

=head1 SEE ALSO

L<Ghojo::Type::Owner>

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
