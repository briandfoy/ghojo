package Ghojo::Type::Value::Date;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);
use Time::Moment;

sub _accepts ( $class ) { qw(moment) }

=encoding utf8

=head1 NAME

Ghojo::Type::Value::Date - a calendar date from GitHub

=head1 SYNOPSIS

	use Ghojo::Type::Value::Date;

	my $date = Ghojo::Type::Value::Date->new( '2022-11-28' );

	say $date->as_string;       # 2022-11-28
	say $date->moment->year;    # 2022
	say $date->moment->epoch;   # 1669593600, midnight UTC

=head1 DESCRIPTION

This represents a calendar date, a day without a time of day. GitHub
sends dates as ISO 8601 strings, such as C<2022-11-28>, in the fields
and lists that the API schemas mark with C<format: date>, such as the
REST API versions from C<meta/get-all-versions>.

=head2 Class methods

=over 4

=item * new( STRING )

Create a new date from STRING, a date as GitHub sends it. If STRING is
not a date in the form C<YYYY-MM-DD>, or names a date that doesn't
exist, such as month 13 or February 30, C<new> warns and returns the
empty list.

=cut

sub new ( $class, $string = '' ) {
	$string //= '';

	my $tm = $string =~ m/\A[0-9]{4}-[0-9]{2}-[0-9]{2}\z/
		&& eval { Time::Moment->from_string( "${string}T00:00:00Z" ) };

	unless( $tm ) {
		carp "Could not parse <$string> as a date";
		return;
		}

	$class->SUPER::new( { moment => $tm } );
	}

=back

=head2 Instance methods

=over 4

=item * as_string()

Return the date in GitHub's form, such as C<2022-11-28>.

=cut

sub as_string ($self) {
	$self->moment->strftime( '%Y-%m-%d' );
	}

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * moment

Returns a L<Time::Moment> instance for the start of the date, at
midnight UTC.

=back

=head1 SEE ALSO

=over 4

=item * Time::Moment

L<Time::Moment>

=item * ISO 8601 date and time format

L<https://en.wikipedia.org/wiki/ISO_8601>

=item * Get all API versions

L<https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#get-all-api-versions>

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
