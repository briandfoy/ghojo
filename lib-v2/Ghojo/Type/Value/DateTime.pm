package Ghojo::Type::Value::DateTime;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);
use Time::Moment;

sub _accepts ( $class ) { qw(moment) }

=encoding utf8

=head1 NAME

Ghojo::Type::Value::DateTime - a timestamp from GitHub

=head1 SYNOPSIS

	use Ghojo::Type::Value::DateTime;

	my $time = Ghojo::Type::Value::DateTime->new( '2020-01-08T23:48:37.000-08:00' );

	say $time->moment->epoch;   # 1578556117
	say $time->moment->offset;  # -480, in minutes
	say $time->moment;          # 2020-01-08T23:48:37-08:00

	say $time->as_utc_string;        # 2020-01-09T07:48:37Z
	say $time->as_utc_ms_string;     # 2020-01-09T07:48:37.000Z
	say $time->as_offset_string;     # 2020-01-08T23:48:37-08:00
	say $time->as_offset_ms_string;  # 2020-01-08T23:48:37.000-08:00

	my $now     = Ghojo::Type::Value::DateTime->new_from_now;
	my $now_utc = Ghojo::Type::Value::DateTime->new_from_now_utc;
	my $from_tm = Ghojo::Type::Value::DateTime->new_from_moment( Time::Moment->now );

=head1 DESCRIPTION

This represents a timestamp, a moment in time and its offset from UTC.
GitHub sends timestamps as ISO 8601 strings, such as:

	2020-11-23T22:00:40Z
	2019-12-06T14:20:20.000Z
	2020-01-08T23:48:37.000-08:00
	2014-08-09T08:02:04+12:00

Timestamps come from the fields that the API schemas mark with
C<format: date-time>, such as C<created_at> and C<updated_at>.

=head2 Class methods

=over 4

=item * new( STRING )

Create a new timestamp from STRING, a timestamp as GitHub sends it. If
STRING is not an ISO 8601 timestamp with a time and an offset, or names
a date or time that doesn't exist, such as month 13, C<new> returns the
empty list.

=cut

sub new ( $class, $string = '' ) {
	my $tm = eval { Time::Moment->from_string( $string ) } or do {
		carp "Could not parse <$string> as a moment";
		return;
		};
	$class->new_from_moment($tm);
	}

=item * new_from_now()

Return an instance to represent the current time in the local timezone.

=cut

sub new_from_now ($class) {
	$class->new_from_moment( Time::Moment->now );
	}

=item * new_from_now_utc()

Return an instance to represent the current time in the UTC timezone.

=cut

sub new_from_now_utc ($class) {
	$class->new_from_moment( Time::Moment->now_utc );
	}

=item * new_from_moment(TIME_MOMENT)

Return an instance to represent the current time represented the the L<Time::Moment>
argument.

=cut

sub new_from_moment ($class, $tm) {
	unless( $tm isa 'Time::Moment' ) {
		carp "Argument is not a Time::Moment instance";
		return;
		}

	$class->SUPER::new( { moment => $tm } );
	}

=back

=head2 Instance methods

=over 4

=item * as_utc_string()

Return the timestamp in UTC in GitHub's most common form, such as
C<2020-11-23T22:00:40Z>.

=cut

sub as_utc_string ($self) {
	$self->moment->at_utc->strftime( '%Y-%m-%dT%H:%M:%SZ' );
	}

=item * as_utc_ms_string()

Return the timestamp in UTC with milliseconds, such as
C<2019-12-06T14:20:20.000Z>.

=cut

sub as_utc_ms_string ($self) {
	$self->moment->at_utc->strftime( '%Y-%m-%dT%H:%M:%S.%3NZ' );
	}

=item * as_offset_string()

Return the timestamp with its offset from UTC, such as
C<2020-01-08T23:48:37-08:00>. A timestamp in UTC has the offset
C<+00:00>.

=cut

sub as_offset_string ($self) {
	$self->moment->strftime( '%Y-%m-%dT%H:%M:%S%:z' );
	}

=item * as_offset_ms_string()

Return the timestamp with milliseconds and its offset from UTC, such as
C<2020-01-08T23:48:37.000-08:00>. A timestamp in UTC has the offset
C<+00:00>.

=cut

sub as_offset_ms_string ($self) {
	$self->moment->strftime( '%Y-%m-%dT%H:%M:%S.%3N%:z' );
	}

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * moment

Returns a L<Time::Moment> instance for the DateTime.

=back

=head1 SEE ALSO

=over 4

=item * Time::Moment

L<Time::Moment>

=item * ISO 8601 date and time format

L<https://en.wikipedia.org/wiki/ISO_8601>

=item * GitHub's REST API timestamps

L<https://docs.github.com/en/rest/using-the-rest-api/timezones-and-the-rest-api?apiVersion=2026-03-10>

=back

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

__PACKAGE__
