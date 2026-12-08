package Ghojo::Type::Runner::Label;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		id
		name
		type
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Runner::Label - a label on a self-hosted runner

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<runner-label>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * id

An integer. Unique identifier of the label.

=item * name

A string. Name of the label.

=item * type

One of C<read-only>, C<custom>. The type of label.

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
