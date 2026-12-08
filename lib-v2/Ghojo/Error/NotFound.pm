package Ghojo::Error::NotFound;
use v5.40;
use parent qw(Ghojo::Error::Base);

=encoding utf8

=head1 NAME

Ghojo::Error::NotFound - the thing you asked for isn't there

=head1 SYNOPSIS

	use Ghojo::Error::NotFound;

	my $error = Ghojo::Error::NotFound->new(
		message => 'Repository not found',
		code    => 404,
		);

	say $error->code;  # 404

=head1 DESCRIPTION

This error means the thing you asked for doesn't exist, or nothing
matched the request. GitHub also answers 404 when you can't see a
private resource, so this error may also mean the token can't see it.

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
