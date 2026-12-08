package Ghojo::Type::Verification;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		payload
		reason
		signature
		verified
		verified_at
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Verification - the signature verification of a commit or tag

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<verification>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * payload

A string.

=item * reason

A string.

=item * signature

A string.

=item * verified

A boolean.

=item * verified_at

A string.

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
