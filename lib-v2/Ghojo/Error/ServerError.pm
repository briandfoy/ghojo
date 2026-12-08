package Ghojo::Error::ServerError;
use v5.40;
use parent qw(Ghojo::Error::Base);

=encoding utf8

=head1 NAME

Ghojo::Error::ServerError - GitHub couldn't be reached or had a problem

=head1 SYNOPSIS

	use Ghojo::Error::ServerError;

	my $error = Ghojo::Error::ServerError->new(
		message => 'Service unavailable',
		code    => 503,
		);

	say $error->code;  # 503

=head1 DESCRIPTION

This error means the request didn't get a useful answer because of
something on GitHub's side or in between: GitHub couldn't be reached,
or it answered with a server error. Trying again later may work.

It has everything L<Ghojo::Error::Base> has, and nothing more.

=head1 SEE ALSO

=over 4

=item * Ghojo::Error::Base

L<Ghojo::Error::Base>

=item * GitHub Status

L<https://www.githubstatus.com>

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
