package Ghojo::Error::NeedsAuth;
use v5.40;
use parent qw(Ghojo::Error::Base);

=encoding utf8

=head1 NAME

Ghojo::Error::NeedsAuth - the request needs a token that works

=head1 SYNOPSIS

	use Ghojo::Error::NeedsAuth;

	my $error = Ghojo::Error::NeedsAuth->new(
		message => 'Bad credentials',
		code    => 401,
		);

	say $error->message;  # Bad credentials

=head1 DESCRIPTION

This error means the request needs authentication and didn't have it.
Either there was no token for a request that needs one, or GitHub
rejected the token.

It has everything L<Ghojo::Error::Base> has, and nothing more.

=head1 SEE ALSO

=over 4

=item * Ghojo::Error::Base

L<Ghojo::Error::Base>

=item * Ghojo::Error::MissingScope

L<Ghojo::Error::MissingScope>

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
