package Ghojo::Type::Repository::Label;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		archived_at
		archived_by
		color
		default
		description
		id
		name
		node_id
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Label - a label

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<label>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * archived_at

A timestamp. Timestamp indicating when the label was archived, or C<null> if it has not been archived.

=item * archived_by

A L<Ghojo::Type::User>. The user who archived the label, or C<null> if it has not been archived.

=item * color

A string. 6-character hex code, without the leading #, identifying the color.

=item * default

A boolean. Whether this label comes by default in a new repository.

=item * description

A string. Optional description of the label, such as its purpose.

=item * id

An integer. Unique identifier for the label.

=item * name

A string. The name of the label.

=item * node_id

A string.

=item * url

A URL. URL for the label.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::User>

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
