#!perl

=encoding utf8

=head1 NAME

deployment_protection_rule.t - test Ghojo::Type::Repository::Environment::DeploymentProtectionRule

=head1 DESCRIPTION

These tests check
L<Ghojo::Type::Repository::Environment::DeploymentProtectionRule>,
which holds a custom deployment protection rule on an environment.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Environment::DeploymentProtectionRule';

my %required = (
	id      => 3,
	node_id => 'IEH37kRlcGxveW1lbnRTdGF0ddiv',
	enabled => true,
	app     => {
		id              => 1,
		node_id         => 'GHT58kRlcGxveW1lbnRTdTY!bbcy',
		slug            => 'a-custom-app',
		integration_url => 'https://api.github.com/apps/a-custom-app',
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
	my $rule = $class->new( { %required } );
	isa_ok $rule, $class;
	is_deeply [ sort keys $rule->%* ], [ qw(app enabled id node_id) ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, and C<app> is a hash
reference.

=cut

subtest 'fields' => sub {
	my $rule = $class->new( { %required } );
	is $rule->id, 3, 'id';
	is $rule->node_id, 'IEH37kRlcGxveW1lbnRTdGF0ddiv', 'node_id';
	ok $rule->enabled, 'enabled';

	is $rule->app->{id}, 1, 'app id';
	is $rule->app->{node_id}, 'GHT58kRlcGxveW1lbnRTdTY!bbcy', 'app node_id';
	is $rule->app->{slug}, 'a-custom-app', 'app slug';
	is $rule->app->{integration_url}, 'https://api.github.com/apps/a-custom-app', 'app integration_url';

	my $disabled = $class->new( { %required, enabled => false } );
	ok ! $disabled->enabled, 'enabled can be false';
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
		my $rule = $class->new( \%hash );
		ok ! defined $rule, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a deployment protection rule field is left out, with
a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $rule = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $rule->%* ], [ qw(app enabled id node_id) ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Environment::DeploymentProtectionRule>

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
