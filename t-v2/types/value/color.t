#!perl

=encoding utf8

=head1 NAME

color.t - test Ghojo::Type::Value::Color

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Value::Color>, which holds a color as
a hex code or a color name.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Value::Color';

my @hex   = qw(f29513 FFFFFF 000000 a1B2c3);
my @names = qw(
	blue gray green orange pink purple red yellow
	BLUE GRAY GREEN ORANGE PINK PURPLE RED YELLOW
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has its methods.

=cut

subtest 'sanity' => sub {
	use_ok( $class );
	isa_ok( $class, 'Ghojo::Type::Base' );
	isa_ok( $class, 'Hash::AsObject' );
	can_ok( $class, qw(new new_from_hex new_from_name color_names color_map as_hex as_name) );
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * color_names

C<color_names> returns the eight color names, in lowercase.

=cut

subtest 'color_names' => sub {
	is_deeply(
		[ $class->color_names ],
		[ qw(blue gray green orange pink purple red yellow) ],
		'the eight names'
		);
	};

=item * color_map

C<color_map> pairs each of the eight names with its hex code.

=cut

my %map = (
	blue   => '0969da',
	gray   => '6e7781',
	green  => '1a7f37',
	orange => 'bc4c00',
	pink   => 'bf3989',
	purple => '8250df',
	red    => 'cf222e',
	yellow => '9a6700',
	);

subtest 'color_map' => sub {
	is_deeply( { $class->color_map }, \%map, 'the eight pairs' );
	};

=item * name to hex and back

Each color name, in lowercase or uppercase, and each mapped hex code,
in either case and with or without a C<#>, stores both its lowercase
name and its lowercase hex code, and C<as_name> and C<as_hex> return
them without warning.

=cut

subtest 'name to hex and back' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	foreach my $name ( sort keys %map ) {
		my @colors = (
			( map { [ $_, $class->new_from_name( $_ ) ] } $name, uc $name ),
			( map { [ $_, $class->new_from_hex( $_ ) ] } $map{$name}, uc $map{$name}, "#$map{$name}" ),
			);
		foreach my $pair ( @colors ) {
			my( $string, $color ) = $pair->@*;
			is( $color->name,    $name,       "$string name" );
			is( $color->hex,     $map{$name}, "$string hex" );
			is( $color->as_name, $name,       "$string as_name" );
			is( $color->as_hex,  $map{$name}, "$string as_hex" );
			}
		}
	is( scalar @warnings, 0, 'no warnings' );
	};

=item * hex with no name

A hex code that is not in the map stores its hex code, in lowercase,
and no name. C<as_name> warns and returns nothing.

=cut

subtest 'hex with no name' => sub {
	my $color = $class->new_from_hex( 'F29513' );
	is( $color->as_hex, 'f29513', 'as_hex is lowercase' );
	ok( ! exists $color->{name}, 'stores no name' );

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my @name = $color->as_name;
	is( scalar @name, 0, 'as_name returns nothing' );
	is( scalar @warnings, 1, 'as_name warns once' );
	like( $warnings[0], qr/Color <f29513> has no name/, 'warning names the color' );
	};

=item * name with no hex

A color made with C<new> from only a name has no hex code, and
C<as_hex> warns and returns nothing.

=cut

subtest 'name with no hex' => sub {
	my $color = $class->new( { name => 'red' } );
	is( $color->as_name, 'red', 'as_name' );

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my @hex = $color->as_hex;
	is( scalar @hex, 0, 'as_hex returns nothing' );
	is( scalar @warnings, 1, 'as_hex warns once' );
	like( $warnings[0], qr/Color has no hex code/, 'warning says what is missing' );
	};

=item * hex codes

A hex code that is not in the map stores only its hex code, in
lowercase, and does not warn.

=cut

subtest 'hex codes' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	foreach my $string ( @hex ) {
		my $color = $class->new_from_hex( $string );
		isa_ok( $color, $class, $string );
		is_deeply( [ keys $color->%* ], [ 'hex' ], "$string stores only hex" );
		is( $color->hex, lc $string, "$string hex" );
		}
	is( scalar @warnings, 0, 'no warnings' );
	};

=item * color names

A color name, in lowercase or uppercase, stores its lowercase name and
its hex code, and does not warn.

=cut

subtest 'color names' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	foreach my $string ( @names ) {
		my $color = $class->new_from_name( $string );
		isa_ok( $color, $class, $string );
		is_deeply( [ sort keys $color->%* ], [ qw(hex name) ], "$string stores hex and name" );
		is( $color->name, lc $string, "$string name" );
		}
	is( scalar @warnings, 0, 'no warnings' );
	};

=item * new

C<new> makes a color from a hash with a valid lowercase hex code, with
or without a leading C<#> that it drops, a valid lowercase name, or
both when they go together. Anything else makes it return nothing and
warn once, saying what is wrong.

=cut

subtest 'new' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my @good = (
		{ hex  => 'cf222e' },
		{ hex  => 'f29513' },
		{ name => 'red' },
		{ hex  => 'cf222e', name => 'red' },
		);
	foreach my $hash ( @good ) {
		my $label = join ', ', map { "$_ => $hash->{$_}" } sort keys $hash->%*;
		my $color = $class->new( { $hash->%* } );
		isa_ok( $color, $class, $label );
		is_deeply( { $color->%* }, $hash, "$label keeps its members" );
		}

	foreach my $hash ( { hex => '#cf222e' }, { hex => '#cf222e', name => 'red' } ) {
		my $label = join ', ', map { "$_ => $hash->{$_}" } sort keys $hash->%*;
		my $color = $class->new( { $hash->%* } );
		isa_ok( $color, $class, $label );
		is( $color->hex, 'cf222e', "$label drops the #" );
		}
	is( scalar @warnings, 0, 'good hashes do not warn' );

	my @bad = (
		[ {},                                   qr/neither a hex code nor a name/ ],
		[ { hex  => 'CF222E' },                 qr/hex code <CF222E> is not six lowercase hex digits/ ],
		[ { hex  => '##cf222e' },               qr/hex code <#cf222e> is not six lowercase hex digits/ ],
		[ { hex  => '#CF222E' },                qr/hex code <CF222E> is not six lowercase hex digits/ ],
		[ { hex  => 'cf222' },                  qr/hex code <cf222> is not six lowercase hex digits/ ],
		[ { name => 'RED' },                    qr/name <RED> does not have a hex value/ ],
		[ { name => 'black' },                  qr/name <black> does not have a hex value/ ],
		[ { hex  => '0969da', name => 'red' },  qr/name <red> does not go with hex code <0969da>/ ],
		[ { hex  => 'f29513', name => 'red' },  qr/name <red> does not go with hex code <f29513>/ ],
		);
	foreach my $case ( @bad ) {
		my( $hash, $pattern ) = $case->@*;
		my $label = join( ', ', map { "$_ => $hash->{$_}" } sort keys $hash->%* ) || 'empty';
		@warnings = ();
		my @got = $class->new( { $hash->%* } );
		is( scalar @got, 0, "$label returns nothing" );
		is( scalar @warnings, 1, "$label warns once" );
		like( $warnings[0], $pattern, "$label warning says what is wrong" );
		}

	@warnings = ();
	my @got = $class->new;
	is( scalar @got, 0, 'no argument returns nothing' );
	is( scalar @warnings, 1, 'no argument warns once' );
	};

=item * new_from_hex

C<new_from_hex> makes a color from a hex code, with or without a
leading C<#>, with its name when the map has one. It drops the C<#>.
It refuses a color name or anything else, with a warning.

=cut

subtest 'new_from_hex' => sub {
	foreach my $string ( '0969DA', '#0969DA', '#0969da' ) {
		my $blue = $class->new_from_hex( $string );
		isa_ok( $blue, $class, $string );
		is( $blue->hex,  '0969da', "$string hex" );
		is( $blue->name, 'blue',   "$string name" );
		}

	my $label = $class->new_from_hex( '#f29513' );
	is_deeply( [ keys $label->%* ], [ 'hex' ], 'unmapped hex stores only hex' );
	is( $label->hex, 'f29513', 'unmapped hex drops the #' );

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	foreach my $string ( 'red', 'f2951', '#f2951', '##f29513', 'f29513#', '#', '' ) {
		@warnings = ();
		my @got = $class->new_from_hex( $string );
		is( scalar @got, 0, "<$string> returns nothing" );
		is( scalar @warnings, 1, "<$string> warns once" );
		like( $warnings[0], qr/Could not parse <\Q$string\E> as a hex color/, "<$string> warning names the string" );
		}

	@warnings = ();
	my @got = $class->new_from_hex;
	is( scalar @got, 0, 'no argument returns nothing' );
	is( scalar @warnings, 1, 'no argument warns once' );
	};

=item * new_from_name

C<new_from_name> makes a color from a color name, in lowercase or
uppercase, with its hex code. It refuses a hex code or anything else,
with a warning.

=cut

subtest 'new_from_name' => sub {
	foreach my $string ( qw(green GREEN) ) {
		my $green = $class->new_from_name( $string );
		isa_ok( $green, $class, $string );
		is( $green->name, 'green',  "$string name" );
		is( $green->hex,  '1a7f37', "$string hex" );
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	foreach my $string ( '1a7f37', 'Green', 'black', '' ) {
		@warnings = ();
		my @got = $class->new_from_name( $string );
		is( scalar @got, 0, "<$string> returns nothing" );
		is( scalar @warnings, 1, "<$string> warns once" );
		like( $warnings[0], qr/Could not parse <\Q$string\E> as a color name/, "<$string> warning names the string" );
		}

	@warnings = ();
	my @got = $class->new_from_name;
	is( scalar @got, 0, 'no argument returns nothing' );
	is( scalar @warnings, 1, 'no argument warns once' );
	};

done_testing();

=back

=head1 SEE ALSO

L<Ghojo::Type::Value::Color>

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
