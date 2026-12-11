package Ghojo::Porcelain::Oidc;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Oidc' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Oidc - the friendly layer for OpenID Connect

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for the OpenID Connect tokens
of an organization or enterprise: the work that takes several of the
operations in L<Ghojo::Plumbing::Oidc>. L<Ghojo> loads it. It gives
Ghojo a method for each operation in L<Ghojo::Plumbing::Oidc>, and has
no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<oidc_get_oidc_custom_sub_template_for_org_p>. The twin takes the
same arguments and returns a L<Mojo::Promise> that resolves to the
same result. Every method returns a result; see L<Ghojo::Engine> for
the errors a result can have.

=head2 Methods

=over 4

=item * oidc_create_oidc_custom_property_inclusion_for_enterprise( enterprise => ENTERPRISE, custom_property_name => CUSTOM_PROPERTY_NAME )

Include a custom property in an enterprise's OIDC tokens.

=item * oidc_create_oidc_custom_property_inclusion_for_org( org => ORG, custom_property_name => CUSTOM_PROPERTY_NAME )

Include a custom property in an organization's OIDC tokens.

=item * oidc_delete_oidc_custom_property_inclusion_for_enterprise( enterprise => ENTERPRISE, custom_property_name => CUSTOM_PROPERTY_NAME )

Stop including a custom property in an enterprise's OIDC tokens.
GitHub returns no message body.

=item * oidc_delete_oidc_custom_property_inclusion_for_org( org => ORG, custom_property_name => CUSTOM_PROPERTY_NAME )

Stop including a custom property in an organization's OIDC tokens.
GitHub returns no message body.

=item * oidc_update_oidc_custom_sub_template_for_org( org => ORG [, include_claim_keys => ARRAY_REF, use_immutable_subject => BOOLEAN ] )

Set an organization's customization template for the OIDC subject
claim. A success holds nothing.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * oidc_get_oidc_custom_sub_template_for_org( org => ORG )

Get an organization's customization template for the OIDC subject
claim.

=item * oidc_list_oidc_custom_property_inclusions_for_enterprise( enterprise => ENTERPRISE )

List the custom properties included in an enterprise's OIDC tokens.

=item * oidc_list_oidc_custom_property_inclusions_for_org( org => ORG )

List the custom properties included in an organization's OIDC tokens.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Oidc>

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
