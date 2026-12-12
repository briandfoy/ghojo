#!perl

=encoding utf8

=head1 NAME

jit_config.t - test Ghojo::Type::Runner::JitConfig

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Runner::JitConfig>, which holds the
configuration for a just-in-time runner.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Runner::JitConfig';

my %jit = (
	encoded_jit_config => 'abc123',
	runner             => {
		id     => 23,
		name   => 'New runner',
		os     => 'unknown',
		status => 'offline',
		busy   => false,
		labels => [
			{ id => 5,  name => 'self-hosted', type => 'read-only' },
			{ id => 21, name => 'no-gpu',      type => 'custom'    },
			],
		},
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
	my $jit = $class->new( { %jit } );
	isa_ok $jit, $class;
	is_deeply [ sort keys $jit->%* ], [ qw(encoded_jit_config runner) ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, and the runner is a
L<Ghojo::Type::Runner>.

=cut

subtest 'fields' => sub {
	my $jit = $class->new( { %jit } );
	is $jit->encoded_jit_config, 'abc123', 'encoded_jit_config';

	my $runner = $jit->runner;
	isa_ok $runner, 'Ghojo::Type::Runner', 'runner';
	is $runner->id, 23, 'runner id';
	is $runner->name, 'New runner', 'runner name';
	is $runner->os, 'unknown', 'runner os';
	is $runner->status, 'offline', 'runner status';
	ok ! $runner->busy, 'runner is not busy';
	is scalar $runner->labels->@*, 2, 'runner has two labels';
	isa_ok $runner->labels->[1], 'Ghojo::Type::Runner::Label', 'second label';
	is $runner->labels->[1]->name, 'no-gpu', 'second label name';
	};

=item * missing required fields

Without C<encoded_jit_config> or C<runner>, C<new> warns and returns
undef. With no argument, it does the same. A required field that is
there but undefined is fine.

=cut

subtest 'missing required fields' => sub {
	foreach my $field ( qw(encoded_jit_config runner) ) {
		my %hash = %jit;
		delete $hash{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $jit = $class->new( \%hash );
		ok ! defined $jit, "no $field returns undef";
		is scalar @warnings, 1, "no $field warns once";
		like $warnings[0], qr/is missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no argument returns undef';
	is scalar @warnings, 1, 'no argument warns once';

	my $null = $class->new( { %jit, runner => undef } );
	isa_ok $null, $class, 'undefined runner';
	ok ! defined $null->runner, 'undefined runner stays undefined';
	is scalar @warnings, 1, 'undefined runner does not warn';
	};

=item * unknown keys

A key that is not a field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $jit = $class->new( { %jit, bogus => 1 } );
	is_deeply [ sort keys $jit->%* ], [ qw(encoded_jit_config runner) ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Runner::JitConfig>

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
