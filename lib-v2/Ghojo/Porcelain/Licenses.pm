package Ghojo::Porcelain::Licenses;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Licenses' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Licenses - the friendly layer for licenses

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for licenses: the work that
takes several of the operations in L<Ghojo::Plumbing::Licenses>. L<Ghojo>
loads it. It gives Ghojo a method for each operation in
L<Ghojo::Plumbing::Licenses>, and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<licenses_get_p>. The twin takes the same arguments and returns a
L<Mojo::Promise> that resolves to the same result. Every method
returns a result; see L<Ghojo::Engine> for the errors a result can
have.

=head2 Methods

=over 4

=item * licenses_get( license => KEY )

Get the license with key KEY, such as C<mit>, as a
L<Ghojo::Type::License>.

=item * licenses_get_all_commonly_used( [ featured => BOOLEAN, per_page => N, page => N ] )

Get the commonly used licenses, as a list of L<Ghojo::Type::License>
objects. With a true C<featured>, get only the featured licenses.

=item * licenses_get_for_repo( owner => OWNER, repo => REPO [, ref => REF ] )

Get the license file of OWNER/REPO, as a L<Ghojo::Type::License>. With
C<ref>, look at that branch, tag, or commit instead of the default
branch.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Licenses>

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
