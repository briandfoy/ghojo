package Ghojo::Type::Repository::Milestone;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		closed_at
		closed_issues
		created_at
		creator
		description
		due_on
		html_url
		id
		labels_url
		node_id
		number
		open_issues
		state
		title
		updated_at
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Milestone - a milestone

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<milestone>

=item * C<nullable-milestone>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * closed_at

A timestamp.

=item * closed_issues

An integer.

=item * created_at

A timestamp.

=item * creator

A L<Ghojo::Type::User>. A GitHub user.

=item * description

A string.

=item * due_on

A timestamp.

=item * html_url

A URL.

=item * id

An integer.

=item * labels_url

A URL.

=item * node_id

A string.

=item * number

An integer. The number of the milestone.

=item * open_issues

An integer.

=item * state

One of C<open>, C<closed>. The state of the milestone.

=item * title

A string. The title of the milestone.

=item * updated_at

A timestamp.

=item * url

A URL.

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
