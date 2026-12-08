package Ghojo::Error::Mismatch;
use v5.40;
use parent qw(Ghojo::Error::Base);

=encoding utf8

=head1 NAME

Ghojo::Error::Mismatch - GitHub's response was not what Ghojo expected

=head1 SYNOPSIS

	use Ghojo::Error::Mismatch;

	my $error = Ghojo::Error::Mismatch->new(
		message  => 'Expected status 204',
		expected => 204,
		got      => 200,
		);

	say $error->expected;  # 204
	say $error->got;       # 200

=head1 DESCRIPTION

This error means GitHub answered, but not in the way Ghojo expected for
that request, such as the wrong status or the wrong kind of body. It
says what Ghojo expected and what it got.

It has everything L<Ghojo::Error::Base> has, and C<new> also takes
C<expected> and C<got>.

=head2 Instance methods

=over 4

=item * expected

Returns what Ghojo expected, or C<undef> if the error doesn't say.

=cut

sub expected ( $self ) { $self->{expected} }

=item * got

Returns what Ghojo got instead, or C<undef> if the error doesn't say.

=cut

sub got      ( $self ) { $self->{got} }

=back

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
