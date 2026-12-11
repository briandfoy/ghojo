#!perl

=encoding utf8

=head1 NAME

update_budget.t - test Ghojo::Type::Billing::UpdateBudget

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Billing::UpdateBudget>, which holds
the response to updating a budget.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Billing::UpdateBudget';

my %required = (
	message => 'Budget successfully updated.',
	budget  => {
		id                    => '2066deda-923f-43f9-88d2-62395a28c0cd',
		budget_type           => 'ProductPricing',
		budget_product_sku    => 'actions_linux',
		budget_scope          => 'repository',
		budget_entity_name    => 'org-name/example-repo-name',
		budget_amount         => 10,
		prevent_further_usage => true,
		budget_alerting       => {
			will_alert       => true,
			alert_recipients => [ qw(mona lisa) ],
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
	my $updated = $class->new( { %required } );
	isa_ok $updated, $class;
	is_deeply [ sort keys $updated->%* ], [ sort keys %required ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $updated = $class->new( { %required } );
	is $updated->message, 'Budget successfully updated.', 'message';

	is $updated->budget->{id}, '2066deda-923f-43f9-88d2-62395a28c0cd', 'budget id';
	is $updated->budget->{budget_scope}, 'repository', 'budget budget_scope';
	is $updated->budget->{budget_entity_name}, 'org-name/example-repo-name', 'budget budget_entity_name';
	is $updated->budget->{budget_amount}, 10, 'budget budget_amount';
	is $updated->budget->{budget_product_sku}, 'actions_linux', 'budget budget_product_sku';
	ok $updated->budget->{prevent_further_usage}, 'budget prevent_further_usage';
	ok $updated->budget->{budget_alerting}{will_alert}, 'budget will_alert';
	is_deeply $updated->budget->{budget_alerting}{alert_recipients}, [ qw(mona lisa) ], 'budget alert_recipients';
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
		my $updated = $class->new( \%hash );
		ok ! defined $updated, "no object without $field";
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
	my $updated = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $updated->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Billing::UpdateBudget>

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
