package Ghojo::Type::User::Notification;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		id
		last_read_at
		reason
		repository
		subject
		subscription_url
		unread
		updated_at
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::User::Notification - a notification thread

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<thread>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * id

A string.

=item * last_read_at

A string.

=item * reason

A string.

=item * repository

A L<Ghojo::Type::Repository>. Minimal Repository.

=item * subject

An object.

=item * subscription_url

A string.

=item * unread

A boolean.

=item * updated_at

A string.

=item * url

A string.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository>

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
