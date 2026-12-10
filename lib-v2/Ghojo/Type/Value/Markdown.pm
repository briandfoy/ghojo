package Ghojo::Type::Value::Markdown;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) { qw(content) }

=encoding utf8

=head1 NAME

Ghojo::Type::Value::Markdown - a body of Markdown text

=head1 SYNOPSIS

	use Ghojo::Type::Value::Markdown;

	my $markdown = Ghojo::Type::Value::Markdown->new_from_string( 'Hello **world**' );
	print $markdown->content;

	my $same = Ghojo::Type::Value::Markdown->new( { content => 'Hello' } );

=head1 DESCRIPTION

This represents a piece of Markdown text, such as the body of an
issue, or the text you send to C<markdown/render-raw>, which takes it
as C<text/plain> or C<text/x-markdown> and sends back HTML (see
L<Ghojo::Type::Value::HTML>). It may be the empty string.

=head2 Class methods

=over 4

=item * new( HASH_REF )

Create a new Markdown body from HASH_REF, which has the Markdown in
its C<content> key. If C<content> is missing, C<undef>, or a
reference, C<new> warns and returns the empty list. It does not check
the Markdown.

=cut

sub _validate ( $self ) {
	unless( defined $self->{content} ) {
		carp "Markdown has no content";
		return false;
		}

	if( ref $self->{content} ) {
		carp "Markdown content is a reference, not a string";
		return false;
		}

	true;
	}

=item * new_from_string( STRING )

Create a new Markdown body from STRING, the Markdown. It's the same as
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

A string. The Markdown text.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for Markdown

L<https://docs.github.com/en/rest/markdown/markdown?apiVersion=2026-03-10>

=item * GitHub Flavored Markdown

L<https://github.github.com/gfm/>

=item * The HTML that GitHub renders from Markdown

L<Ghojo::Type::Value::HTML>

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
