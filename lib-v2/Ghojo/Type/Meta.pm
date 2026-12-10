package Ghojo::Type::Meta;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		actions
		actions_macos
		api
		codespaces
		commit_signing_keys
		copilot
		dependabot
		domains
		git
		github_enterprise_importer
		hooks
		importer
		packages
		pages
		shared_ingress
		ssh_key_fingerprints
		ssh_keys
		verifiable_password_authentication
		web
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Meta - GitHub's API meta information

=head1 SYNOPSIS

	use Ghojo::Type::Meta;

	my $meta = Ghojo::Type::Meta->new( {
		verifiable_password_authentication => true,
		hooks => [ '192.30.252.0/22' ],
		} );

	say for $meta->hooks->@*;  # 192.30.252.0/22

=head1 DESCRIPTION

This represents GitHub's meta information: the IP address ranges that
each GitHub service uses, GitHub's domain names, its SSH host keys and
their fingerprints, and the keys GitHub uses to sign commits made in its
web interface. GitHub changes these values, so get them again rather
than saving them.

Most fields are lists of IP address ranges in CIDR notation, IPv4 and
IPv6 together.

It comes from the C</meta> endpoint, and from these API schemas:

=over 4

=item * C<api-overview>

=back

=over 4

=item * new( HASH_REF )

Create a new meta information object from HASH_REF, as GitHub sends it.
It warns about each key that is not a meta information field and leaves
it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * actions

A list of strings. The IP address ranges of GitHub Actions runners that
GitHub hosts.

=item * actions_macos

A list of strings. The IP address ranges of the macOS runners that
GitHub hosts.

=item * api

A list of strings. The IP address ranges of the API servers.

=item * codespaces

A list of strings. The IP address ranges of Codespaces.

=item * commit_signing_keys

A list of strings. The public keys GitHub uses to sign commits made in
its web interface.

=item * copilot

A list of strings. The IP address ranges of Copilot.

=item * dependabot

A list of strings. The IP address ranges of Dependabot.

=item * domains

An object of GitHub's domain names, by service: C<website>,
C<codespaces>, C<copilot>, C<packages>, C<storage>, and C<actions> are
each a list of strings; C<actions_inbound> has lists of C<full_domains>
and C<wildcard_domains>; and C<artifact_attestations> has a
C<trust_domain> and a list of C<services>.

=item * git

A list of strings. The IP address ranges of the git servers.

=item * github_enterprise_importer

A list of strings. The IP address ranges of GitHub Enterprise Importer.

=item * hooks

A list of strings. The IP address ranges that webhooks come from.

=item * importer

A list of strings. The IP address ranges of the source importer.

=item * packages

A list of strings. The IP address ranges of GitHub Packages.

=item * pages

A list of strings. The IP address ranges of GitHub Pages.

=item * shared_ingress

A list of strings. The IP address ranges of the ingress that several
GitHub services share. These are where requests go, not where GitHub's
requests come from. GitHub leaves this out when there are none.

=item * ssh_key_fingerprints

An object of the fingerprints of GitHub's SSH host keys, by key type:
C<SHA256_RSA>, C<SHA256_DSA>, C<SHA256_ECDSA>, and C<SHA256_ED25519>.

=item * ssh_keys

A list of strings. GitHub's SSH host keys.

=item * verifiable_password_authentication

A boolean. Whether GitHub can check a password, as opposed to a token,
for git over HTTPS.

=item * web

A list of strings. The IP address ranges of the web site.

=back

=head1 SEE ALSO

=over 4

=item * About GitHub's IP addresses

L<https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/about-githubs-ip-addresses>

=item * The REST endpoints for meta data

L<https://docs.github.com/en/rest/meta/meta?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<api-overview> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
