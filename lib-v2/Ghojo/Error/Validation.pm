package Ghojo::Error::Validation;
use v5.40;
use parent qw(Ghojo::Error::Base);

=encoding utf8

=head1 NAME

Ghojo::Error::Validation - an argument or value is not valid

=head1 SYNOPSIS

	use Ghojo::Error::Validation;

	my $error = Ghojo::Error::Validation->new(
		message => 'Validation Failed',
		code    => 422,
		);

	say $error->code;  # 422

=head1 DESCRIPTION

This error means something in the request was not valid, such as a bad
argument. Ghojo may catch this before it sends the request, or GitHub
may reject the request.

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
