package Ghojo::Porcelain::HostedCompute;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::HostedCompute' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::HostedCompute - the friendly layer for hosted compute networks

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for an organization's hosted
compute networks: the work that takes several of the operations in
L<Ghojo::Plumbing::HostedCompute>. L<Ghojo> loads it. It gives Ghojo a
method for each operation in L<Ghojo::Plumbing::HostedCompute>, and
has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<hosted_compute_list_network_configurations_for_org_p>. The twin
takes the same arguments and returns a L<Mojo::Promise> that resolves
to the same result. Every method returns a result; see
L<Ghojo::Engine> for the errors a result can have.

=head2 Methods

=over 4

=item * hosted_compute_create_network_configuration_for_org( org => ORG, name => NAME, network_settings_ids => ARRAY_REF [, compute_service => SERVICE, failover_network_settings_ids => ARRAY_REF, failover_network_enabled => BOOLEAN ] )

Create a hosted compute network configuration for an organization, and
get it as a L<Ghojo::Type::Organization::NetworkConfiguration>.

=item * hosted_compute_delete_network_configuration_from_org( org => ORG, network_configuration_id => ID )

Delete one of an organization's hosted compute network configurations.

=item * hosted_compute_update_network_configuration_for_org( org => ORG, network_configuration_id => ID [, name => NAME, compute_service => SERVICE, network_settings_ids => ARRAY_REF, failover_network_settings_ids => ARRAY_REF, failover_network_enabled => BOOLEAN ] )

Update one of an organization's hosted compute network configurations,
and get it as a L<Ghojo::Type::Organization::NetworkConfiguration>.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * hosted_compute_get_network_configuration_for_org( org => ORG, network_configuration_id => ID )

Get one of an organization's hosted compute network configurations.

=item * hosted_compute_get_network_settings_for_org( org => ORG, network_settings_id => ID )

Get one of an organization's hosted compute network settings.

=item * hosted_compute_list_network_configurations_for_org( org => ORG [, per_page => N, page => N ] )

List an organization's hosted compute network configurations.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::HostedCompute>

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
