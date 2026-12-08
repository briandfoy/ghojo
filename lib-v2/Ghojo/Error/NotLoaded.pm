package Ghojo::Error::NotLoaded;
use v5.40;
use parent qw(Ghojo::Error::Base);

=encoding utf8

=head1 NAME

Ghojo::Error::NotLoaded - the object doesn't have that field loaded

=head1 SYNOPSIS

	use Ghojo::Error::NotLoaded;

	my $error = Ghojo::Error::NotLoaded->new(
		message => 'The field <topics> is not loaded',
		);

	say $error->message;

=head1 DESCRIPTION

This error means you asked an object for a field that it doesn't have
yet, because the response it came from didn't include that field.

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
