package Ghojo::Type::Hook::Config;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		content_type
		insecure_ssl
		secret
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Hook::Config - the configuration of a webhook

=head1 SYNOPSIS

	use Ghojo::Type::Hook::Config;

	my $config = Ghojo::Type::Hook::Config->new( {
		url          => 'https://example.com/webhook',
		content_type => 'json',
		insecure_ssl => '0',
		} );

	say $config->url;           # https://example.com/webhook
	say $config->content_type;  # json

=head1 DESCRIPTION

This represents the configuration of a webhook: where GitHub delivers
its payloads, how it serializes them, and how it signs and sends them.
Getting or updating the webhook configuration of an app, an
organization's webhook, or a repository's webhook returns one of
these. GitHub does not require any field, so an empty configuration is
still a configuration.

It comes from these API schemas:

=over 4

=item * C<webhook-config>

=back

A webhook's C<config> field, in the C<hook> schema, is also a
C<webhook-config>, but L<Ghojo::Type::Hook> keeps it as a hash
reference.

=over 4

=item * new( HASH_REF )

Create a new webhook configuration from HASH_REF, a webhook
configuration as GitHub sends it. It warns about each key that is not a
webhook configuration field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * content_type

A string. The media type GitHub uses to serialize the payloads, either
C<json> or C<form>. The default is C<form>.

=item * insecure_ssl

A string or a number. Whether GitHub skips checking the SSL certificate
of the host in C<url> when it delivers payloads: C<0> means it checks
the certificate, and C<1> means it doesn't. The default is C<0>.

=item * secret

A string. The key GitHub uses to make the HMAC hex digest in the
delivery signature headers. GitHub sends it masked, such as
C<********>, rather than the secret itself.

=item * url

A URL. Where GitHub delivers the payloads, such as
C<https://example.com/webhook>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for app webhooks

L<https://docs.github.com/en/rest/apps/webhooks?apiVersion=2026-03-10>

=item * The REST endpoints for organization webhooks

L<https://docs.github.com/en/rest/orgs/webhooks?apiVersion=2026-03-10>

=item * The REST endpoints for repository webhooks

L<https://docs.github.com/en/rest/repos/webhooks?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<webhook-config> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
