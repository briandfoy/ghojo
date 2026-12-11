package Local::Mock::Porcelain::Shapes;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Local::Mock::Plumbing::Shapes' );

=encoding utf8

=head1 NAME

Local::Mock::Porcelain::Shapes - give Ghojo the test-only Shapes methods

=head1 SYNOPSIS

	use Ghojo;

	my $ghojo = Ghojo->new( {
		namespaces => [ 'Ghojo::Porcelain', 'Local::Mock::Porcelain' ],
		...
		} );

	my $result = $ghojo->shapes_object( scenario => 'mock-user' );

=head1 DESCRIPTION

Loading this module gives L<Ghojo> a method for each entry in
L<Local::Mock::Plumbing::Shapes>, such as C<shapes_object> and
C<shapes_download>, each with a C<_p> twin. Each takes one argument,
C<scenario>, the name of the mock GitHub app's scenario to answer with.

=head1 SEE ALSO

=over 4

=item * L<Local::Mock::Plumbing::Shapes>

=item * L<Local::Mock::GitHub>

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
