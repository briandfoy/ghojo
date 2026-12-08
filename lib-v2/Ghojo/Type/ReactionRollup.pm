package Ghojo::Type::ReactionRollup;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		+1
		-1
		confused
		eyes
		heart
		hooray
		laugh
		rocket
		total_count
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::ReactionRollup - the reaction counts on an item

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<reaction-rollup>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * +1

An integer.

=item * -1

An integer.

=item * confused

An integer.

=item * eyes

An integer.

=item * heart

An integer.

=item * hooray

An integer.

=item * laugh

An integer.

=item * rocket

An integer.

=item * total_count

An integer.

=item * url

A URL.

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
