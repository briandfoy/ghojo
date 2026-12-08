package Ghojo::Type::Organization::IssueType;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		color
		created_at
		description
		id
		is_enabled
		name
		node_id
		updated_at
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::IssueType - an issue type

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<issue-type>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * color

One of C<gray>, C<blue>, C<green>, C<yellow>, C<orange>, C<red>, C<pink>, C<purple>. The color of the issue type.

=item * created_at

A timestamp. The time the issue type created.

=item * description

A string. The description of the issue type.

=item * id

An integer. The unique identifier of the issue type.

=item * is_enabled

A boolean. The enabled state of the issue type.

=item * name

A string. The name of the issue type.

=item * node_id

A string. The node identifier of the issue type.

=item * updated_at

A timestamp. The time the issue type last updated.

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
