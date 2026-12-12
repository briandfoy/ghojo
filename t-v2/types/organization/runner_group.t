#!perl

=encoding utf8

=head1 NAME

runner_group.t - test Ghojo::Type::Organization::RunnerGroup

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::RunnerGroup>, which
holds a group of self-hosted runners in an organization.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::RunnerGroup';

my %required = (
	id                         => 2,
	name                       => 'octo-runner-group',
	visibility                 => 'selected',
	default                    => false,
	runners_url                => 'https://api.github.com/orgs/octo-org/actions/runner_groups/2/runners',
	inherited                  => false,
	allows_public_repositories => true,
	);

my %full = (
	%required,
	selected_repositories_url            => 'https://api.github.com/orgs/octo-org/actions/runner_groups/2/repositories',
	hosted_runners_url                   => 'https://api.github.com/orgs/octo-org/actions/runner_groups/2/hosted-runners',
	network_configuration_id             => 'EC486D5D793175D7E3B29C27318D5C1AAE49A7833FC85F2E82C3D2C54AC7D3BA',
	inherited_allows_public_repositories => false,
	restricted_to_workflows              => true,
	selected_workflows                   => [ 'octo-org/octo-repo/.github/workflows/deploy.yaml@main' ],
	workflow_restrictions_read_only      => false,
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

The object keeps every field it is given, with only the required
fields and with every field.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ required => \%required ], [ full => \%full ] ) {
		my( $name, $hash ) = $shape->@*;
		my $group = $class->new( { $hash->%* } );
		isa_ok $group, $class, $name;
		is_deeply [ sort keys $group->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $group = $class->new( { %full } );
	is $group->id, 2, 'id';
	is $group->name, 'octo-runner-group', 'name';
	is $group->visibility, 'selected', 'visibility';
	ok ! $group->default, 'default';
	is $group->runners_url, 'https://api.github.com/orgs/octo-org/actions/runner_groups/2/runners', 'runners_url';
	ok ! $group->inherited, 'inherited';
	ok $group->allows_public_repositories, 'allows_public_repositories';
	is $group->selected_repositories_url, 'https://api.github.com/orgs/octo-org/actions/runner_groups/2/repositories', 'selected_repositories_url';
	is $group->hosted_runners_url, 'https://api.github.com/orgs/octo-org/actions/runner_groups/2/hosted-runners', 'hosted_runners_url';
	is $group->network_configuration_id, 'EC486D5D793175D7E3B29C27318D5C1AAE49A7833FC85F2E82C3D2C54AC7D3BA', 'network_configuration_id';
	ok ! $group->inherited_allows_public_repositories, 'inherited_allows_public_repositories';
	ok $group->restricted_to_workflows, 'restricted_to_workflows';
	is_deeply $group->selected_workflows, [ 'octo-org/octo-repo/.github/workflows/deploy.yaml@main' ], 'selected_workflows';
	ok ! $group->workflow_restrictions_read_only, 'workflow_restrictions_read_only';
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
		my $group = $class->new( \%hash );
		ok ! defined $group, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a runner group field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $group = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $group->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::RunnerGroup>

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
