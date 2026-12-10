#!perl

=encoding utf8

=head1 NAME

network_configuration.t - test Ghojo::Type::Organization::NetworkConfiguration

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::NetworkConfiguration>,
which holds a hosted compute network configuration for an
organization.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::NetworkConfiguration';

my %required = (
	id         => '123456789ABCDEF',
	name       => 'my-network-configuration',
	created_on => '2022-10-09T23:39:01Z',
	);

my %full = (
	%required,
	compute_service               => 'actions',
	network_settings_ids          => [ '23456789ABDCEF1', '3456789ABDCEF12' ],
	failover_network_settings_ids => [ '456789ABDCEF123' ],
	failover_network_enabled      => true,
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
		my $config = $class->new( { $hash->%* } );
		isa_ok $config, $class, $name;
		is_deeply [ sort keys $config->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, and C<created_on> is a
L<Ghojo::Type::Value::DateTime>.

=cut

subtest 'fields' => sub {
	my $config = $class->new( { %full } );
	is $config->id, '123456789ABCDEF', 'id';
	is $config->name, 'my-network-configuration', 'name';
	is $config->compute_service, 'actions', 'compute_service';
	ok $config->failover_network_enabled, 'failover_network_enabled';

	is_deeply $config->network_settings_ids, [ '23456789ABDCEF1', '3456789ABDCEF12' ], 'network_settings_ids';
	is_deeply $config->failover_network_settings_ids, [ '456789ABDCEF123' ], 'failover_network_settings_ids';

	isa_ok $config->created_on, 'Ghojo::Type::Value::DateTime', 'created_on';
	is $config->created_on->moment, '2022-10-09T23:39:01Z', 'created_on keeps the moment';

	my $no_time = $class->new( { %required, created_on => undef } );
	isa_ok $no_time, $class, 'with undefined created_on';
	ok ! defined $no_time->created_on, 'undefined created_on stays undefined';

	my $required = $class->new( { %required } );
	ok ! defined $required->compute_service, 'unsent compute_service is undefined';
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
		my $config = $class->new( \%hash );
		ok ! defined $config, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a network configuration field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $config = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $config->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::NetworkConfiguration>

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
