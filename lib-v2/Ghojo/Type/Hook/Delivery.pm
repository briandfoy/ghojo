package Ghojo::Type::Hook::Delivery;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		action
		delivered_at
		duration
		event
		guid
		id
		installation_id
		redelivery
		repository_id
		request
		response
		status
		status_code
		throttled_at
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Hook::Delivery - one delivery of a webhook

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<hook-delivery>

=item * C<hook-delivery-item>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * action

A string. The type of activity for the event that triggered the delivery.

=item * delivered_at

A timestamp. Time when the delivery was delivered.

=item * duration

A number. Time spent delivering.

=item * event

A string. The event that triggered the delivery.

=item * guid

A string. Unique identifier for the event (shared with all deliveries for all webhooks that subscribe to this event).

=item * id

An integer. Unique identifier of the delivery.

=item * installation_id

An integer. The id of the GitHub App installation associated with this event.

=item * redelivery

A boolean. Whether the delivery is a redelivery.

=item * repository_id

An integer. The id of the repository associated with this event.

=item * request

An object. Only in C<hook-delivery>.

=item * response

An object. Only in C<hook-delivery>.

=item * status

A string. Description of the status of the attempted delivery.

=item * status_code

An integer. Status code received when delivery was made.

=item * throttled_at

A timestamp. Time when the webhook delivery was throttled.

=item * url

A string. The URL target of the delivery. Only in C<hook-delivery>.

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
