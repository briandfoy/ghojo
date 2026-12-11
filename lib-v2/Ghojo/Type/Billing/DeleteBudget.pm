package Ghojo::Type::Billing::DeleteBudget;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		id
		message
		);
	}

sub _required ( $class ) {
	qw(
		id
		message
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

Ghojo::Type::Billing::DeleteBudget - the response to deleting a budget

=head1 SYNOPSIS

	use Ghojo::Type::Billing::DeleteBudget;

	my $deleted = Ghojo::Type::Billing::DeleteBudget->new( {
		message => 'Budget successfully deleted.',
		id      => '2c1feb79-3947-4dc8-a16e-80cbd732cc0b',
		} );

	say $deleted->message;  # Budget successfully deleted.
	say $deleted->id;       # 2c1feb79-3947-4dc8-a16e-80cbd732cc0b

=head1 DESCRIPTION

This represents what GitHub sends back when you delete a budget for an
organization with
C</organizations/{org}/settings/billing/budgets/{budget_id}>: a message
about the result, and the ID of the budget it deleted.

It comes from these API schemas:

=over 4

=item * C<delete-budget>

=back

=over 4

=item * new( HASH_REF )

Create a new budget deletion response from HASH_REF, the response as
GitHub sends it. It warns about each key that is not a field of the
response and leaves it out. If HASH_REF does not have one of C<id> or
C<message>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * id

A string. The ID of the budget GitHub deleted, such as
C<2c1feb79-3947-4dc8-a16e-80cbd732cc0b>.

=item * message

A string. What GitHub says about the result, such as
C<Budget successfully deleted.>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for budgets

L<https://docs.github.com/en/rest/billing/budgets?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<delete-budget> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
