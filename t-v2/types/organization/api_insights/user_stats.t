#!perl

=encoding utf8

=head1 NAME

user_stats.t - test Ghojo::Type::Organization::ApiInsights::UserStats

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::ApiInsights::UserStats>,
which holds how much one actor used an organization's API for a user.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::ApiInsights::UserStats';

my %stats = (
	actor_type                 => 'oauth_app',
	actor_id                   => 954453,
	actor_name                 => 'GitHub Actions',
	integration_id             => undef,
	oauth_application_id       => 1245,
	total_request_count        => 544665,
	rate_limited_request_count => 13,
	);

my %timestamps = (
	last_request_timestamp      => '2024-09-18T15:43:03Z',
	last_rate_limited_timestamp => '2024-09-18T06:30:09Z',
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

The object keeps every user stats field it is given, and has no fields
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

=item * timestamps

C<last_request_timestamp> and C<last_rate_limited_timestamp> are
L<Ghojo::Type::Value::DateTime> objects, and an undefined one stays
undefined.

=cut

subtest 'timestamps' => sub {
	my $stats = $class->new( { %stats, %timestamps } );
	foreach my $field ( sort keys %timestamps ) {
		isa_ok $stats->$field(), 'Ghojo::Type::Value::DateTime', $field;
		}
	is $stats->last_request_timestamp->as_utc_string, '2024-09-18T15:43:03Z', 'last_request_timestamp keeps the time';

	my $undefined = $class->new( { %stats, last_rate_limited_timestamp => undef } );
	ok ! defined $undefined->last_rate_limited_timestamp, 'undefined last_rate_limited_timestamp stays undefined';
	};

=item * unknown keys

A key that is not a user stats field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $stats = $class->new( { actor_name => 'GitHub Actions', bogus => 1 } );
	is_deeply [ keys $stats->%* ], [ 'actor_name' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::ApiInsights::UserStats>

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
