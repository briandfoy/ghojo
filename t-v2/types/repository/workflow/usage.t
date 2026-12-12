#!perl

=encoding utf8

=head1 NAME

usage.t - test Ghojo::Type::Repository::Workflow::Usage

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Workflow::Usage>, which
holds the billable time of a workflow in the current billing cycle.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Workflow::Usage';

my %usage = (
	billable => {
		UBUNTU  => { total_ms => 180000 },
		MACOS   => { total_ms => 240000 },
		WINDOWS => { total_ms => 300000 },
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
	my $usage = $class->new( { %usage } );
	isa_ok $usage, $class;
	is_deeply [ sort keys $usage->%* ], [ qw(billable) ], 'keeps every field';
	};

=item * fields

C<billable> is a method that returns its value, a hash reference.

=cut

subtest 'fields' => sub {
	my $usage = $class->new( { %usage } );
	is ref $usage->billable, 'HASH', 'billable is a hash';
	is_deeply [ sort keys $usage->billable->%* ], [ qw(MACOS UBUNTU WINDOWS) ], 'billable operating systems';
	is $usage->billable->{UBUNTU}{total_ms}, 180000, 'UBUNTU total_ms';
	is $usage->billable->{MACOS}{total_ms}, 240000, 'MACOS total_ms';
	is $usage->billable->{WINDOWS}{total_ms}, 300000, 'WINDOWS total_ms';

	my $none = $class->new( { billable => {} } );
	isa_ok $none, $class, 'with no usage';
	is_deeply $none->billable, {}, 'empty billable';
	};

=item * missing required fields

Without C<billable>, C<new> warns and returns nothing. With no
argument, it does the same.

=cut

subtest 'missing required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new( {} ), 'no object without billable';
	is scalar @warnings, 1, 'warns once without billable';
	like $warnings[0], qr/\Q$class\E is missing required key <billable>/, 'warning names billable';

	@warnings = ();
	ok ! defined $class->new, 'no object with no argument';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/\Q$class\E is missing required key <billable>/, 'warning names billable';
	};

=item * unknown keys

A key that is not a usage field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $usage = $class->new( { %usage, bogus => 1 } );
	is_deeply [ sort keys $usage->%* ], [ qw(billable) ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Workflow::Usage>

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
