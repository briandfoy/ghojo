package Ghojo::Type::Billing::CreateBudget;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		budget
		message
		);
	}

sub _required ( $class ) {
	qw(
		budget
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

Ghojo::Type::Billing::CreateBudget - the response to creating a budget

=head1 SYNOPSIS

	use Ghojo::Type::Billing::CreateBudget;

	my $created = Ghojo::Type::Billing::CreateBudget->new( {
		message => 'Budget successfully created.',
		budget  => {
			id                 => 'f5236c62-157f-4d8f-a79e-ffb91058ee97',
			budget_scope       => 'organization',
			budget_amount      => 100,
			budget_product_sku => 'actions',
			},
		} );

	say $created->message;       # Budget successfully created.
	say $created->budget->{id};  # f5236c62-157f-4d8f-a79e-ffb91058ee97

=head1 DESCRIPTION

This represents what GitHub sends back when you create a budget for an
organization with C</organizations/{org}/settings/billing/budgets>: a
message about the result, and the budget it made.

It comes from these API schemas:

=over 4

=item * C<create-budget>

=back

=over 4

=item * new( HASH_REF )

Create a new budget response from HASH_REF, the response as GitHub
sends it. It warns about each key that is not a field of the response
and leaves it out. If HASH_REF does not have one of C<budget> or
C<message>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * budget

A hash reference. The budget GitHub created, with the keys C<id> (a
string, such as C<f5236c62-157f-4d8f-a79e-ffb91058ee97>),
C<budget_scope> (one of C<enterprise>, C<organization>,
C<repository>, C<cost_center>, C<multi_user_customer>,
C<multi_user_cost_center>, or C<user>), C<budget_entity_name>,
C<user> (the login for a C<user> budget), C<consumed_amount> (only for
a C<user> budget), C<budget_amount> (whole dollars, or licenses for a
license-based product), C<prevent_further_usage>,
C<budget_product_sku> (such as C<actions>), C<budget_type> (one of
C<ProductPricing> or C<SkuPricing>), C<budget_alerting> (a hash
reference with C<will_alert> and C<alert_recipients>, an array
reference of logins), and C<expires_at> (a C<YYYY-MM-DD> date, only
for a C<user> budget).

=item * message

A string. What GitHub says about the result, such as
C<Budget successfully created.>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for budgets

L<https://docs.github.com/en/rest/billing/budgets?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<create-budget> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
