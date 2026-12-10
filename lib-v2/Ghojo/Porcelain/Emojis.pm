package Ghojo::Porcelain::Emojis;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Emojis' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Emojis - the friendly layer for emojis

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for the emojis GitHub knows: the
work that takes several of the operations in L<Ghojo::Plumbing::Emojis>.
L<Ghojo> loads it. It gives Ghojo a method for each operation in
L<Ghojo::Plumbing::Emojis>, and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<emojis_get_p>. The twin takes the same arguments and returns a
L<Mojo::Promise> that resolves to the same result. Every method returns
a result; see L<Ghojo::Engine> for the errors a result can have.

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * emojis_get

List every emoji available to use on GitHub, with its image URL.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Emojis>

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
