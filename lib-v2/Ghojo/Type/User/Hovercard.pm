package Ghojo::Type::User::Hovercard;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		contexts
		);
	}

sub _required ( $class ) {
	qw(
		contexts
		);
	}

sub _validate ( $self ) {
	foreach my $field ( $self->_required ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required key <$field>";
		return false;
		}
	return true;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::User::Hovercard - what GitHub shows about a user when you hover over them

=head1 SYNOPSIS

	use Ghojo::Type::User::Hovercard;

	my $hovercard = Ghojo::Type::User::Hovercard->new( {
		contexts => [
			{
			message => 'Owns this repository',
			octicon => 'repo',
			},
			],
		} );

	say $_->{message} foreach $hovercard->contexts->@*;

=head1 DESCRIPTION

This represents a user's hovercard: the short notes GitHub shows about
a user when you hover over their name, such as the organizations they
belong to or how they relate to a repository, issue, or pull request.
Getting it with C</users/{username}/hovercard> returns one of these.

It comes from these API schemas:

=over 4

=item * C<hovercard>

=back

=over 4

=item * new( HASH_REF )

Create a new hovercard from HASH_REF, a hovercard as GitHub sends it.
It warns about each key that is not a hovercard field and leaves it
out. If HASH_REF does not have C<contexts>, it warns and returns
nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * contexts

An array reference of hash references, one for each note on the
hovercard. Each one has the keys C<message>, the text of the note, such
as C<Owns this repository>, and C<octicon>, the name of the icon
GitHub shows with it, such as C<repo>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for users

L<https://docs.github.com/en/rest/users/users?apiVersion=2026-03-10>

=item * Octicons, the icons GitHub uses

L<https://primer.style/foundations/icons>

=item * GitHub's OpenAPI description of the REST API, which defines the C<hovercard> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
