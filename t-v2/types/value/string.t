#!perl

=encoding utf8

=head1 NAME

string.t - test Ghojo::Type::Value::String

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Value::String>, which holds one plain
string from a list of strings.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Value::String';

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

C<new> keeps the string in C<string>, without warnings, including the
empty string, a number, and characters beyond ASCII.

=cut

subtest 'new' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	foreach my $string ( 'Perl', 'C++', 'continuous-integration/travis-ci', '', 37, "caf\x{e9}" ) {
		@warnings = ();
		my $value = $class->new( $string );
		isa_ok $value, $class, "<$string>";
		is_deeply [ keys $value->%* ], [ 'string' ], "<$string> has only string";
		is $value->string, $string, "<$string> string";
		is scalar @warnings, 0, "<$string> does not warn";
		}
	};

=item * not strings

Missing, C<undef>, or reference values make C<new> return nothing, with
one warning, without dying.

=cut

subtest 'not strings' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my %bad = (
		'no argument' => sub { $class->new },
		'undef'       => sub { $class->new( undef ) },
		'array ref'   => sub { $class->new( [ 'Perl' ] ) },
		'hash ref'    => sub { $class->new( { string => 'Perl' } ) },
		'scalar ref'  => sub { $class->new( \ 'Perl' ) },
		);

	foreach my $label ( sort keys %bad ) {
		@warnings = ();
		my @got = eval { $bad{$label}->() };
		is $@, '', "$label does not die";
		is scalar @got, 0, "$label returns nothing";
		is scalar @warnings, 1, "$label warns once";
		}
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Value::String>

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
