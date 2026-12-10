#!perl

=encoding utf8

=head1 NAME

seats_created.t - test Ghojo::Type::Copilot::SeatsCreated

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Copilot::SeatsCreated>, which holds
the number of Copilot seats that adding teams or users created.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Copilot::SeatsCreated';

my %created = (
	seats_created => 5,
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has C<new>.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	isa_ok $class, 'Ghojo::Type::Base';
	isa_ok $class, 'Hash::AsObject';
	can_ok $class, qw(new);
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

The object keeps every field it is given.

=cut

subtest 'new' => sub {
	my $seats = $class->new( { %created } );
	isa_ok $seats, $class;
	is_deeply [ sort keys $seats->%* ], [ 'seats_created' ], 'keeps every field';
	};

=item * required fields

With no argument, or without C<seats_created>, C<new> warns and returns
nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key <seats_created>/, 'warning names seats_created';

	@warnings = ();
	my $missing = $class->new( { } );
	ok ! defined $missing, 'missing seats_created returns nothing';
	is scalar @warnings, 1, 'missing seats_created warns once';
	like $warnings[0], qr/\QGhojo::Type::Copilot::SeatsCreated\E/, 'warning names the class';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $seats = $class->new( { %created } );
	is $seats->seats_created, 5, 'seats_created';

	my $none = $class->new( { seats_created => 0 } );
	isa_ok $none, $class, 'zero seats';
	is $none->seats_created, 0, 'seats_created can be 0';
	};

=item * unknown keys

A key that is not a seats-created field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $seats = $class->new( { seats_created => 3, bogus => 1 } );
	is_deeply [ keys $seats->%* ], [ 'seats_created' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Copilot::SeatsCreated>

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
