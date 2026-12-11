package Ghojo::Type::Copilot::SeatsCancelled;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		seats_cancelled
		);
	}

sub _required ( $class ) {
	qw(
		seats_cancelled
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

Ghojo::Type::Copilot::SeatsCancelled - the Copilot seats that removing teams or users cancelled

=head1 SYNOPSIS

	use Ghojo::Type::Copilot::SeatsCancelled;

	my $seats = Ghojo::Type::Copilot::SeatsCancelled->new( {
		seats_cancelled => 5,
		} );

	say $seats->seats_cancelled;  # 5

=head1 DESCRIPTION

This represents the answer GitHub gives when an organization removes
teams or users from its Copilot subscription: the number of seats set
to pending cancellation. Removing teams with
C</orgs/{org}/copilot/billing/selected_teams> or users with
C</orgs/{org}/copilot/billing/selected_users> returns one of these.

It comes from these API schemas:

=over 4

=item * the unnamed C<200> response of C<copilot/cancel-copilot-seat-assignment-for-teams>

=item * the unnamed C<200> response of C<copilot/cancel-copilot-seat-assignment-for-users>

=back

=over 4

=item * new( HASH_REF )

Create a new seats-cancelled answer from HASH_REF, the answer as
GitHub sends it. It warns about each key that is not a seats-cancelled
field and leaves it out. If HASH_REF does not have C<seats_cancelled>,
it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * seats_cancelled

An integer. The number of seats set to pending cancellation for the
teams' members or for the users. Those people lose Copilot at the end
of the current billing cycle unless they keep it some other way.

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
