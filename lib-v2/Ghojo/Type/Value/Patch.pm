package Ghojo::Type::Value::Patch;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) { qw(content) }

=encoding utf8

=head1 NAME

Ghojo::Type::Value::Patch - a patch body

=head1 SYNOPSIS

	use Ghojo::Type::Value::Patch;

	my $patch = Ghojo::Type::Value::Patch->new_from_string( $body );
	print $patch->content;

	my $same = Ghojo::Type::Value::Patch->new( { content => $body } );

=head1 DESCRIPTION

This represents a patch: one or more commits in the email format that
C<git format-patch> prints, each with its author, date, and message
before its diff. C<git am> can apply it. GitHub sends one, instead of
JSON, when you ask for the C<application/vnd.github.patch> media type
from the endpoints for a commit (C<repos/get-commit>), a comparison of
two commits (C<repos/compare-commits>), or a pull request
(C<pulls/get>).

=head2 Class methods

=over 4

=item * new( HASH_REF )

Create a new patch from HASH_REF, which has the patch text in its
C<content> key. If C<content> is missing, C<undef>, or a reference,
C<new> warns and returns the empty list.

=cut

sub _validate ( $self ) {
	unless( defined $self->{content} ) {
		carp "Patch has no content";
		return false;
		}

	if( ref $self->{content} ) {
		carp "Patch content is a reference, not a string";
		return false;
		}

	true;
	}

=item * new_from_string( STRING )

Create a new patch from STRING, the patch text. It's the same as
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

A string. The text of the patch.

=back

=head1 SEE ALSO

=over 4

=item * Media types for commits

L<https://docs.github.com/en/rest/commits/commits?apiVersion=2026-03-10#get-a-commit>

=item * Media types for pull requests

L<https://docs.github.com/en/rest/pulls/pulls?apiVersion=2026-03-10#get-a-pull-request>

=item * Media types in the REST API

L<https://docs.github.com/en/rest/using-the-rest-api/getting-started-with-the-rest-api?apiVersion=2026-03-10#media-types>

=item * The diff form of the same changes

L<Ghojo::Type::Value::Diff>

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
