package Ghojo::Type::Value::HTML;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) { qw(content) }

=encoding utf8

=head1 NAME

Ghojo::Type::Value::HTML - a body of HTML

=head1 SYNOPSIS

	use Ghojo::Type::Value::HTML;

	my $html = Ghojo::Type::Value::HTML->new_from_string( '<p>Hello <strong>world</strong></p>' );
	print $html->content;

	my $same = Ghojo::Type::Value::HTML->new( { content => '<p>Hello</p>' } );

=head1 DESCRIPTION

This represents a piece of HTML that GitHub made, usually by rendering
Markdown. The Markdown endpoints (C<markdown/render> and
C<markdown/render-raw>) send it as C<text/html>, and the endpoints for
a repository's contents and README send it when you ask for the
C<application/vnd.github.html> media type. It's a fragment, not a whole
page, and it may be the empty string.

=head2 Class methods

=over 4

=item * new( HASH_REF )

Create a new HTML body from HASH_REF, which has the HTML in its
C<content> key. If C<content> is missing, C<undef>, or a reference,
C<new> warns and returns the empty list. It does not check that the
HTML is well formed.

=cut

sub _validate ( $self ) {
	unless( defined $self->{content} ) {
		carp "HTML has no content";
		return false;
		}

	if( ref $self->{content} ) {
		carp "HTML content is a reference, not a string";
		return false;
		}

	true;
	}

=item * new_from_string( STRING )

Create a new HTML body from STRING, the HTML. It's the same as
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

A string. The HTML.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for Markdown

L<https://docs.github.com/en/rest/markdown/markdown?apiVersion=2026-03-10>

=item * Media types for repository contents

L<https://docs.github.com/en/rest/repos/contents?apiVersion=2026-03-10#get-repository-content>

=item * The Markdown that GitHub renders

L<Ghojo::Type::Value::Markdown>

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
