#!perl

=encoding utf8

=head1 NAME

date.t - test Ghojo::Type::Value::Date

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Value::Date>, which holds a calendar
date from GitHub as a L<Time::Moment> object at midnight UTC.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

# string => epoch of midnight UTC
my %samples = (
	'2021-01-01' => 1609459200,
	'2022-11-28' => 1669593600,
	'2024-02-29' => 1709164800,
	'2026-03-10' => 1773100800,
	);

my $class = 'Ghojo::Type::Value::Date';

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has C<new> and C<as_string>.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	isa_ok $class, 'Ghojo::Type::Base';
	isa_ok $class, 'Hash::AsObject';
	can_ok $class, qw(new as_string);
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * moment

Each date holds a L<Time::Moment> object at midnight UTC on that day,
and turns back into the same string, without warnings.

=cut

subtest 'moment' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	foreach my $string ( sort keys %samples ) {
		my $date = $class->new( $string );
		isa_ok $date, $class, $string;
		is_deeply [ keys $date->%* ], [ 'moment' ], "$string has only moment";
		isa_ok $date->moment, 'Time::Moment', "$string moment";
		is $date->moment->epoch,  $samples{$string}, "$string epoch";
		is $date->moment->offset, 0, "$string is in UTC";
		is $date->as_string, $string, "$string as_string";
		}

	is scalar @warnings, 0, 'does not warn';
	};

=item * not dates

A string that is not a date in the form C<YYYY-MM-DD>, or that names a
date that doesn't exist, makes C<new> return nothing and warn once,
without dying.

=cut

subtest 'not dates' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my @bad = (
		'',
		'2022',
		'2022-11',
		'20221128',
		'2022-11-28T00:00:00Z',
		'2022-11-28 ',
		' 2022-11-28',
		'2022-13-01',
		'2022-02-29',
		'2022-11-31',
		'2022-00-10',
		'22-11-28',
		'٢٠٢٢-11-28',
		);

	foreach my $string ( @bad ) {
		@warnings = ();
		my @got = eval { $class->new( $string ) };
		is $@, '', "<$string> does not die";
		is scalar @got, 0, "<$string> returns nothing";
		is scalar @warnings, 1, "<$string> warns once";
		}

	my %no_string = (
		'no argument' => sub { $class->new },
		'undef'       => sub { $class->new( undef ) },
		'array ref'   => sub { $class->new( [ '2022-11-28' ] ) },
		);

	foreach my $label ( sort keys %no_string ) {
		@warnings = ();
		my @got = eval { $no_string{$label}->() };
		is $@, '', "$label does not die";
		is scalar @got, 0, "$label returns nothing";
		is scalar @warnings, 1, "$label warns once";
		}
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Value::Date>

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
