package Ghojo::Porcelain::Billing;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Billing' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Billing - the friendly layer for billing usage and budgets

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for billing usage reports and
budgets: the work that takes several of the operations in
L<Ghojo::Plumbing::Billing>. L<Ghojo> loads it. It gives Ghojo a
method for each operation in L<Ghojo::Plumbing::Billing>, and has no
other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<billing_get_all_budgets_org_p>. The twin takes the same arguments
and returns a L<Mojo::Promise> that resolves to the same result. Every
method returns a result; see L<Ghojo::Engine> for the errors a result
can have.

=head2 Methods

=over 4

=item * billing_create_organization_budget( org => ORG [, budget_amount => AMOUNT, prevent_further_usage => BOOLEAN, budget_alerting => HASH_REF, budget_scope => SCOPE, budget_entity_name => NAME, budget_type => TYPE, budget_product_sku => SKU, user => USERNAME, expires_at => DATE ] )

Create a budget for an organization, and get a
L<Ghojo::Type::Billing::CreateBudget> with a message and the new
budget.

=item * billing_delete_budget_org( org => ORG, budget_id => ID )

Delete one of an organization's budgets.

=item * billing_update_budget_org( org => ORG, budget_id => ID [, budget_amount => AMOUNT, prevent_further_usage => BOOLEAN, budget_alerting => HASH_REF, expires_at => DATE ] )

Change one of an organization's budgets, and get a
L<Ghojo::Type::Billing::UpdateBudget> with a message and the updated
budget.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * billing_get_all_budgets_org( org => ORG [, scope => SCOPE, user => USERNAME, per_page => N, page => N ] )

List an organization's budgets.

=item * billing_get_budget_org( org => ORG, budget_id => ID )

Get one of an organization's budgets.

=item * billing_get_github_billing_ai_credit_usage_report_org( org => ORG [, year => YEAR, month => MONTH, day => DAY, user => USERNAME, model => MODEL, product => PRODUCT ] )

Get an organization's AI credit usage report.

=item * billing_get_github_billing_ai_credit_usage_report_user( username => USERNAME [, year => YEAR, month => MONTH, day => DAY, model => MODEL, product => PRODUCT ] )

Get a user's AI credit usage report.

=item * billing_get_github_billing_premium_request_usage_report_org( org => ORG [, year => YEAR, month => MONTH, day => DAY, user => USERNAME, model => MODEL, product => PRODUCT ] )

Get an organization's premium request usage report.

=item * billing_get_github_billing_premium_request_usage_report_user( username => USERNAME [, year => YEAR, month => MONTH, day => DAY, model => MODEL, product => PRODUCT ] )

Get a user's premium request usage report.

=item * billing_get_github_billing_usage_report_org( org => ORG [, year => YEAR, month => MONTH, day => DAY ] )

Get an organization's usage report.

=item * billing_get_github_billing_usage_report_user( username => USERNAME [, year => YEAR, month => MONTH, day => DAY ] )

Get a user's usage report.

=item * billing_get_github_billing_usage_summary_report_org( org => ORG [, year => YEAR, month => MONTH, day => DAY, repository => REPOSITORY, product => PRODUCT, sku => SKU ] )

Get a summary of an organization's usage.

=item * billing_get_github_billing_usage_summary_report_user( username => USERNAME [, year => YEAR, month => MONTH, day => DAY, repository => REPOSITORY, product => PRODUCT, sku => SKU ] )

Get a summary of a user's usage.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Billing>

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
