package Ghojo::Type::MarketplacePurchase;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		account
		billing_cycle
		email
		free_trial_ends_on
		id
		login
		marketplace_pending_change
		marketplace_purchase
		next_billing_date
		on_free_trial
		organization_billing_email
		plan
		type
		unit_count
		updated_at
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::MarketplacePurchase - a GitHub Marketplace purchase

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<marketplace-purchase>

=item * C<user-marketplace-purchase>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * account

An object. Only in C<user-marketplace-purchase>.

=item * billing_cycle

A string. Only in C<user-marketplace-purchase>.

=item * email

A string. Only in C<marketplace-purchase>.

=item * free_trial_ends_on

A timestamp. Only in C<user-marketplace-purchase>.

=item * id

An integer. Only in C<marketplace-purchase>.

=item * login

A string. Only in C<marketplace-purchase>.

=item * marketplace_pending_change

An object. Only in C<marketplace-purchase>.

=item * marketplace_purchase

An object. Only in C<marketplace-purchase>.

=item * next_billing_date

A timestamp. Only in C<user-marketplace-purchase>.

=item * on_free_trial

A boolean. Only in C<user-marketplace-purchase>.

=item * organization_billing_email

A string. Only in C<marketplace-purchase>.

=item * plan

An object. Marketplace Listing Plan. Only in C<user-marketplace-purchase>.

=item * type

A string. Only in C<marketplace-purchase>.

=item * unit_count

An integer. Only in C<user-marketplace-purchase>.

=item * updated_at

A timestamp. Only in C<user-marketplace-purchase>.

=item * url

A string. Only in C<marketplace-purchase>.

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
