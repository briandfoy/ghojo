package Ghojo::Plumbing::Billing;
use v5.40;

my %Endpoints = (
	'billing/create-organization-budget' => {
		method      => 'POST',
		path        => '/organizations/{org}/settings/billing/budgets',
		parameters  => [
			{ name => 'org',                   in => 'path', type => 'string',  required => true  },
			{ name => 'budget_amount',         in => 'body', type => 'integer', required => false },
			{ name => 'prevent_further_usage', in => 'body', type => 'boolean', required => false },
			{ name => 'budget_alerting',       in => 'body', type => 'object',  required => false },
			{ name => 'budget_scope',          in => 'body', type => 'string',  required => false },
			{ name => 'budget_entity_name',    in => 'body', type => 'string',  required => false },
			{ name => 'budget_type',           in => 'body', type => 'string',  required => false },
			{ name => 'budget_product_sku',    in => 'body', type => 'string',  required => false },
			{ name => 'user',                  in => 'body', type => 'string',  required => false },
			{ name => 'expires_at',            in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Billing::CreateBudget',
		scopes      => [],
		summary     => 'Create a budget for an organization',
		docs        => 'https://docs.github.com/rest/billing/budgets?apiVersion=2026-03-10#create-a-budget-for-an-organization',
		},
	'billing/delete-budget-org' => {
		method      => 'DELETE',
		path        => '/organizations/{org}/settings/billing/budgets/{budget_id}',
		parameters  => [
			{ name => 'org',       in => 'path', type => 'string', required => true },
			{ name => 'budget_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Billing::DeleteBudget',
		scopes      => [],
		summary     => 'Delete a budget for an organization',
		docs        => 'https://docs.github.com/rest/billing/budgets?apiVersion=2026-03-10#delete-a-budget-for-an-organization',
		},
	'billing/get-all-budgets-org' => {
		method      => 'GET',
		path        => '/organizations/{org}/settings/billing/budgets',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'scope',    in => 'query', type => 'string',  required => false },
			{ name => 'user',     in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'budgets',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Budget',
		scopes      => [],
		summary     => 'Get all budgets for an organization',
		docs        => 'https://docs.github.com/rest/billing/budgets?apiVersion=2026-03-10#get-all-budgets-for-an-organization',
		},
	'billing/get-budget-org' => {
		method      => 'GET',
		path        => '/organizations/{org}/settings/billing/budgets/{budget_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',       in => 'path', type => 'string', required => true },
			{ name => 'budget_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Budget',
		scopes      => [],
		summary     => 'Get a budget by ID for an organization',
		docs        => 'https://docs.github.com/rest/billing/budgets?apiVersion=2026-03-10#get-a-budget-by-id-for-an-organization',
		},
	'billing/get-github-billing-ai-credit-usage-report-org' => {
		method      => 'GET',
		path        => '/organizations/{org}/settings/billing/ai_credit/usage',
		stub        => true,
		parameters  => [
			{ name => 'org',     in => 'path',  type => 'string',  required => true  },
			{ name => 'year',    in => 'query', type => 'integer', required => false },
			{ name => 'month',   in => 'query', type => 'integer', required => false },
			{ name => 'day',     in => 'query', type => 'integer', required => false },
			{ name => 'user',    in => 'query', type => 'string',  required => false },
			{ name => 'model',   in => 'query', type => 'string',  required => false },
			{ name => 'product', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::AiCreditUsageReport',
		scopes      => [],
		summary     => 'Get billing AI credit usage report for an organization',
		docs        => 'https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-ai-credit-usage-report-for-an-organization',
		},
	'billing/get-github-billing-ai-credit-usage-report-user' => {
		method      => 'GET',
		path        => '/users/{username}/settings/billing/ai_credit/usage',
		stub        => true,
		parameters  => [
			{ name => 'username', in => 'path',  type => 'string',  required => true  },
			{ name => 'year',     in => 'query', type => 'integer', required => false },
			{ name => 'month',    in => 'query', type => 'integer', required => false },
			{ name => 'day',      in => 'query', type => 'integer', required => false },
			{ name => 'model',    in => 'query', type => 'string',  required => false },
			{ name => 'product',  in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User::AiCreditUsageReport',
		scopes      => [],
		summary     => 'Get billing AI credit usage report for a user',
		docs        => 'https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-ai-credit-usage-report-for-a-user',
		},
	'billing/get-github-billing-premium-request-usage-report-org' => {
		method      => 'GET',
		path        => '/organizations/{org}/settings/billing/premium_request/usage',
		stub        => true,
		parameters  => [
			{ name => 'org',     in => 'path',  type => 'string',  required => true  },
			{ name => 'year',    in => 'query', type => 'integer', required => false },
			{ name => 'month',   in => 'query', type => 'integer', required => false },
			{ name => 'day',     in => 'query', type => 'integer', required => false },
			{ name => 'user',    in => 'query', type => 'string',  required => false },
			{ name => 'model',   in => 'query', type => 'string',  required => false },
			{ name => 'product', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::PremiumRequestUsageReport',
		scopes      => [],
		summary     => 'Get billing premium request usage report for an organization',
		docs        => 'https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-premium-request-usage-report-for-an-organization',
		},
	'billing/get-github-billing-premium-request-usage-report-user' => {
		method      => 'GET',
		path        => '/users/{username}/settings/billing/premium_request/usage',
		stub        => true,
		parameters  => [
			{ name => 'username', in => 'path',  type => 'string',  required => true  },
			{ name => 'year',     in => 'query', type => 'integer', required => false },
			{ name => 'month',    in => 'query', type => 'integer', required => false },
			{ name => 'day',      in => 'query', type => 'integer', required => false },
			{ name => 'model',    in => 'query', type => 'string',  required => false },
			{ name => 'product',  in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User::PremiumRequestUsageReport',
		scopes      => [],
		summary     => 'Get billing premium request usage report for a user',
		docs        => 'https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-premium-request-usage-report-for-a-user',
		},
	'billing/get-github-billing-usage-report-org' => {
		method      => 'GET',
		path        => '/organizations/{org}/settings/billing/usage',
		stub        => true,
		parameters  => [
			{ name => 'org',   in => 'path',  type => 'string',  required => true  },
			{ name => 'year',  in => 'query', type => 'integer', required => false },
			{ name => 'month', in => 'query', type => 'integer', required => false },
			{ name => 'day',   in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::UsageReport',
		scopes      => [],
		summary     => 'Get billing usage report for an organization',
		docs        => 'https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-usage-report-for-an-organization',
		},
	'billing/get-github-billing-usage-report-user' => {
		method      => 'GET',
		path        => '/users/{username}/settings/billing/usage',
		stub        => true,
		parameters  => [
			{ name => 'username', in => 'path',  type => 'string',  required => true  },
			{ name => 'year',     in => 'query', type => 'integer', required => false },
			{ name => 'month',    in => 'query', type => 'integer', required => false },
			{ name => 'day',      in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User::UsageReport',
		scopes      => [],
		summary     => 'Get billing usage report for a user',
		docs        => 'https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-usage-report-for-a-user',
		},
	'billing/get-github-billing-usage-summary-report-org' => {
		method      => 'GET',
		path        => '/organizations/{org}/settings/billing/usage/summary',
		stub        => true,
		parameters  => [
			{ name => 'org',        in => 'path',  type => 'string',  required => true  },
			{ name => 'year',       in => 'query', type => 'integer', required => false },
			{ name => 'month',      in => 'query', type => 'integer', required => false },
			{ name => 'day',        in => 'query', type => 'integer', required => false },
			{ name => 'repository', in => 'query', type => 'string',  required => false },
			{ name => 'product',    in => 'query', type => 'string',  required => false },
			{ name => 'sku',        in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::UsageSummaryReport',
		scopes      => [],
		summary     => 'Get billing usage summary for an organization',
		docs        => 'https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-usage-summary-for-an-organization',
		},
	'billing/get-github-billing-usage-summary-report-user' => {
		method      => 'GET',
		path        => '/users/{username}/settings/billing/usage/summary',
		stub        => true,
		parameters  => [
			{ name => 'username',   in => 'path',  type => 'string',  required => true  },
			{ name => 'year',       in => 'query', type => 'integer', required => false },
			{ name => 'month',      in => 'query', type => 'integer', required => false },
			{ name => 'day',        in => 'query', type => 'integer', required => false },
			{ name => 'repository', in => 'query', type => 'string',  required => false },
			{ name => 'product',    in => 'query', type => 'string',  required => false },
			{ name => 'sku',        in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User::UsageSummaryReport',
		scopes      => [],
		summary     => 'Get billing usage summary for a user',
		docs        => 'https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-usage-summary-for-a-user',
		},
	'billing/update-budget-org' => {
		method      => 'PATCH',
		path        => '/organizations/{org}/settings/billing/budgets/{budget_id}',
		parameters  => [
			{ name => 'org',                   in => 'path', type => 'string',  required => true  },
			{ name => 'budget_id',             in => 'path', type => 'string',  required => true  },
			{ name => 'budget_amount',         in => 'body', type => 'integer', required => false },
			{ name => 'prevent_further_usage', in => 'body', type => 'boolean', required => false },
			{ name => 'budget_alerting',       in => 'body', type => 'object',  required => false },
			{ name => 'expires_at',            in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Billing::UpdateBudget',
		scopes      => [],
		summary     => 'Update a budget for an organization',
		docs        => 'https://docs.github.com/rest/billing/budgets?apiVersion=2026-03-10#update-a-budget-for-an-organization',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Billing - the billing operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Billing;

	my $endpoint = Ghojo::Plumbing::Billing->endpoints->{'billing/get-all-budgets-org'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /organizations/{org}/settings/billing/budgets

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<billing/>: the usage reports for an organization or a user (total
usage, a usage summary, premium request usage, and AI credit usage),
and the budgets that cap or alert on an organization's spending.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</organizations/{org}/settings/billing/budgets/{budget_id}>.

=item * parameters

An array reference of the operation's parameters. Each is a hash
reference with the parameter's C<name>, where it goes (C<in>), its
C<type>, and whether it is C<required>.

=item * success

An array reference of the HTTP statuses that mean the operation
worked.

=item * pages

True if the response is a list that comes in pages.

=item * list_key

For a list that GitHub wraps in an object, the key that holds the
list. Otherwise C<undef>.

=item * media_types

A hash reference whose keys are the HTTP statuses of a successful
response and whose values are array references of the media types a
response with that status can have. A status whose response has no
body has an empty array reference.

=item * returns

The L<Ghojo::Type> class of a successful response, C<boolean> for an
operation that answers yes or no with its status, or C<undef> for an
operation that sends no body.

=item * scopes

An array reference of the classic token scopes that every call of the
operation needs. The token needs every listed scope, not just one of
them. It is empty when GitHub names none.

=item * stub

True if Ghojo doesn't implement the operation yet. A stub has every
key a full entry has, and calling it returns a failure without sending
anything.

=item * summary

GitHub's one-line summary of the operation.

=item * docs

The URL of GitHub's documentation for the operation.

=back

=head2 Methods

=over 4

=item * endpoints

Returns the endpoint table, a hash reference of each C<operationId> to
its entry.

=cut

sub endpoints ( $class ) { \%Endpoints }

=back

=head2 Operations

=over 4

=item * billing/create-organization-budget

C<POST /organizations/{org}/settings/billing/budgets>. Create a budget
for an organization. The token user must be an organization owner or
billing manager. It requires the C<org>, and takes these optional
arguments: C<budget_amount>
in whole dollars, or licenses for a license-based product;
C<prevent_further_usage>, to stop spending once the budget is used up;
C<budget_alerting>, a hash reference of C<will_alert> and
C<alert_recipients>; C<budget_scope> (C<organization>,
C<repository>, C<multi_user_customer> or C<user>);
C<budget_entity_name>, the repository for a C<repository> budget;
C<budget_type> (C<BundlePricing>, C<ProductPricing> or
C<SkuPricing>) and C<budget_product_sku>, the product or SKU it
covers; C<user>, the login for a C<user> budget; and C<expires_at>, a
C<YYYY-MM-DD> date for a C<user> budget. A success holds a
L<Ghojo::Type::Billing::CreateBudget> with a message and the new
budget.

L<https://docs.github.com/rest/billing/budgets?apiVersion=2026-03-10#create-a-budget-for-an-organization>

=item * billing/delete-budget-org

C<DELETE /organizations/{org}/settings/billing/budgets/{budget_id}>.
Delete a budget for an organization. The token user must be an
organization owner or billing manager. It requires the C<org> and
the C<budget_id>. A success holds a
L<Ghojo::Type::Billing::DeleteBudget> with a message and the ID of the
deleted budget.

L<https://docs.github.com/rest/billing/budgets?apiVersion=2026-03-10#delete-a-budget-for-an-organization>

=item * billing/get-all-budgets-org

C<GET /organizations/{org}/settings/billing/budgets>. Get all budgets
for an organization. The token user must be an organization owner or
billing manager. It takes an optional C<scope> (C<organization>,
C<repository>, C<multi_user_customer> or C<user>) to choose which
budgets, and an optional C<user> login to show the amount that user
has consumed. It returns a paged list of
L<Ghojo::Type::Organization::Budget>, up to 100 a page. Not implemented yet.

L<https://docs.github.com/rest/billing/budgets?apiVersion=2026-03-10#get-all-budgets-for-an-organization>

=item * billing/get-budget-org

C<GET /organizations/{org}/settings/billing/budgets/{budget_id}>. Get a
budget by its ID for an organization. The token user must be an
organization owner or billing manager. It returns a
L<Ghojo::Type::Organization::Budget>. Not implemented yet.

L<https://docs.github.com/rest/billing/budgets?apiVersion=2026-03-10#get-a-budget-by-id-for-an-organization>

=item * billing/get-github-billing-ai-credit-usage-report-org

C<GET /organizations/{org}/settings/billing/ai_credit/usage>. Get the
AI credit usage report for an organization. It takes the optional
C<year>, C<month> and C<day> of the period, which default to the
current year and month, and the optional C<user>, C<model> and
C<product> to report on. Only the past 24 months are available. It
returns a L<Ghojo::Type::Organization::AiCreditUsageReport>. Not
implemented yet.

L<https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-ai-credit-usage-report-for-an-organization>

=item * billing/get-github-billing-ai-credit-usage-report-user

C<GET /users/{username}/settings/billing/ai_credit/usage>. Get the AI
credit usage report for a user. It takes the optional C<year>,
C<month> and C<day> of the period, which default to the current year
and month, and the optional C<model> and C<product> to report on. Only
the past 24 months are available. It returns a
L<Ghojo::Type::User::AiCreditUsageReport>. Not implemented yet.

L<https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-ai-credit-usage-report-for-a-user>

=item * billing/get-github-billing-premium-request-usage-report-org

C<GET /organizations/{org}/settings/billing/premium_request/usage>. Get
the premium request usage report for an organization. It takes the
optional C<year>, C<month> and C<day> of the period, which default to
the current year and month, and the optional C<user>, C<model> and
C<product> to report on. Only the past 24 months are available. It
returns a L<Ghojo::Type::Organization::PremiumRequestUsageReport>. Not
implemented yet.

L<https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-premium-request-usage-report-for-an-organization>

=item * billing/get-github-billing-premium-request-usage-report-user

C<GET /users/{username}/settings/billing/premium_request/usage>. Get
the premium request usage report for a user. It takes the optional
C<year>, C<month> and C<day> of the period, which default to the
current year and month, and the optional C<model> and C<product> to
report on. Only the past 24 months are available. It returns a
L<Ghojo::Type::User::PremiumRequestUsageReport>. Not implemented yet.

L<https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-premium-request-usage-report-for-a-user>

=item * billing/get-github-billing-usage-report-org

C<GET /organizations/{org}/settings/billing/usage>. Get the usage
report for an organization on the enhanced billing platform. It takes
the optional C<year>, C<month> and C<day> of the period. It returns a
L<Ghojo::Type::Organization::UsageReport> with a line for each item of
usage. Not implemented yet.

L<https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-usage-report-for-an-organization>

=item * billing/get-github-billing-usage-report-user

C<GET /users/{username}/settings/billing/usage>. Get the usage report
for a user on the enhanced billing platform. It takes the optional
C<year>, C<month> and C<day> of the period. It returns a
L<Ghojo::Type::User::UsageReport> with a line for each item of
usage. Not implemented yet.

L<https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-usage-report-for-a-user>

=item * billing/get-github-billing-usage-summary-report-org

C<GET /organizations/{org}/settings/billing/usage/summary>. Get the
usage summary for an organization. It takes the optional C<year>,
C<month> and C<day> of the period, which default to the current year
and month, and the optional C<repository> (as C<owner/repo>),
C<product> and C<sku> to report on. Only the past 24 months are
available. GitHub says this operation is in public preview and may
change. It returns a L<Ghojo::Type::Organization::UsageSummaryReport>.
Not implemented yet.

L<https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-usage-summary-for-an-organization>

=item * billing/get-github-billing-usage-summary-report-user

C<GET /users/{username}/settings/billing/usage/summary>. Get the usage
summary for a user. It takes the optional C<year>, C<month> and C<day>
of the period, which default to the current year and month, and the
optional C<repository> (as C<owner/repo>), C<product> and C<sku> to
report on. Only the past 24 months are available. GitHub says this
operation is in public preview and may change. It returns a
L<Ghojo::Type::User::UsageSummaryReport>. Not implemented yet.

L<https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-usage-summary-for-a-user>

=item * billing/update-budget-org

C<PATCH /organizations/{org}/settings/billing/budgets/{budget_id}>.
Update a budget for an organization. The token user must be an
organization owner or billing manager. It needs C<org> and
C<budget_id>, and takes these optional arguments: C<budget_amount>,
C<prevent_further_usage>, C<budget_alerting>, a hash reference of
C<will_alert> and C<alert_recipients>, and, for a C<user> budget,
C<expires_at>, a C<YYYY-MM-DD> date, or C<undef> or C<0> to remove the
expiration. With none of them, it sends an empty body. A success holds
a L<Ghojo::Type::Billing::UpdateBudget> with a message and the updated
budget.

L<https://docs.github.com/rest/billing/budgets?apiVersion=2026-03-10#update-a-budget-for-an-organization>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<billing> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
