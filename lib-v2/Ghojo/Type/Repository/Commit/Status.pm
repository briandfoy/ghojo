package Ghojo::Type::Repository::Commit::Status;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		avatar_url
		context
		created_at
		creator
		description
		id
		node_id
		state
		target_url
		updated_at
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Commit::Status - a commit status

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<status>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * avatar_url

A string.

=item * context

A string.

=item * created_at

A string.

=item * creator

A L<Ghojo::Type::User>. A GitHub user.

=item * description

A string.

=item * id

An integer.

=item * node_id

A string.

=item * state

A string.

=item * target_url

A string.

=item * updated_at

A string.

=item * url

A string.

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
