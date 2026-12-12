package Ghojo::Type::Hook;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

use Ghojo::Type::Hook::Config;

=encoding utf8

=head1 NAME

Ghojo::Type::Hook - a repository or organization webhook

=head1 SYNOPSIS

	use Ghojo::Type::Hook;

	my $hook = Ghojo::Type::Hook->new( {
		id         => 42,
		type       => 'Repository',
		name       => 'web',
		active     => true,
		events     => [ 'push', 'pull_request' ],
		config     => { url => 'https://example.com/webhook', content_type => 'json' },
		url        => 'https://api.github.com/repos/octocat/Hello-World/hooks/42',
		ping_url   => 'https://api.github.com/repos/octocat/Hello-World/hooks/42/pings',
		created_at => '2026-11-01T12:00:00Z',
		updated_at => '2026-12-01T12:00:00Z',
		} );

	say $hook->id;           # 42
	say $hook->config->url;  # https://example.com/webhook

=head1 DESCRIPTION

This represents a webhook: a URL that GitHub sends a request to when
some events happen in a repository or an organization. Getting,
creating, or updating a webhook, with
C</repos/{owner}/{repo}/hooks/{hook_id}> or
C</orgs/{org}/hooks/{hook_id}>, returns one of these. A repository's
webhook also has C<test_url> and C<last_response>.

It comes from these API schemas:

=over 4

=item * C<hook>

=item * C<org-hook>

=back

=over 4

=item * new( HASH_REF )

Create a new webhook from HASH_REF, a webhook as GitHub sends it.
C<config> becomes a L<Ghojo::Type::Hook::Config>. It warns about each
key that is not a webhook field and leaves it out. If HASH_REF does
not have one of C<active>, C<config>, C<created_at>, C<events>,
C<id>, C<name>, C<ping_url>, C<type>, C<updated_at>, or C<url>, it
warns and returns nothing.

=cut

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{config} = Ghojo::Type::Hook::Config->new( $data{config} )
		if defined $data{config};

	$class->SUPER::new( \%data );
	}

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

sub _required ( $class ) {
	qw(
		active
		config
		created_at
		events
		id
		name
		ping_url
		type
		updated_at
		url
		);
	}

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

sub _validate ( $self ) {
	foreach my $field ( $self->_required ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required key <$field>";
		return false;
		}
	return true;
	}

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * active

A boolean. Whether GitHub sends requests to the webhook when its
events happen.

=item * config

A L<Ghojo::Type::Hook::Config>, where and how GitHub sends the
requests.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the webhook was created.

=item * deliveries_url

A URL. The API URL of the webhook's deliveries.

=item * events

An array reference of strings, the events that trigger the webhook,
such as C<push> and C<pull_request>.

=item * id

An integer. The ID of the webhook.

=item * last_response

A hash reference with the keys C<code>, C<status>, and C<message>,
each of which may be C<undef>: what the webhook's URL answered the
last time GitHub sent it a request. Only for a repository's webhook.

=item * name

A string. C<web> for a webhook.

=item * ping_url

A URL. The API URL that sends the webhook a C<ping> event.

=item * test_url

A URL. The API URL that triggers the webhook with the latest push to
the repository. Only for a repository's webhook.

=item * type

A string. What the webhook belongs to, such as C<Repository> or
C<Organization>.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the webhook last changed.

=item * url

A URL. The API URL of the webhook.

=back

=head1 SEE ALSO

=over 4

=item * About webhooks

L<https://docs.github.com/en/webhooks/about-webhooks>

=item * The REST endpoints for repository webhooks

L<https://docs.github.com/en/rest/repos/webhooks?apiVersion=2026-03-10>

=item * The REST endpoints for organization webhooks

L<https://docs.github.com/en/rest/orgs/webhooks?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<hook> and C<org-hook> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
