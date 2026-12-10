package Ghojo::Error::MissingScope;
use v5.40;
use parent qw(Ghojo::Error::Base);

=encoding utf8

=head1 NAME

Ghojo::Error::MissingScope - the token lacks a scope the request needs

=head1 SYNOPSIS

	use Ghojo::Error::MissingScope;

	my $error = Ghojo::Error::MissingScope->new(
		message => 'Needs the user:email scope',
		needed  => [ 'user:email' ],
		has     => [ 'repo', 'gist' ],
		);

	say join ' ', $error->needed->@*;  # user:email
	say join ' ', $error->has->@*;     # repo gist

=head1 DESCRIPTION

This error means the token doesn't have a scope that the request needs.
Ghojo returns it without sending the request when it already knows the
token's scopes, or after GitHub refuses the request. It says which
scopes the request needs and which ones the token has.

It has everything L<Ghojo::Error::Base> has, and C<new> also takes
C<needed> and C<has>, each an array reference of scope names.

=head2 Class methods

=over 4

=item * new( ARGS )

Create a new error, as L<Ghojo::Error::Base> does. If the message
doesn't already name each scope in C<needed>, the scopes it doesn't
name are added to its end, so the message says what the token is
missing:

	Resource not accessible (needs repo, read:org)

=cut

sub new ( $class, %args ) {
	my $self    = $class->SUPER::new( %args );
	my @missing = grep { $self->{message} !~ m/(?<![\w:])\Q$_\E(?![\w:])/a } $self->needed->@*;
	$self->{message} .= ' (needs ' . join( ', ', @missing ) . ')' if @missing;
	return $self;
	}

=back

=head2 Instance methods

=over 4

=item * needed

Returns an array reference of the scopes the request needs. It is empty
if the error doesn't say.

=cut

sub needed ( $self ) { $self->{needed} // [] }

=item * has

Returns an array reference of the scopes the token has. It is empty if
the error doesn't say.

=cut

sub has    ( $self ) { $self->{has}    // [] }

=back

=head1 SEE ALSO

=over 4

=item * Ghojo::Error::Base

L<Ghojo::Error::Base>

=item * Scopes for OAuth apps

L<https://docs.github.com/en/apps/oauth-apps/building-oauth-apps/scopes-for-oauth-apps>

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

1;
