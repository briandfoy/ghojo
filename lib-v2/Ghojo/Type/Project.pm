package Ghojo::Type::Project;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		closed_at
		created_at
		creator
		deleted_at
		deleted_by
		description
		id
		is_template
		latest_status_update
		node_id
		number
		owner
		public
		short_description
		state
		title
		updated_at
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Project - a project (projects v2)

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<projects-v2>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * closed_at

A timestamp. The time when the project was closed.

=item * created_at

A timestamp. The time when the project was created.

=item * creator

A L<Ghojo::Type::User>. A GitHub user.

=item * deleted_at

A timestamp. The time when the project was deleted.

=item * deleted_by

A L<Ghojo::Type::User>. A GitHub user.

=item * description

A string. A short description of the project.

=item * id

A number. The unique identifier of the project.

=item * is_template

A boolean. Whether this project is a template.

=item * latest_status_update

An object. An status update belonging to a project.

=item * node_id

A string. The node ID of the project.

=item * number

An integer. The project number.

=item * owner

A L<Ghojo::Type::User>. A GitHub user.

=item * public

A boolean. Whether the project is visible to anyone with access to the owner.

=item * short_description

A string. A concise summary of the project.

=item * state

One of C<open>, C<closed>. The current state of the project.

=item * title

A string. The project title.

=item * updated_at

A timestamp. The time when the project was last updated.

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
