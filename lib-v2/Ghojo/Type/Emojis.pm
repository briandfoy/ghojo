package Ghojo::Type::Emojis;
use v5.40;
use parent qw(Ghojo::Type::Base);

=encoding utf8

=head1 NAME

Ghojo::Type::Emojis - the emojis GitHub knows and their image URLs

=head1 SYNOPSIS

	use Ghojo::Type::Emojis;

	my $emojis = Ghojo::Type::Emojis->new( {
		'+1'  => 'https://github.githubassets.com/images/icons/emoji/unicode/1f44d.png?v8',
		smile => 'https://github.githubassets.com/images/icons/emoji/unicode/1f604.png?v8',
		} );

	foreach my $name ( $emojis->names ) {
		say "$name: ", $emojis->url_for( $name );
		}

=head1 DESCRIPTION

This represents every emoji available to use on GitHub, such as in
issues and comments with C<:+1:>. It comes from the C</emojis>
endpoint, which maps each emoji's name to the URL of its image.

The emoji names are the keys, so there is no fixed list of fields.
Many names, such as C<+1> and C<100>, can't be method names, so use
C<url_for> to get an emoji's URL.

It comes from the response of the C<emojis/get> operation, which has
no named API schema.

=over 4

=item * new( HASH_REF )

Create a new set of emojis from HASH_REF, which maps each emoji's name
to the URL of its image. HASH_REF itself is not changed.

=cut

sub _accepts ( $class ) { () }

sub new ( $class, $hash = {} ) {
	bless { $hash->%* }, $class;
	}

=item * names

Returns the sorted list of emoji names.

=cut

sub names ( $self ) {
	sort keys $self->%*;
	}

=item * url_for( NAME )

Returns the URL of the image for the emoji NAME, such as C<+1>, or
C<undef> if GitHub has no emoji with that name. NAME is the name
without the colons.

=cut

sub url_for ( $self, $name ) {
	$self->{$name};
	}

=item * code_for( NAME )

Returns the Unicode code points of the emoji NAME as hex, such as
C<1f44d> for C<+1>. An emoji made of several code points, such as a
flag, has them joined with hyphens, such as C<1f1fa-1f1f8> for C<us>.

Returns C<undef> if GitHub has no emoji with that name, or if the
emoji is one of GitHub's own images, such as C<octocat>, which has no
Unicode character.

=cut

sub code_for ( $self, $name ) {
	my $url = $self->url_for( $name ) // return undef;
	$url =~ m{/unicode/([0-9a-f-]+)\.png} ? $1 : undef;
	}

=item * character_for( NAME )

Returns the Unicode character for the emoji NAME, such as 👍 for
C<+1>. An emoji made of several code points returns all of them
together as one string.

Returns C<undef> if C<code_for> does.

=cut

sub character_for ( $self, $name ) {
	my $code = $self->code_for( $name ) // return undef;
	join '', map { chr hex } split /-/, $code;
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
