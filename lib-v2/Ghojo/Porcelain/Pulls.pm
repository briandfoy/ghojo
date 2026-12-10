package Ghojo::Porcelain::Pulls;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Pulls' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Pulls - the friendly layer for pull requests

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for pull requests: the work that
takes several of the operations in L<Ghojo::Plumbing::Pulls>. L<Ghojo>
loads it. It gives Ghojo a method for each operation in
L<Ghojo::Plumbing::Pulls>, and has no other behaviors yet.

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Pulls>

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
