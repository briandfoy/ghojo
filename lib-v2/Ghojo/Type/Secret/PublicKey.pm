package Ghojo::Type::Secret::PublicKey;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		created_at
		id
		key
		key_id
		title
		url
		);
	}

sub _datetime_fields ( $class ) { qw(created_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Secret::PublicKey - a public key for encrypting secrets

=head1 SYNOPSIS

	use Ghojo::Type::Secret::PublicKey;

	my $public_key = Ghojo::Type::Secret::PublicKey->new( {
		key_id => '012345678912345678',
		key    => '2Sg8iYjAxxmI2LvUXpJjkYrMxURPc8r+dB7TJyvv1234',
		} );

	say $public_key->key_id;  # 012345678912345678

=head1 DESCRIPTION

This represents the public key that encrypts a secret's value before
Ghojo sends it to GitHub. To create or update a secret, get the public
key for the place the secret goes, encrypt the value with C<key> (a
libsodium sealed box), and send the encrypted value along with
C<key_id>. Each repository, environment, organization, and user has its
own key for each kind of secret.

Public keys come from the C<.../secrets/public-key> endpoints in the
Actions, Dependabot, and Codespaces categories, such as
C</repos/{owner}/{repo}/actions/secrets/public-key>,
C</orgs/{org}/dependabot/secrets/public-key>, and
C</user/codespaces/secrets/public-key>.

It comes from these API schemas:

=over 4

=item * C<actions-public-key>

=item * C<codespaces-public-key>

=item * C<codespaces-user-public-key>

=item * C<dependabot-public-key>

=back

=over 4

=item * new( HASH_REF )

Create a new public key from HASH_REF, a public key as GitHub sends it.
It warns about each key that is not a public key field and leaves it
out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>. GitHub always sends C<key> and C<key_id>; the
other fields are in the Actions and Codespaces schemas, but not in the
Dependabot or user Codespaces ones.

=over 4

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the key was created.

=item * id

An integer. GitHub's identifier for the key.

=item * key

A string. The public key, Base64 encoded. Encrypt a secret's value with
it.

=item * key_id

A string. The identifier for the key. Send it with a secret's encrypted
value so GitHub knows which key encrypted it.

=item * title

A string. The key's title.

=item * url

A URL. The API URL for the key.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * Encrypting secrets for the REST API

L<https://docs.github.com/en/rest/guides/encrypting-secrets-for-the-rest-api?apiVersion=2026-03-10>

=item * The REST endpoints for GitHub Actions secrets

L<https://docs.github.com/en/rest/actions/secrets?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the public key schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
