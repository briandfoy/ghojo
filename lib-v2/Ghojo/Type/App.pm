package Ghojo::Type::App;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		client_id
		created_at
		description
		events
		external_url
		html_url
		id
		installations_count
		name
		node_id
		owner
		permissions
		slug
		updated_at
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::App - a GitHub App

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<integration>

=item * C<nullable-integration>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * client_id

A string.

=item * created_at

A timestamp.

=item * description

A string.

=item * events

A list of string. The list of events for the GitHub app.

=item * external_url

A URL.

=item * html_url

A URL.

=item * id

An integer. Unique identifier of the GitHub app.

=item * installations_count

An integer. The number of installations associated with the GitHub app.

=item * name

A string. The name of the GitHub app.

=item * node_id

A string.

=item * owner

A L<Ghojo::Type::User> or a L<Ghojo::Type::Enterprise>.

=item * permissions

An object. The set of permissions for the GitHub app.

=item * slug

A string. The slug name of the GitHub app.

=item * updated_at

A timestamp.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Enterprise>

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
