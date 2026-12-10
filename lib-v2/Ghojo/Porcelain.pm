package Ghojo::Porcelain;
use v5.40;

use builtin qw(load_module);
no warnings qw(experimental::builtin);

use Mojo::Util qw(monkey_patch);

=encoding utf8

=head1 NAME

Ghojo::Porcelain - what the Ghojo::Porcelain:: modules share

=head1 SYNOPSIS

	package Ghojo::Porcelain::Users;
	use v5.40;

	use Ghojo::Porcelain;

	Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Users' );

=head1 DESCRIPTION

Each C<Ghojo::Porcelain::> module gives L<Ghojo> its methods for one
section of the API. This module has what they share.

=head2 Methods

=over 4

=item * install_plumbing( PLUMBING_CLASS )

Give L<Ghojo> a method for each operation in PLUMBING_CLASS's endpoint
table, such as L<Ghojo::Plumbing::Users>. Each method is named for its
C<operationId>, with C</> and C<-> turned into C<_>, and has a twin
that ends in C<_p> and returns a L<Mojo::Promise>.

=cut

sub install_plumbing ( $class, $plumbing_class ) {
	my $endpoints = load_module( $plumbing_class )->endpoints;

	foreach my $operation ( keys $endpoints->%* ) {
		my $endpoint = $endpoints->{$operation};
		my $name     = $operation =~ tr{/-}{__}r;

		monkey_patch( 'Ghojo',
			$name        => sub ( $self, %args ) { $self->{engine}->request(   $endpoint, %args ) },
			"${name}_p"  => sub ( $self, %args ) { $self->{engine}->request_p( $endpoint, %args ) },
			);
		}
	}

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo>

=item * L<Ghojo::Plumbing>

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
