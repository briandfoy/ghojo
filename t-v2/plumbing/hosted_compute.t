#!perl

=encoding utf8

=head1 NAME

hosted_compute.t - test Ghojo::Plumbing::HostedCompute

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::HostedCompute>, then ask GitHub to create and delete
a network configuration for an organization that doesn't exist.

The authenticated test uses the token from
L<Local::TestUtils/api_token>, and fails if there is no token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::HostedCompute';

my $missing_org = 'ghojo-no-such-org';

my %implemented = (
	'hosted-compute/create-network-configuration-for-org'  => [ 'POST /orgs/{org}/settings/network-configurations', 'Ghojo::Type::Organization::NetworkConfiguration' ],
	'hosted-compute/delete-network-configuration-from-org' => [ 'DELETE /orgs/{org}/settings/network-configurations/{network_configuration_id}', undef ],
	'hosted-compute/update-network-configuration-for-org'  => [ 'PATCH /orgs/{org}/settings/network-configurations/{network_configuration_id}', 'Ghojo::Type::Organization::NetworkConfiguration' ],
	);

my %operations = (
	'hosted-compute/create-network-configuration-for-org' => {
		success  => [ 201 ],
		body     => [ qw(name compute_service network_settings_ids failover_network_settings_ids failover_network_enabled) ],
		required => [ qw(name network_settings_ids) ],
		scopes   => [ 'write:network_configurations' ],
		},
	'hosted-compute/delete-network-configuration-from-org' => {
		success  => [ 204 ],
		body     => [],
		required => [],
		scopes   => [ 'write:network_configurations' ],
		},
	'hosted-compute/update-network-configuration-for-org' => {
		success  => [ 200 ],
		body     => [ qw(name compute_service network_settings_ids failover_network_settings_ids failover_network_enabled) ],
		required => [],
		scopes   => [ 'write:network_configurations' ],
		},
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

The table has all 6 operations whose C<operationId> starts with
C<hosted-compute/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 6, 'has 6 operations';
	is scalar( grep { ! m{\Ahosted-compute/} } @operations ), 0, 'every one is a hosted-compute operation';
	};

=item * implemented

Each implemented operation has its method and path, every key of a
full entry, the type it returns, and a C<network-configurations> doc
link pinned to the API version. It lists each placeholder in its path
as a required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		my( $route, $returns ) = $implemented{$id}->@*;

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/orgs/network-configurations\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Creating a network configuration succeeds with a 201, updating one with
a 200, and deleting one with a 204.

=cut

subtest 'success' => sub {
	foreach my $id ( sort keys %operations ) {
		is_deeply $class->endpoints->{$id}{success}, $operations{$id}{success}, "$id success";
		}
	};

=item * body parameters

Each implemented operation lists what goes in its body, in GitHub's
order, and which of those values it requires. Updating a network
configuration requires none of its values. Deleting a network
configuration sends no body.

=cut

subtest 'body parameters' => sub {
	foreach my $id ( sort keys %operations ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $operations{$id}{body}, "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $operations{$id}{required}, "$id required body parameters";
		}
	};

=item * scopes

Creating, updating or deleting a network configuration needs
C<write:network_configurations>.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %operations ) {
		is_deeply $class->endpoints->{$id}{scopes}, $operations{$id}{scopes}, "$id scopes";
		}
	};

=item * validation

Without a token or the network, a call missing C<name> or
C<network_settings_ids> fails with L<Ghojo::Error::Validation> and
sends nothing.

=cut

subtest 'validation' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( hosted_compute_create_network_configuration_for_org => org => $missing_org, network_settings_ids => [ 'ghojo-no-such-settings' ] )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( hosted_compute_create_network_configuration_for_org => org => $missing_org, name => 'ghojo-no-such-configuration' )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a C<network-configurations> doc link pinned to the API
version, and it lists each placeholder in its path as a required path
parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 3, 'has 3 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/orgs/network-configurations\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * lists

Only the list of network configurations comes in pages, in the
C<network_configurations> key.

=cut

subtest 'lists' => sub {
	my $id = 'hosted-compute/list-network-configurations-for-org';
	ok $class->endpoints->{$id}{pages}, "$id pages";
	is $class->endpoints->{$id}{list_key}, 'network_configurations', "$id list_key";

	foreach my $other ( grep { $_ ne $id } sort keys $class->endpoints->%* ) {
		ok ! $class->endpoints->{$other}{pages}, "$other does not page";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::HostedCompute';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( hosted_compute_list_network_configurations_for_org => org => 'github' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * authenticated

With the token, creating, updating or deleting a network configuration
for an organization that doesn't exist gets a 404, so nothing changes.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok
		->call_ok( hosted_compute_create_network_configuration_for_org =>
			org                  => $missing_org,
			name                 => 'ghojo-no-such-configuration',
			network_settings_ids => [ 'ghojo-no-such-settings' ],
			)
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( hosted_compute_update_network_configuration_for_org =>
			org                      => $missing_org,
			network_configuration_id => 'ghojo-no-such-configuration',
			name                     => 'ghojo-no-such-configuration',
			)
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( hosted_compute_delete_network_configuration_from_org =>
			org                      => $missing_org,
			network_configuration_id => 'ghojo-no-such-configuration',
			)
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::HostedCompute>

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
