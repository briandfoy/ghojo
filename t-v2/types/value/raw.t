#!perl

=encoding utf8

=head1 NAME

raw.t - test Ghojo::Type::Value::Raw

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Value::Raw>, which holds a body
exactly as GitHub sent it.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Value::Raw';

my $text = "Hello World!\n";

# the first eight bytes of a PNG file, then a NUL and a high byte
my $bytes = "\x89PNG\r\n\x1a\n\x00\xff";

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has C<new> and C<new_from_string>.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	isa_ok $class, 'Ghojo::Type::Base';
	isa_ok $class, 'Hash::AsObject';
	can_ok $class, qw(new new_from_string);
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

C<new> keeps the body in C<content>, without warnings.

=cut

subtest 'new' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $value = $class->new( { content => $text } );
	isa_ok $value, $class;
	is_deeply [ keys $value->%* ], [ 'content' ], 'has only content';
	is $value->content, $text, 'content';
	is scalar @warnings, 0, 'does not warn';
	};

=item * new_from_string

C<new_from_string> keeps the body in C<content>, without warnings.

=cut

subtest 'new_from_string' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $value = $class->new_from_string( $text );
	isa_ok $value, $class;
	is $value->content, $text, 'content';
	is scalar @warnings, 0, 'does not warn';
	};

=item * bytes

Binary data comes back byte for byte.

=cut

subtest 'bytes' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $value = $class->new_from_string( $bytes );
	isa_ok $value, $class;
	is $value->content, $bytes, 'content';
	is length $value->content, 10, 'has all ten bytes';
	is scalar @warnings, 0, 'does not warn';
	};

=item * empty

An empty body is the empty string.

=cut

subtest 'empty' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $value = $class->new_from_string( '' );
	isa_ok $value, $class;
	is $value->content, '', 'content is empty';
	is scalar @warnings, 0, 'does not warn';
	};

=item * no content

Missing, C<undef>, or reference content makes C<new> and
C<new_from_string> return nothing, with one warning.

=cut

subtest 'no content' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my %bad = (
		'no argument'     => sub { $class->new },
		'empty hash'      => sub { $class->new( {} ) },
		'undef content'   => sub { $class->new( { content => undef } ) },
		'scalar ref'      => sub { $class->new( { content => \$text } ) },
		'no string'       => sub { $class->new_from_string },
		'undef string'    => sub { $class->new_from_string( undef ) },
		);

	foreach my $label ( sort keys %bad ) {
		@warnings = ();
		my @got = $bad{$label}->();
		is scalar @got, 0, "$label returns nothing";
		is scalar @warnings, 1, "$label warns once";
		}
	};

=item * unknown keys

A key that is not C<content> is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $value = $class->new( { content => $text, bogus => 1 } );
	is_deeply [ keys $value->%* ], [ 'content' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Value::Raw>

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
