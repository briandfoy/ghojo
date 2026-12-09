#!perl

=encoding utf8

=head1 NAME

datetime.t - test Ghojo::Type::Value::DateTime

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Value::DateTime>, which holds a
timestamp from GitHub as a L<Time::Moment> object.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

use Time::Moment;

my $class = 'Ghojo::Type::Value::DateTime';

# string => [ epoch, offset in minutes ]
my %samples = (
	'2020-11-23T22:00:40Z'          => [ 1606168840,    0 ],
	'2019-12-06T14:20:20.000Z'      => [ 1575642020,    0 ],
	'2020-01-08T23:48:37.000-08:00' => [ 1578556117, -480 ],
	'2014-08-09T08:02:04+12:00'     => [ 1407528124,  720 ],
	'2014-08-09T08:02:04+00:00'     => [ 1407571324,    0 ],
	'2021-03-04T05:06:07+05:30'     => [ 1614814567,  330 ],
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

=item * moment

Each timestamp holds a L<Time::Moment> object with the right epoch and
offset.

=cut

subtest 'moment' => sub {
	foreach my $string ( sort keys %samples ) {
		my( $epoch, $offset ) = $samples{$string}->@*;
		my $time = $class->new( $string );
		isa_ok( $time, $class, $string );
		is_deeply( [ keys $time->%* ], [ 'moment' ], "$string has only moment" );
		isa_ok( $time->moment, 'Time::Moment', "$string moment" );
		is( $time->moment->epoch,  $epoch,  "$string epoch" );
		is( $time->moment->offset, $offset, "$string offset" );
		}
	};

=item * same moment

Timestamps written in different time zones for the same moment have the
same epoch.

=cut

subtest 'same moment' => sub {
	my @times = map { $class->new( $_ ) } qw(
		2020-01-09T07:48:37Z
		2020-01-08T23:48:37-08:00
		2020-01-09T20:48:37+13:00
		);
	is( $times[0]->moment->epoch, $times[1]->moment->epoch, 'UTC and -08:00' );
	is( $times[0]->moment->epoch, $times[2]->moment->epoch, 'UTC and +13:00' );
	};

=item * not timestamps

A string that is not an ISO 8601 timestamp with an offset, or that names a date
or time that doesn't exist, makes C<new> return nothing and warn, without dying.

=cut

subtest 'not timestamps' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my @bad = (
		'',
		'2020-11-23',
		'2020-11-23T22:00:40',
		'2020-11-23 22:00:40Z',
		'2020-11-23T22:00:40z',
		'2020-11-23T22:00:40-0800',
		'2020-11-23T22:00:40Z ',
		'2020-13-23T22:00:40Z',
		'2020-02-30T22:00:40Z',
		'2020-11-23T25:00:40Z',
		'٢٠٢٠-11-23T22:00:40Z',
		);

	foreach my $string ( @bad ) {
		@warnings = ();
		my @got = eval { $class->new( $string ) };
		is( $@, '', "<$string> does not die" );
		is( scalar @got, 0, "<$string> returns nothing" );
		is( scalar @warnings, 1, "<$string> warns once" );
		}

	@warnings = ();
	my @got = $class->new;
	is( scalar @got, 0, 'no argument returns nothing' );
	is( scalar @warnings, 1, 'no argument warns once' );
	};

=item * strings

Each timestamp turns into GitHub's string forms, in UTC and with its
offset, with and without milliseconds.

=cut

subtest 'strings' => sub {
	# string => [ utc, utc ms, offset, offset ms ]
	my %strings = (
		'2020-11-23T22:00:40Z' => [
			'2020-11-23T22:00:40Z',
			'2020-11-23T22:00:40.000Z',
			'2020-11-23T22:00:40+00:00',
			'2020-11-23T22:00:40.000+00:00',
			],
		'2020-01-08T23:48:37.123-08:00' => [
			'2020-01-09T07:48:37Z',
			'2020-01-09T07:48:37.123Z',
			'2020-01-08T23:48:37-08:00',
			'2020-01-08T23:48:37.123-08:00',
			],
		'2021-03-04T05:06:07+05:30' => [
			'2021-03-03T23:36:07Z',
			'2021-03-03T23:36:07.000Z',
			'2021-03-04T05:06:07+05:30',
			'2021-03-04T05:06:07.000+05:30',
			],
		);

	foreach my $string ( sort keys %strings ) {
		my( $utc, $utc_ms, $offset, $offset_ms ) = $strings{$string}->@*;
		my $time = $class->new( $string );
		is( $time->as_utc_string,       $utc,       "$string as_utc_string" );
		is( $time->as_utc_ms_string,    $utc_ms,    "$string as_utc_ms_string" );
		is( $time->as_offset_string,    $offset,    "$string as_offset_string" );
		is( $time->as_offset_ms_string, $offset_ms, "$string as_offset_ms_string" );
		}
	};

=item * other constructors

C<new_from_now> and C<new_from_now_utc> make the current time, with the
local offset or in UTC. C<new_from_moment> keeps the L<Time::Moment> it
is given, and returns nothing, with a warning, for anything else.

=cut

subtest 'other constructors' => sub {
	my $now = $class->new_from_now;
	isa_ok( $now, $class, 'new_from_now' );
	ok( abs( $now->moment->epoch - time ) < 5, 'new_from_now is now' );
	is( $now->moment->offset, Time::Moment->now->offset, 'new_from_now has the local offset' );

	my $now_utc = $class->new_from_now_utc;
	isa_ok( $now_utc, $class, 'new_from_now_utc' );
	ok( abs( $now_utc->moment->epoch - time ) < 5, 'new_from_now_utc is now' );
	is( $now_utc->moment->offset, 0, 'new_from_now_utc is in UTC' );

	my $moment = Time::Moment->from_string( '2020-01-08T23:48:37-08:00' );
	my $time = $class->new_from_moment( $moment );
	isa_ok( $time, $class, 'new_from_moment' );
	is( $time->moment, $moment, 'new_from_moment keeps the moment' );

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my @got = $class->new_from_moment( '2020-01-08T23:48:37-08:00' );
	is( scalar @got, 0, 'new_from_moment with a string returns nothing' );
	is( scalar @warnings, 1, 'new_from_moment with a string warns once' );
	like( $warnings[0], qr/not a Time::Moment/, 'warning says what is wrong' );
	};

done_testing();

=back

=head1 SEE ALSO

L<Ghojo::Type::Value::DateTime>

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
