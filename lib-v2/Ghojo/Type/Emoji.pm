package Ghojo::Type::Emoji;
use v5.40;
use parent qw(Ghojo::Type::Base);

=encoding utf8

=head1 NAME

Ghojo::Type::Emoji - an emoji GitHub knows and its image URL

=head1 SYNOPSIS

	use Ghojo::Type::Emoji;

	my $emoji = Ghojo::Type::Emoji->new( {
		key   => '+1',
		value => 'https://github.githubassets.com/images/icons/emoji/unicode/1f44d.png?v8',
		} );

	say $emoji->name;       # +1
	say $emoji->url;
	say $emoji->character;  # 👍

=head1 DESCRIPTION

This represents one emoji available to use on GitHub, such as in
issues and comments with C<:+1:>.

The C<emojis/get> operation answers with one object that maps each
emoji's name to the URL of its image, and has no named API schema.
Each name and URL in it becomes one of these, with the name as C<key>
and the URL as C<value>.

=over 4

=item * new( HASH_REF )

Create a new emoji from HASH_REF, which has the emoji's name as
C<key> and the URL of its image as C<value>.

=cut

sub _accepts ( $class ) { qw(key value) }

=item * name

Returns the emoji's name without the colons, such as C<+1>.

=cut

sub name ( $self ) {
	$self->{key};
	}

=item * url

Returns the URL of the emoji's image.

=cut

sub url ( $self ) {
	$self->{value};
	}

=item * character

Returns the Unicode character the emoji represents, such as 👍 for
C<+1>. An emoji made of several code points, such as a flag, returns
all of them together as one string.

Returns C<undef> for an emoji that is one of GitHub's own images, such
as C<octocat>, which has no Unicode character.

=cut

sub character ( $self ) {
	my( $code ) = ( $self->url // '' ) =~ m{/unicode/([0-9a-f-]+)\.png};
	return undef unless defined $code;
	join '', map { CORE::chr hex } split /-/, $code;
	}

=item * chr

The same as C<character>.

=cut

sub chr ( $self ) {
	$self->character;
	}

=item * ord

In list context, returns the code points of the emoji's character as
numbers, such as C<0x1f44d> for C<+1>, or C<0x1f1fa> and C<0x1f1f8>
for the C<us> flag. In scalar context, returns the first code point,
as Perl's C<ord> does.

Returns the empty list, or C<undef> in scalar context, for an emoji
that is one of GitHub's own images, such as C<octocat>.

=cut

sub ord ( $self ) {
	my $character = $self->character // return;
	my @code_points = map { CORE::ord } split //, $character;
	wantarray ? @code_points : $code_points[0];
	}

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoint for emojis

L<https://docs.github.com/en/rest/emojis/emojis?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<emojis/get> response in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

L<https://github.com/github/rest-api-description>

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

__END__
{
  "+1": "https://github.githubassets.com/images/icons/emoji/unicode/1f44d.png?v8",
  "-1": "https://github.githubassets.com/images/icons/emoji/unicode/1f44e.png?v8",
  "100": "https://github.githubassets.com/images/icons/emoji/unicode/1f4af.png?v8",
  "1234": "https://github.githubassets.com/images/icons/emoji/unicode/1f522.png?v8",
  "1st_place_medal": "https://github.githubassets.com/images/icons/emoji/unicode/1f947.png?v8",
  "8ball": "https://github.githubassets.com/images/icons/emoji/unicode/1f3b1.png?v8",
  "a": "https://github.githubassets.com/images/icons/emoji/unicode/1f170.png?v8",
  "abacus": "https://github.githubassets.com/images/icons/emoji/unicode/1f9ee.png?v8"
}
