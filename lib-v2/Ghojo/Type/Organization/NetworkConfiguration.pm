package Ghojo::Type::Organization::NetworkConfiguration;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		compute_service
		created_on
		failover_network_enabled
		failover_network_settings_ids
		id
		name
		network_settings_ids
		);
	}

sub _required ( $class ) {
	qw(
		created_on
		id
		name
		);
	}

sub _datetime_fields ( $class ) { qw(created_on) }

sub _validate ( $self ) {
	foreach my $field ( $self->_required ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required key <$field>";
		return false;
		}
	return true;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::NetworkConfiguration - a hosted compute network configuration for an organization

=head1 SYNOPSIS

	use Ghojo::Type::Organization::NetworkConfiguration;

	my $config = Ghojo::Type::Organization::NetworkConfiguration->new( {
		id                   => '123456789ABCDEF',
		name                 => 'my-network-configuration',
		compute_service      => 'actions',
		network_settings_ids => [ '23456789ABDCEF1' ],
		created_on           => '2022-10-09T23:39:01Z',
		} );

	say $config->name;             # my-network-configuration
	say $config->compute_service;  # actions

=head1 DESCRIPTION

This represents a hosted compute network configuration, which connects
GitHub-hosted compute, such as Actions runners, to an organization's
own private network. Creating one with
C</orgs/{org}/settings/network-configurations> returns one of these.

It comes from these API schemas:

=over 4

=item * C<network-configuration>

=back

=over 4

=item * new( HASH_REF )

Create a new network configuration from HASH_REF, a network
configuration as GitHub sends it. It warns about each key that is not a
network configuration field and leaves it out. If HASH_REF does not
have one of C<created_on>, C<id>, or C<name>, it warns and returns
nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * compute_service

One of C<none>, C<actions>, or C<codespaces>. The hosted compute
service the network configuration supports.

=item * created_on

A L<Ghojo::Type::Value::DateTime>, or C<undef>. When the network
configuration was created.

=item * failover_network_enabled

A boolean. Whether the failover network resource is enabled.

=item * failover_network_settings_ids

An array reference of strings, the identifier of each failover network
settings resource in the configuration.

=item * id

A string. The network configuration's identifier, such as
C<123ABC456DEF789>.

=item * name

A string. The name of the network configuration, such as
C<my-network-configuration>.

=item * network_settings_ids

An array reference of strings, the identifier of each network settings
resource in the configuration.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for hosted compute network configurations

L<https://docs.github.com/en/rest/orgs/network-configurations?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<network-configuration> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
