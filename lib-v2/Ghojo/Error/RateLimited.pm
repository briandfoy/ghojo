package Ghojo::Error::RateLimited;
use v5.40;
use parent qw(Ghojo::Error::Base);

=encoding utf8

=head1 NAME

Ghojo::Error::RateLimited - GitHub's rate limit stopped the request

=head1 SYNOPSIS

	use Ghojo::Error::RateLimited;

	my $error = Ghojo::Error::RateLimited->new(
		message      => 'API rate limit exceeded',
		next_allowed => time + 60,
		);

	say "Try again at ", scalar localtime $error->next_allowed;

=head1 DESCRIPTION

This error means the request used up GitHub's rate limit, or would
have, so it didn't go through. It says when you can try again.

It has everything L<Ghojo::Error::Base> has, and C<new> also takes
C<next_allowed>.

=head2 Instance methods

=over 4

=item * next_allowed

Returns the time, in epoch seconds, when GitHub will allow requests
again, or C<undef> if the error doesn't say.

=cut

sub next_allowed ( $self ) { $self->{next_allowed} }

=back

=head1 SEE ALSO

=over 4

=item * Ghojo::Error::Base

L<Ghojo::Error::Base>

=item * Rate limits for the REST API

L<https://docs.github.com/en/rest/using-the-rest-api/rate-limits-for-the-rest-api?apiVersion=2026-03-10>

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
