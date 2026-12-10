package Ghojo::Type::Copilot::SeatsCreated;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		seats_created
		);
	}

sub _required ( $class ) {
	qw(
		seats_created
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

Ghojo::Type::Copilot::SeatsCreated - the Copilot seats that adding teams or users created

=head1 SYNOPSIS

	use Ghojo::Type::Copilot::SeatsCreated;

	my $seats = Ghojo::Type::Copilot::SeatsCreated->new( {
		seats_created => 5,
		} );

	say $seats->seats_created;  # 5

=head1 DESCRIPTION

This represents the answer GitHub gives when an organization adds
teams or users to its Copilot subscription: the number of seats that
were created. Adding teams with
C</orgs/{org}/copilot/billing/selected_teams> or users with
C</orgs/{org}/copilot/billing/selected_users> returns one of these.

It comes from these API schemas:

=over 4

=item * the unnamed C<201> response of C<copilot/add-copilot-seats-for-teams>

=item * the unnamed C<201> response of C<copilot/add-copilot-seats-for-users>

=back

=over 4

=item * new( HASH_REF )

Create a new seats-created answer from HASH_REF, the answer as GitHub
sends it. It warns about each key that is not a seats-created field
and leaves it out. If HASH_REF does not have C<seats_created>, it
warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * seats_created

An integer. The number of seats for the teams' members or for the
users, counting both new seats and existing seats that were refreshed.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for Copilot user management

L<https://docs.github.com/en/rest/copilot/copilot-user-management?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines these responses in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
