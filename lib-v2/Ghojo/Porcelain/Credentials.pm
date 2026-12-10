package Ghojo::Porcelain::Credentials;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Credentials' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Credentials - the friendly layer for credential revocation

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for revoking credentials: the
work that takes several of the operations in
L<Ghojo::Plumbing::Credentials>. L<Ghojo> loads it. It gives Ghojo a
method for each operation in L<Ghojo::Plumbing::Credentials>, and has
no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<credentials_revoke_p>. The twin takes the same arguments and returns
a L<Mojo::Promise> that resolves to the same result. Every method
returns a result; see L<Ghojo::Engine> for the errors a result can
have.

=head2 Methods

=over 4

=item * credentials_revoke( credentials => ARRAY_REF )

Revoke a list of credentials. GitHub accepts the list and revokes the
tokens later. Make this call from a Ghojo without a token: GitHub
refuses an authenticated one.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Credentials>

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
