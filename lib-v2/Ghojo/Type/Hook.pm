package Ghojo::Type::Hook;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		active
		config
		created_at
		deliveries_url
		events
		id
		last_response
		name
		ping_url
		test_url
		type
		updated_at
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Hook - a repository or organization webhook

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<hook>

=item * C<org-hook>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * active

A boolean. Determines whether the hook is actually triggered on pushes.

=item * config

An object. Configuration object of the webhook.

=item * created_at

A timestamp.

=item * deliveries_url

A URL.

=item * events

A list of string. Determines what events the hook is triggered for.

=item * id

An integer. Unique identifier of the webhook.

=item * last_response

An object. Only in C<hook>.

=item * name

A string. The name of a valid service, use 'web' for a webhook.

=item * ping_url

A URL.

=item * test_url

A URL. Only in C<hook>.

=item * type

A string.

=item * updated_at

A timestamp.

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
