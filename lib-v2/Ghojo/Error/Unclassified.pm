package Ghojo::Error::Unclassified;
use v5.40;
use parent qw(Ghojo::Error::Base);

=encoding utf8

=head1 NAME

Ghojo::Error::Unclassified - a failure that has no other error

=head1 SYNOPSIS

	use Ghojo::Error::Unclassified;

	my $error = Ghojo::Error::Unclassified->new;

	say $error->message;  # Unclassified error

=head1 DESCRIPTION

A failed result always has at least one error. When a failure is made
without any, it gets this one, so you can always count on finding an
error in a failure.

It has everything L<Ghojo::Error::Base> has, and nothing more.

=head1 SEE ALSO

=over 4

=item * Ghojo::Error::Base

L<Ghojo::Error::Base>

=item * Ghojo::Result::Failure

L<Ghojo::Result::Failure>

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
