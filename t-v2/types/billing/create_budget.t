#!perl

=encoding utf8

=head1 NAME

create_budget.t - test Ghojo::Type::Billing::CreateBudget

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Billing::CreateBudget>, which holds
the response to creating a budget.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Billing::CreateBudget';

my %required = (
	message => 'Budget successfully created.',
	budget  => {
		id                    => 'f5236c62-157f-4d8f-a79e-ffb91058ee97',
		budget_type           => 'ProductPricing',
		budget_product_sku    => 'actions',
		budget_scope          => 'organization',
		budget_entity_name    => 'example-organization',
		budget_amount         => 100,
		prevent_further_usage => true,
		budget_alerting       => {
			will_alert       => false,
			alert_recipients => [],
			},
		},
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has C<new>.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	isa_ok $class, 'Ghojo::Type::Base';
	isa_ok $class, 'Hash::AsObject';
	can_ok $class, qw(new);
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

The object keeps every field it is given.

=cut

subtest 'new' => sub {
	my $created = $class->new( { %required } );
	isa_ok $created, $class;
	is_deeply [ sort keys $created->%* ], [ sort keys %required ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, and C<budget> is a
hash reference.

=cut

subtest 'fields' => sub {
	my $created = $class->new( { %required } );
	is $created->message, 'Budget successfully created.', 'message';

	is ref $created->budget, 'HASH', 'budget is a hash reference';
	is $created->budget->{id}, 'f5236c62-157f-4d8f-a79e-ffb91058ee97', 'budget id';
	is $created->budget->{budget_scope}, 'organization', 'budget budget_scope';
	is $created->budget->{budget_amount}, 100, 'budget budget_amount';
	is $created->budget->{budget_product_sku}, 'actions', 'budget budget_product_sku';
	ok ! $created->budget->{budget_alerting}{will_alert}, 'budget will_alert';
	};

=item * missing required fields

Without one of its required fields, C<new> warns and returns nothing.

=cut

subtest 'missing required fields' => sub {
	foreach my $field ( sort keys %required ) {
		my %hash = %required;
		delete $hash{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $created = $class->new( \%hash );
		ok ! defined $created, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a field of the response is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $created = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $created->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Billing::CreateBudget>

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
