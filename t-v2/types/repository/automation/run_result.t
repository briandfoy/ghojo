#!perl

=encoding utf8

=head1 NAME

run_result.t - test Ghojo::Type::Repository::Automation::RunResult

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Automation::RunResult>,
which holds GitHub's answer to a request to run an automation.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Automation::RunResult';

my %result = (
	task_id       => '6f7b2fd5-bc70-4f55-befe-8653bd76045f',
	automation_id => 'a1b2c3d4-e5f6-7890-abcd-ef1234567890',
	event         => 'manual',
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
	my $result = $class->new( { %result } );
	isa_ok $result, $class;
	is_deeply [ sort keys $result->%* ], [ qw(automation_id event task_id) ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $result = $class->new( { %result } );
	is $result->task_id, '6f7b2fd5-bc70-4f55-befe-8653bd76045f', 'task_id';
	is $result->automation_id, 'a1b2c3d4-e5f6-7890-abcd-ef1234567890', 'automation_id';
	is $result->event, 'manual', 'event';
	};

=item * required fields

C<new> warns and returns nothing when a required field is missing,
and when it is given nothing. A required field that is present but
C<undef> is still accepted.

=cut

subtest 'required fields' => sub {
	foreach my $field ( qw(task_id automation_id event) ) {
		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my %missing = %result;
		delete $missing{$field};
		ok ! defined $class->new( { %missing } ), "nothing without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/\Q$class\E is missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'nothing with no argument';
	is scalar @warnings, 1, 'no argument warns once';

	my $null = $class->new( { %result, task_id => undef } );
	isa_ok $null, $class, 'undefined task_id';
	};

=item * unknown keys

A key that is not a run result field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $result = $class->new( { %result, bogus => 1 } );
	is_deeply [ sort keys $result->%* ], [ qw(automation_id event task_id) ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Automation::RunResult>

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
