#!perl

=encoding utf8

=head1 NAME

rate_limit.t - test Ghojo::Type::RateLimit

=head1 DESCRIPTION

These tests check L<Ghojo::Type::RateLimit>, which holds either the
rate-limit overview or a single budget in it.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::RateLimit';

my %core = (
	limit     => 5000,
	used      => 1,
	remaining => 4999,
	reset     => 1691591363,
	);

my %search = (
	limit     => 30,
	used      => 12,
	remaining => 18,
	reset     => 1691591091,
	);

my %overview = (
	resources => {
		core   => { %core },
		search => { %search },
		},
	rate => { %core },
	);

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

=item * budget

A single budget keeps every field it is given, and each field is a
method that returns its value.

=cut

subtest 'budget' => sub {
	my $budget = $class->new( { %core } );
	isa_ok( $budget, $class );
	is_deeply( [ sort keys $budget->%* ], [ sort keys %core ], 'keeps every field' );
	foreach my $field ( sort keys %core ) {
		is( $budget->$field(), $core{$field}, "$field" );
		}

	my $empty = $class->new;
	isa_ok( $empty, $class, 'with no argument' );
	is_deeply( [ keys $empty->%* ], [], 'no argument has no fields' );
	};

=item * overview

In an overview, each budget in C<resources> is a
L<Ghojo::Type::RateLimitResource> object with its fields and its name,
C<rate> is left out without a warning, and the hash reference passed
to C<new> is not changed.

=cut

subtest 'overview' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $hash = { %overview };
	my $overview = $class->new( $hash );
	isa_ok( $overview, $class );
	is_deeply( [ sort keys $overview->%* ], [ qw(resources) ], 'leaves out rate' );
	is( scalar @warnings, 0, 'does not warn about rate' );

	is_deeply( [ sort keys $overview->resources->%* ], [ qw(core search) ], 'keeps every budget' );
	my %expected = ( core => \%core, search => \%search );
	foreach my $name ( sort keys %expected ) {
		my $budget = $overview->resources->{$name};
		isa_ok( $budget, 'Ghojo::Type::RateLimitResource', $name );
		is( $budget->name, $name, "$name name" );
		foreach my $field ( sort keys $expected{$name}->%* ) {
			is( $budget->$field(), $expected{$name}{$field}, "$name $field" );
			}
		}

	ok( exists $hash->{rate}, 'rate is still in the argument' );
	is( ref $hash->{resources}{core}, 'HASH', 'core in the argument is still a hash' );
	};

=item * undefined fields

An undefined C<resources> stays undefined.

=cut

subtest 'undefined fields' => sub {
	my $overview = $class->new( { resources => undef } );
	ok( ! defined $overview->resources, 'undefined resources stays undefined' );
	};

=item * unknown keys

A key that is not a rate-limit field is left out, with a warning, in an
overview or in one of its budgets.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $budget = $class->new( { %core, bogus => 1 } );
	is_deeply( [ sort keys $budget->%* ], [ sort keys %core ], 'leaves out the unknown key' );

	my $overview = $class->new( { resources => { core => { %core, sham => 1 } } } );
	is_deeply( [ sort keys $overview->resources->{core}->%* ], [ sort 'name', keys %core ], 'leaves out the unknown budget key' );

	is( scalar @warnings, 2, 'warns twice' );
	like( $warnings[0], qr/does not accept key <bogus>/, 'warning names the key' );
	like( $warnings[1], qr/does not accept key <sham>/, 'warning names the budget key' );
	};

done_testing();

=back

=head1 SEE ALSO

L<Ghojo::Type::RateLimit>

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
