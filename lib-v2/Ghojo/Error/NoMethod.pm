package Ghojo::Error::NoMethod;
use v5.40;
use parent qw(Ghojo::Error::Base);

=encoding utf8

=head1 NAME

Ghojo::Error::NoMethod - the program called a method that doesn't exist

=head1 SYNOPSIS

	use Ghojo::Error::NoMethod;

	my $error = Ghojo::Error::NoMethod->new(
		message => 'No method <get_repo_typo>',
		);

	say $error->kind;  # NoMethod

=head1 DESCRIPTION

This error means the program called a method that Ghojo doesn't have.
Ghojo returns this as an error result instead of dying, the same as it
does for other mistakes in the calling code.

It has everything L<Ghojo::Error::Base> has, and nothing more.

=head1 SEE ALSO

=over 4

=item * Ghojo::Error::Base

L<Ghojo::Error::Base>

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

1;
