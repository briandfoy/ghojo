package Ghojo::Type::Value::Diff;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) { qw(content) }

=encoding utf8

=head1 NAME

Ghojo::Type::Value::Diff - a diff body

=head1 SYNOPSIS

	use Ghojo::Type::Value::Diff;

	my $diff = Ghojo::Type::Value::Diff->new_from_string( $body );
	print $diff->content;

	my $same = Ghojo::Type::Value::Diff->new( { content => $body } );

=head1 DESCRIPTION

This represents a diff, the changes between two versions of some files
in the unified format that C<git diff> prints. GitHub sends one,
instead of JSON, when you ask for the C<application/vnd.github.diff>
media type from the endpoints for a commit (C<repos/get-commit>), a
comparison of two commits (C<repos/compare-commits>), or a pull
request (C<pulls/get>).

A diff of two versions that are the same is the empty string.

=head2 Class methods

=over 4

=item * new( HASH_REF )

Create a new diff from HASH_REF, which has the diff text in its
C<content> key. If C<content> is missing, C<undef>, or a reference,
C<new> warns and returns the empty list.

=cut

sub _validate ( $self ) {
	unless( defined $self->{content} ) {
		carp "Diff has no content";
		return false;
		}

	if( ref $self->{content} ) {
		carp "Diff content is a reference, not a string";
		return false;
		}

	true;
	}

=item * new_from_string( STRING )

Create a new diff from STRING, the diff text. It's the same as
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

A string. The text of the diff.

=back

=head1 SEE ALSO

=over 4

=item * Media types for commits

L<https://docs.github.com/en/rest/commits/commits?apiVersion=2026-03-10#get-a-commit>

=item * Media types for pull requests

L<https://docs.github.com/en/rest/pulls/pulls?apiVersion=2026-03-10#get-a-pull-request>

=item * Media types in the REST API

L<https://docs.github.com/en/rest/using-the-rest-api/getting-started-with-the-rest-api?apiVersion=2026-03-10#media-types>

=item * The patch form of the same changes

L<Ghojo::Type::Value::Patch>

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
