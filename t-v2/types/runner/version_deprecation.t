#!perl

=encoding utf8

=head1 NAME

version_deprecation.t - test Ghojo::Type::Runner::VersionDeprecation

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Runner::VersionDeprecation>, which
holds the end-of-life schedule for a version of the self-hosted runner
software.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Runner::VersionDeprecation';

my %required = (
	runner_version => '2.328.0',
	);

my %full = (
	%required,
	registration_deprecates_at => '2026-09-29T00:00:00Z',
	runtime_deprecates_at      => '2025-12-16T17:40:26Z',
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

The object keeps every field it is given, with only the required
fields and with every field.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ required => \%required ], [ full => \%full ] ) {
		my( $name, $hash ) = $shape->@*;
		my $schedule = $class->new( { $hash->%* } );
		isa_ok $schedule, $class, $name;
		is_deeply [ sort keys $schedule->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, the two times are
L<Ghojo::Type::Value::DateTime> objects, and an undefined time stays
undefined.

=cut

subtest 'fields' => sub {
	my $schedule = $class->new( { %full } );
	is $schedule->runner_version, '2.328.0', 'runner_version';

	isa_ok $schedule->registration_deprecates_at, 'Ghojo::Type::Value::DateTime', 'registration_deprecates_at';
	is $schedule->registration_deprecates_at->moment, '2026-09-29T00:00:00Z', 'registration_deprecates_at keeps the moment';
	isa_ok $schedule->runtime_deprecates_at, 'Ghojo::Type::Value::DateTime', 'runtime_deprecates_at';
	is $schedule->runtime_deprecates_at->moment, '2025-12-16T17:40:26Z', 'runtime_deprecates_at keeps the moment';

	my $open = $class->new( { %required, registration_deprecates_at => undef, runtime_deprecates_at => undef } );
	isa_ok $open, $class, 'with undefined times';
	ok ! defined $open->registration_deprecates_at, 'undefined registration_deprecates_at stays undefined';
	ok ! defined $open->runtime_deprecates_at, 'undefined runtime_deprecates_at stays undefined';
	};

=item * missing required fields

Without C<runner_version>, C<new> warns and returns nothing.

=cut

subtest 'missing required fields' => sub {
	my %hash = %full;
	delete $hash{runner_version};

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new( \%hash ), 'no object without runner_version';
	is scalar @warnings, 1, 'warns once without runner_version';
	like $warnings[0], qr/missing required key <runner_version>/, 'warning names runner_version';

	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a schedule field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $schedule = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $schedule->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Runner::VersionDeprecation>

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
