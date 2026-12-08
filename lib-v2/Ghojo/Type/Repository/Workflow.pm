package Ghojo::Type::Repository::Workflow;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		badge_url
		created_at
		deleted_at
		html_url
		id
		name
		node_id
		path
		state
		updated_at
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Workflow - an Actions workflow

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<workflow>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * badge_url

A string.

=item * created_at

A timestamp.

=item * deleted_at

A timestamp.

=item * html_url

A string.

=item * id

An integer.

=item * name

A string.

=item * node_id

A string.

=item * path

A string.

=item * state

One of C<active>, C<deleted>, C<disabled_fork>, C<disabled_inactivity>, C<disabled_manually>.

=item * updated_at

A timestamp.

=item * url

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
