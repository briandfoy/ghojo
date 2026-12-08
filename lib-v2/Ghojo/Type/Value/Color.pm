package Ghojo::Type::Value::Color;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) { qw(hex name) }

=encoding utf8

=head1 NAME

Ghojo::Type::Value::Color - a color, as a hex code or a color name

=head1 SYNOPSIS

	use Ghojo::Type::Value::Color;

	my $red = Ghojo::Type::Value::Color->new_from_name( 'RED' );
	say $red->as_name;  # red
	say $red->as_hex;   # cf222e

	my $blue = Ghojo::Type::Value::Color->new_from_hex( '#0969DA' );
	say $blue->as_hex;   # 0969da
	say $blue->as_name;  # blue

	my $label = Ghojo::Type::Value::Color->new_from_hex( 'f29513' );
	say $label->as_hex;  # f29513
	$label->as_name;     # warns: no name

	my $green = Ghojo::Type::Value::Color->new( { hex => '1a7f37', name => 'green' } );

=head1 DESCRIPTION

This represents a color as GitHub sends it, in one of two forms:

=over 4

=item * a hex code

Six hex digits without the leading C<#>, such as C<f29513> or
C<FFFFFF>. Labels use these.

=item * a color name

One of C<blue>, C<gray>, C<green>, C<orange>, C<pink>, C<purple>,
C<red>, or C<yellow>, in lowercase or uppercase. Issue types and the
options of project fields use these.

=back

The color keeps its hex code and its name, each only when it has a
valid one: a color name always has a hex code from C<color_map>, but a
hex code has a name only if C<color_map> has one for it.

=head2 Class methods

=over 4

=item * new( HASH_REF )

Create a new color from HASH_REF, which has a C<hex> key, a C<name>
key, or both. The hex code must be six lowercase hex digits, with or
without a leading C<#>, which the color drops. The name must be one of
C<color_names>. When the color
has both, the name must be the one C<color_map> gives for the hex code.
If any of that is not true, C<new> warns and returns the empty list.

=cut

sub _validate ( $self ) {
	my %hex_for = $self->color_map;

	$self->{hex} =~ s/\A#// if defined $self->{hex};

	unless( exists $self->{hex} or exists $self->{name} ) {
		carp "Color has neither a hex code nor a name";
		return false;
		}

	if( exists $self->{hex} and $self->{hex} !~ m/\A[0-9a-f]{6}\z/ ) {
		carp "Color hex code <$self->{hex}> is not six lowercase hex digits";
		return false;
		}

	if( exists $self->{name} and ! exists $hex_for{ $self->{name} } ) {
		carp "Color name <$self->{name}> does not have a hex value";
		return false;
		}

	if( exists $self->{hex} and exists $self->{name} and $hex_for{ $self->{name} } ne $self->{hex} ) {
		carp "Color name <$self->{name}> does not go with hex code <$self->{hex}>";
		return false;
		}

	true;
	}

=item * new_from_hex( HEX )

Create a new color from HEX, six hex digits in either case, with or
without a leading C<#>. The color has the hex code, in lowercase and
without the C<#>, and also a name if C<color_map> has one for it. If
HEX is not a hex code, C<new_from_hex> warns and returns the empty
list.

=cut

sub new_from_hex ( $class, $hex = '' ) {
	unless( $hex =~ m/\A#?([0-9a-f]{6})\z/i ) {
		carp "Could not parse <$hex> as a hex color";
		return;
		}

	my %name_for = reverse $class->color_map;
	my %data = ( hex => lc $1 );
	$data{name} = $name_for{ $data{hex} } if exists $name_for{ $data{hex} };

	$class->SUPER::new( \%data );
	}

=item * new_from_name( NAME )

Create a new color from NAME, one of the names from C<color_names> in
lowercase or uppercase. The color has the name and its hex code from
C<color_map>. If NAME is not a color name, C<new_from_name> warns and
returns the empty list.

=cut

sub new_from_name ( $class, $name = '' ) {
	my %hex_for = $class->color_map;
	my %names   = map { $_ => $_, uc $_ => $_ } keys %hex_for;

	unless( exists $names{$name} ) {
		carp "Could not parse <$name> as a color name";
		return;
		}

	$class->SUPER::new( { name => $names{$name}, hex => $hex_for{ $names{$name} } } );
	}

=item * color_names()

Return the list of color names, in lowercase:

	blue gray green orange pink purple red yellow

=cut

sub color_names ($class) {
	my %map = $class->color_map;
	sort keys %map;
	}

=item * color_map()

Return a list of pairs of each color name, in lowercase, and the hex
code it stands for, in lowercase. GitHub doesn't give hex codes for its
color names, so these are the base colors of the light theme of
GitHub's Primer design system:

	blue   0969da
	gray   6e7781
	green  1a7f37
	orange bc4c00
	pink   bf3989
	purple 8250df
	red    cf222e
	yellow 9a6700

=cut

sub color_map ($class) {
	(
	blue   => '0969da',
	gray   => '6e7781',
	green  => '1a7f37',
	orange => 'bc4c00',
	pink   => 'bf3989',
	purple => '8250df',
	red    => 'cf222e',
	yellow => '9a6700',
	)
	}

=back

=head2 Instance methods

=over 4

=item * as_hex()

Return the color's hex code, in lowercase. If the color has no hex
code, C<as_hex> warns and returns the empty list.

=cut

sub as_hex ($self) {
	unless( exists $self->{hex} ) {
		carp "Color has no hex code";
		return;
		}
	$self->{hex};
	}

=item * as_name()

Return the color's name, in lowercase. If the color has no name, such
as a hex code that is not in C<color_map>, C<as_name> warns and returns
the empty list.

=cut

sub as_name ($self) {
	unless( exists $self->{name} ) {
		carp "Color <$self->{hex}> has no name";
		return;
		}
	$self->{name};
	}

=back

=head2 Fields

Each field is a method that returns its value. A field the color does
not have returns C<undef>.

=over 4

=item * hex

A string. The color's hex code, in lowercase.

=item * name

A string. The color's name, in lowercase.

=back

=head1 SEE ALSO

=over 4

=item * Managing labels

L<https://docs.github.com/en/issues/using-labels-and-milestones-to-track-work/managing-labels>

=item * Managing issue types

L<https://docs.github.com/en/issues/tracking-your-work-with-issues/configuring-issues/managing-issue-types-in-an-organization>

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
