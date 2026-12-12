#!perl

=encoding utf8

=head1 NAME

usage.t - test Ghojo::Type::Repository::Workflow::Run::Usage

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Workflow::Run::Usage>,
which holds the billable time of a workflow run.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Workflow::Run::Usage';

my %usage = (
	billable => {
		UBUNTU => {
			total_ms => 180000,
			jobs     => 1,
			job_runs => [ { job_id => 1, duration_ms => 180000 } ],
			},
		MACOS => {
			total_ms => 240000,
			jobs     => 4,
			job_runs => [
				{ job_id => 2, duration_ms => 60000 },
				{ job_id => 3, duration_ms => 60000 },
				{ job_id => 4, duration_ms => 60000 },
				{ job_id => 5, duration_ms => 60000 },
				],
			},
		WINDOWS => {
			total_ms => 300000,
			jobs     => 2,
			},
		},
	run_duration_ms => 500000,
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
	my $usage = $class->new( { %usage } );
	isa_ok $usage, $class;
	is_deeply [ sort keys $usage->%* ], [ qw(billable run_duration_ms) ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, and C<billable> stays
a hash reference.

=cut

subtest 'fields' => sub {
	my $usage = $class->new( { %usage } );
	is $usage->run_duration_ms, 500000, 'run_duration_ms';

	is ref $usage->billable, 'HASH', 'billable is a hash';
	is_deeply [ sort keys $usage->billable->%* ], [ qw(MACOS UBUNTU WINDOWS) ], 'billable operating systems';
	is $usage->billable->{UBUNTU}{total_ms}, 180000, 'UBUNTU total_ms';
	is $usage->billable->{MACOS}{jobs}, 4, 'MACOS jobs';
	is scalar $usage->billable->{MACOS}{job_runs}->@*, 4, 'MACOS job_runs';
	is $usage->billable->{UBUNTU}{job_runs}[0]{duration_ms}, 180000, 'UBUNTU job run duration_ms';

	my $short = $class->new( { billable => {} } );
	isa_ok $short, $class, 'with only billable';
	ok ! defined $short->run_duration_ms, 'no run_duration_ms';
	};

=item * missing required fields

Without C<billable>, C<new> warns and returns nothing. With no
argument, it does the same.

=cut

subtest 'missing required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new( { run_duration_ms => 500000 } ), 'no object without billable';
	is scalar @warnings, 1, 'warns once without billable';
	like $warnings[0], qr/\Q$class\E is missing required key <billable>/, 'warning names billable';

	ok ! defined $class->new, 'no object with no argument';
	is scalar @warnings, 2, 'no argument warns once';
	};

=item * unknown keys

A key that is not a usage field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $usage = $class->new( { %usage, bogus => 1 } );
	is_deeply [ sort keys $usage->%* ], [ qw(billable run_duration_ms) ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Workflow::Run::Usage>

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
