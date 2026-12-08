package Ghojo::Type::Repository::Traffic;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		clones
		count
		timestamp
		uniques
		views
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Traffic - repository views or clones over time

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<traffic>

=item * C<view-traffic>

=item * C<clone-traffic>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * clones

A list of L<Ghojo::Type::Repository::Traffic>. Only in C<clone-traffic>.

=item * count

An integer.

=item * timestamp

A timestamp. Only in C<traffic>.

=item * uniques

An integer.

=item * views

A list of L<Ghojo::Type::Repository::Traffic>. Only in C<view-traffic>.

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
