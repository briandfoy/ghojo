package Ghojo::Type::Value::Raw;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) { qw(content) }

=encoding utf8

=head1 NAME

Ghojo::Type::Value::Raw - a raw, undecoded body

=head1 SYNOPSIS

	use Ghojo::Type::Value::Raw;

	my $raw = Ghojo::Type::Value::Raw->new_from_string( $body );
	print $raw->content;

	my $same = Ghojo::Type::Value::Raw->new( { content => $body } );

=head1 DESCRIPTION

This represents a body exactly as GitHub sent it, such as the contents
of a file in a repository. GitHub sends one, instead of JSON, when you
ask for the C<application/vnd.github.raw> media type (or
C<application/vnd.github.raw+json>) from an endpoint that offers it,
such as the one for a repository's contents (C<repos/get-content>).
Nothing decodes the body: it may be text in any encoding, or binary
data such as an image.

An empty file is the empty string.

=head2 Class methods

=over 4

=item * new( HASH_REF )

Create a new raw body from HASH_REF, which has the body in its
C<content> key. If C<content> is missing, C<undef>, or a reference,
C<new> warns and returns the empty list.

=cut

sub _validate ( $self ) {
	unless( defined $self->{content} ) {
		carp "Raw body has no content";
		return false;
		}

	if( ref $self->{content} ) {
		carp "Raw body content is a reference, not a string";
		return false;
		}

	true;
	}

=item * new_from_string( STRING )

Create a new raw body from STRING, the body. It's the same as
C<< new( { content => STRING } ) >>.

=cut

sub new_from_string ( $class, $string = undef ) {
	$class->new( { content => $string } );
	}

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * content

A string. The body, as GitHub sent it, which may be bytes rather than
characters.

=back

=head1 SEE ALSO

=over 4

=item * Media types for repository contents

L<https://docs.github.com/en/rest/repos/contents?apiVersion=2026-03-10#get-repository-content>

=item * Media types in the REST API

L<https://docs.github.com/en/rest/using-the-rest-api/getting-started-with-the-rest-api?apiVersion=2026-03-10#media-types>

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
