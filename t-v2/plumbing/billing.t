#!perl

=encoding utf8

=head1 NAME

billing.t - test Ghojo::Plumbing::Billing

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Billing>,
then send each implemented operation to an organization that doesn't
exist.

The tests that ask GitHub change nothing. The authenticated ones use
the token from L<Local::TestUtils/api_token>, and fail if there is no
token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Billing';

my $missing_org = 'ghojo-no-such-org';

my $missing_budget = '2066deda-923f-43f9-88d2-62395a28c0e9';

my %implemented = (
	'billing/create-organization-budget' => [ 'POST /organizations/{org}/settings/billing/budgets', 'Ghojo::Type::Billing::CreateBudget' ],
	'billing/delete-budget-org'          => [ 'DELETE /organizations/{org}/settings/billing/budgets/{budget_id}', 'Ghojo::Type::Billing::DeleteBudget' ],
	'billing/update-budget-org'          => [ 'PATCH /organizations/{org}/settings/billing/budgets/{budget_id}', 'Ghojo::Type::Billing::UpdateBudget' ],
	);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

=item * sanity

The module loads.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * operations

The table has all 13 operations whose C<operationId> starts with
C<billing/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 13, 'has 13 operations';
	is scalar( grep { ! m{\Abilling/} } @operations ), 0, 'every one is a billing operation';
	};

=item * implemented

Each of the 3 implemented operations has its method and path, every
key of a full entry, what it returns, and a C<billing/budgets> doc link
pinned to the API version. It doesn't come in pages, and it lists each
placeholder in its path as a required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/billing/budgets\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Creating, updating and deleting a budget each succeed with a 200 and a
JSON body.

=cut

subtest 'success' => sub {
	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{success}, [ 200 ], "$id success statuses";
		is_deeply $class->endpoints->{$id}{media_types}, { 200 => [ 'application/json' ] }, "$id media types";
		}
	};

=item * body parameters

Creating a budget can send nine values in the body, and updating one
four, and neither requires any of them. Deleting a budget sends no
body.

=cut

subtest 'body parameters' => sub {
	my @body = grep { $_->{in} eq 'body' } $class->endpoints->{'billing/create-organization-budget'}{parameters}->@*;
	is_deeply
		[ map { $_->{name} } @body ],
		[ qw(budget_amount prevent_further_usage budget_alerting budget_scope budget_entity_name budget_type budget_product_sku user expires_at) ],
		'billing/create-organization-budget body parameters';
	is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], [], 'billing/create-organization-budget requires no body parameters';

	my @update = grep { $_->{in} eq 'body' } $class->endpoints->{'billing/update-budget-org'}{parameters}->@*;
	is_deeply
		[ map { $_->{name} } @update ],
		[ qw(budget_amount prevent_further_usage budget_alerting expires_at) ],
		'billing/update-budget-org body parameters';
	is_deeply [ map { $_->{name} } grep { $_->{required} } @update ], [], 'billing/update-budget-org requires no body parameters';

	is_deeply
		[ map { $_->{name} } grep { $_->{in} eq 'body' } $class->endpoints->{'billing/delete-budget-org'}{parameters}->@* ],
		[],
		'billing/delete-budget-org body parameters';
	};

=item * scopes

GitHub names no scope for any implemented operation.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, [], "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a doc link pinned to the API version, and it lists each
placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 10, 'has 10 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/\S+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * list keys

The one list that GitHub wraps in an object comes in pages and names
the key that holds the list.

=cut

subtest 'list keys' => sub {
	my %list_keys = (
		'billing/get-all-budgets-org' => 'budgets',
		);

	foreach my $id ( sort keys %list_keys ) {
		my $endpoint = $class->endpoints->{$id};
		ok $endpoint->{pages}, "$id pages";
		is $endpoint->{list_key}, $list_keys{$id}, "$id list_key";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Billing';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( billing_get_budget_org => org => 'ghojo-test', budget_id => $missing_budget )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing values

Creating a budget requires no body value, so creating one without the
C<org>, or with an argument it doesn't take, returns a
L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing values' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( billing_create_organization_budget => budget_amount => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( billing_create_organization_budget => org => $missing_org, budget_limit => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, creating, updating or deleting a budget for an
organization that doesn't exist gets a 404, and changes nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'billing_create_organization_budget' )
		->call_ok( billing_create_organization_budget => org => $missing_org, budget_amount => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'billing_delete_budget_org' )
		->call_ok( billing_delete_budget_org => org => $missing_org, budget_id => $missing_budget )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'billing_update_budget_org' )
		->call_ok( billing_update_budget_org => org => $missing_org, budget_id => $missing_budget, budget_amount => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Billing>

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
