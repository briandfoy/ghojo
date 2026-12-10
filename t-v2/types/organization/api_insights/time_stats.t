#!perl

=encoding utf8

=head1 NAME

time_stats.t - test Ghojo::Type::Organization::ApiInsights::TimeStats

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::ApiInsights::TimeStats>,
which holds API use in an organization during one slice of time.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::ApiInsights::TimeStats';

my %stats = (
	total_request_count        => 10587,
	rate_limited_request_count => 18,
	);

my %timestamps = (
	timestamp => '2024-09-11T15:05:00Z',
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and
L<Hash::AsObject>, and has C<new>.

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

The object keeps every time stats field it is given, and has no fields
when it is given nothing.

=cut

subtest 'new' => sub {
	my %hash = ( %stats, %timestamps );
	my $stats = $class->new( { %hash } );
	isa_ok $stats, $class;
	is_deeply [ sort keys $stats->%* ], [ sort keys %hash ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $stats = $class->new( { %stats } );
	foreach my $field ( sort keys %stats ) {
		is $stats->$field(), $stats{$field}, "$field";
		}
	};

=item * timestamp

C<timestamp> is a L<Ghojo::Type::Value::DateTime>, and an undefined
one stays undefined.

=cut

subtest 'timestamp' => sub {
	my $stats = $class->new( { %stats, %timestamps } );
	isa_ok $stats->timestamp, 'Ghojo::Type::Value::DateTime', 'timestamp';
	is $stats->timestamp->as_utc_string, '2024-09-11T15:05:00Z', 'timestamp keeps the time';

	my $undefined = $class->new( { %stats, timestamp => undef } );
	ok ! defined $undefined->timestamp, 'undefined timestamp stays undefined';
	};

=item * unknown keys

A key that is not a time stats field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $stats = $class->new( { total_request_count => 1, bogus => 1 } );
	is_deeply [ keys $stats->%* ], [ 'total_request_count' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::ApiInsights::TimeStats>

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
