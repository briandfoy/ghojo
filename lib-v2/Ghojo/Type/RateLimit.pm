package Ghojo::Type::RateLimit;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		limit
		rate
		remaining
		reset
		resources
		used
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::RateLimit - the rate-limit status of every budget

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<rate-limit-overview>

=item * C<rate-limit>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * limit

An integer. Only in C<rate-limit>.

=item * rate

A L<Ghojo::Type::RateLimit>. Only in C<rate-limit-overview>.

=item * remaining

An integer. Only in C<rate-limit>.

=item * reset

An integer. Only in C<rate-limit>.

=item * resources

An object. Only in C<rate-limit-overview>.

=item * used

An integer. Only in C<rate-limit>.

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
