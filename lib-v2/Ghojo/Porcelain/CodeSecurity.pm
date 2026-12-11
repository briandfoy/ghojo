package Ghojo::Porcelain::CodeSecurity;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::CodeSecurity' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::CodeSecurity - the friendly layer for code security configurations

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for code security
configurations: the work that takes several of the operations in
L<Ghojo::Plumbing::CodeSecurity>. L<Ghojo> loads it. It gives Ghojo a
method for each operation in L<Ghojo::Plumbing::CodeSecurity>, and has
no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<code_security_get_configurations_for_org_p>. The twin takes the same
arguments and returns a L<Mojo::Promise> that resolves to the same
result. Every method returns a result; see L<Ghojo::Engine> for the
errors a result can have.

=head2 Methods

=over 4

=item * code_security_attach_configuration( org => ORG, configuration_id => ID, scope => SCOPE [, selected_repository_ids => ARRAY_REF ] )

Attach a code security configuration to repositories. GitHub does the
work later, so a success holds nothing and doesn't mean the
repositories have the configuration yet.

=item * code_security_attach_enterprise_configuration( enterprise => ENTERPRISE, configuration_id => ID, scope => SCOPE )

Attach an enterprise code security configuration to repositories.
GitHub does the work later, so a success holds nothing and doesn't
mean the repositories have the configuration yet.

=item * code_security_create_configuration( org => ORG, name => NAME [, description => TEXT, advanced_security => STATUS, dependabot_alerts => STATUS, secret_scanning => STATUS, enforcement => ENFORCEMENT, ... ] )

Create a code security configuration in an organization, and get the
new L<Ghojo::Type::CodeSecurity::Configuration>.

=item * code_security_create_configuration_for_enterprise( enterprise => ENTERPRISE, name => NAME [, description => TEXT, advanced_security => STATUS, dependabot_alerts => STATUS, secret_scanning => STATUS, enforcement => ENFORCEMENT, ... ] )

Create a code security configuration in an enterprise, and get the new
L<Ghojo::Type::CodeSecurity::Configuration>.

=item * code_security_delete_configuration( org => ORG, configuration_id => ID )

Delete a code security configuration from an organization. A success
holds nothing.

=item * code_security_delete_configuration_for_enterprise( enterprise => ENTERPRISE, configuration_id => ID )

Delete a code security configuration from an enterprise. A success
holds nothing.

=item * code_security_detach_configuration( org => ORG, selected_repository_ids => ARRAY_REF )

Detach the code security configurations from some repositories. A
success holds nothing.

=item * code_security_set_configuration_as_default( org => ORG, configuration_id => ID [, default_for_new_repos => VISIBILITY ] )

Make a code security configuration the organization's default for new repositories.

=item * code_security_set_configuration_as_default_for_enterprise( enterprise => ENTERPRISE, configuration_id => ID [, default_for_new_repos => VISIBILITY ] )

Make a code security configuration the enterprise's default for new repositories.

=item * code_security_update_configuration( org => ORG, configuration_id => ID [, name => NAME, description => TEXT, secret_scanning => STATUS, enforcement => ENFORCEMENT, ... ] )

Change any of the settings of an organization's code security
configuration, and get the updated
L<Ghojo::Type::CodeSecurity::Configuration>, or nothing if nothing
changed.

=item * code_security_update_enterprise_configuration( enterprise => ENTERPRISE, configuration_id => ID [, name => NAME, description => TEXT, secret_scanning => STATUS, enforcement => ENFORCEMENT, ... ] )

Change any of the settings of an enterprise's code security
configuration, and get the updated
L<Ghojo::Type::CodeSecurity::Configuration>.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * code_security_get_configuration( org => ORG, configuration_id => ID )

Get one of an organization's code security configurations.

=item * code_security_get_configuration_for_repository( owner => OWNER, repo => REPO )

Get the code security configuration that manages a repository.

=item * code_security_get_configurations_for_enterprise( enterprise => ENTERPRISE [, per_page => N, before => CURSOR, after => CURSOR ] )

Get an enterprise's code security configurations.

=item * code_security_get_configurations_for_org( org => ORG [, target_type => TYPE, per_page => N, before => CURSOR, after => CURSOR ] )

Get an organization's code security configurations.

=item * code_security_get_default_configurations( org => ORG )

Get an organization's default code security configurations.

=item * code_security_get_default_configurations_for_enterprise( enterprise => ENTERPRISE )

Get an enterprise's default code security configurations.

=item * code_security_get_repositories_for_configuration( org => ORG, configuration_id => ID [, per_page => N, before => CURSOR, after => CURSOR, status => STATUSES ] )

Get the repositories a code security configuration is attached to.

=item * code_security_get_repositories_for_enterprise_configuration( enterprise => ENTERPRISE, configuration_id => ID [, per_page => N, before => CURSOR, after => CURSOR, status => STATUSES ] )

Get the repositories an enterprise code security configuration is attached to.

=item * code_security_get_single_configuration_for_enterprise( enterprise => ENTERPRISE, configuration_id => ID )

Get one of an enterprise's code security configurations.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::CodeSecurity>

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
