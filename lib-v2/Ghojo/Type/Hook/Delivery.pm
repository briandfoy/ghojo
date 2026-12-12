package Ghojo::Type::Hook::Delivery;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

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

sub _required ( $class ) {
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
		status
		status_code
		);
	}

sub _datetime_fields ( $class ) { qw(delivered_at throttled_at) }

sub _validate ( $self ) {
	foreach my $field ( $self->_required ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required key <$field>";
		return false;
		}
	return true;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Hook::Delivery - one delivery of a webhook

=head1 SYNOPSIS

	use Ghojo::Type::Hook::Delivery;

	my $delivery = Ghojo::Type::Hook::Delivery->new( {
		id              => 12345678,
		guid            => '0b989ba4-242f-11e5-81e1-c7b6966d2516',
		delivered_at    => '2026-12-01T12:00:00Z',
		redelivery      => false,
		duration        => 0.27,
		status          => 'OK',
		status_code     => 200,
		event           => 'issues',
		action          => 'opened',
		installation_id => undef,
		repository_id   => undef,
		} );

	say $delivery->event;        # issues
	say $delivery->status_code;  # 200

=head1 DESCRIPTION

This represents one delivery of a webhook: one request that GitHub
sent to the webhook's URL for an event, and how it went. Getting one
delivery, with
C</repos/{owner}/{repo}/hooks/{hook_id}/deliveries/{delivery_id}>,
C</orgs/{org}/hooks/{hook_id}/deliveries/{delivery_id}>, or
C</app/hook/deliveries/{delivery_id}>, returns one of these with the
C<request> and C<response>. Listing the deliveries returns these
without C<request>, C<response>, and C<url>.

It comes from these API schemas:

=over 4

=item * C<hook-delivery>

=item * C<hook-delivery-item>

=back

=over 4

=item * new( HASH_REF )

Create a new webhook delivery from HASH_REF, a delivery as GitHub
sends it. It warns about each key that is not a delivery field and
leaves it out. If HASH_REF does not have one of C<action>,
C<delivered_at>, C<duration>, C<event>, C<guid>, C<id>,
C<installation_id>, C<redelivery>, C<repository_id>, C<status>, or
C<status_code>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * action

A string, or C<undef>. The activity of the event, such as C<opened>.

=item * delivered_at

A L<Ghojo::Type::Value::DateTime>. When GitHub made the delivery.

=item * duration

A number. How many seconds the delivery took.

=item * event

A string. The event that caused the delivery, such as C<issues>.

=item * guid

A string. The ID of the event. Every delivery of the same event, to
any webhook, has the same C<guid>.

=item * id

An integer. The ID of the delivery.

=item * installation_id

An integer, or C<undef>. The ID of the GitHub App installation the
event belongs to.

=item * redelivery

A boolean. Whether the delivery sent an earlier one again.

=item * repository_id

An integer, or C<undef>. The ID of the repository the event belongs
to.

=item * request

A hash reference with the keys C<headers> and C<payload>, each a hash
reference or C<undef>: the request GitHub sent. Only in one delivery,
not in a list.

=item * response

A hash reference with the keys C<headers>, a hash reference or
C<undef>, and C<payload>, a string or C<undef>: what the webhook's URL
answered. Only in one delivery, not in a list.

=item * status

A string. How the delivery went, such as C<OK> or
C<failed to connect>.

=item * status_code

An integer. The HTTP status code the webhook's URL answered with.

=item * throttled_at

A L<Ghojo::Type::Value::DateTime>, or C<undef>. When GitHub throttled
the delivery.

=item * url

A string. The URL GitHub sent the delivery to. Only in one delivery,
not in a list.

=back

=head1 SEE ALSO

=over 4

=item * Viewing webhook deliveries

L<https://docs.github.com/en/webhooks/testing-and-troubleshooting-webhooks/viewing-webhook-deliveries>

=item * The REST endpoints for repository webhooks

L<https://docs.github.com/en/rest/repos/webhooks?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<hook-delivery> and C<hook-delivery-item> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

L<https://github.com/github/rest-api-description>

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
