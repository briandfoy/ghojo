package Ghojo::Type::App::FromManifest;
use v5.40;
use parent qw(Ghojo::Type::App);

use Carp qw(carp);

sub _accepts ( $class ) {
	(
	$class->SUPER::_accepts,
	qw(
		client_secret
		pem
		webhook_secret
		)
	);
	}

sub _required ( $class ) {
	qw(
		client_id
		client_secret
		created_at
		description
		events
		external_url
		html_url
		id
		name
		node_id
		owner
		pem
		permissions
		updated_at
		webhook_secret
		);
	}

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

Ghojo::Type::App::FromManifest - a GitHub App just made from a manifest

=head1 SYNOPSIS

	use Ghojo::Type::App::FromManifest;

	# $hash is the app as the manifest conversion sends it
	my $app = Ghojo::Type::App::FromManifest->new( $hash );

	say $app->name;       # Octocat App
	say $app->client_id;  # Iv1.8a61f9b3a7aba766
	save_key( $app->pem );

=head1 DESCRIPTION

This represents a GitHub App that GitHub made from an app manifest. The
C</app-manifests/{code}/conversions> endpoint sends it, once, when it
turns the temporary code from the manifest flow into an app. It has
everything a L<Ghojo::Type::App> has, plus the app's secrets: its
client secret, its webhook secret, and its private key. GitHub does not
send these again, so save them.

It comes from these API schemas:

=over 4

=item * the C<apps/create-from-manifest> response, which is the
C<integration> schema with C<client_id>, C<client_secret>,
C<webhook_secret>, and C<pem> added. It has no schema of its own in
C<components/schemas>.

=back

=over 4

=item * new( HASH_REF )

Create a new app from HASH_REF, the app as GitHub sends it from the
manifest conversion. It warns about each key that is not a field and
leaves it out. If HASH_REF is missing a key GitHub always sends, it
warns and returns nothing. Those keys are C<client_id>,
C<client_secret>, C<created_at>, C<description>, C<events>,
C<external_url>, C<html_url>, C<id>, C<name>, C<node_id>, C<owner>,
C<pem>, C<permissions>, C<updated_at>, and C<webhook_secret>. A key that
is there with the value C<undef>, such as a C<webhook_secret> of
C<undef>, is fine.

=back

=head2 Fields

Each field is a method that returns its value. This has every field of
L<Ghojo::Type::App>, plus these:

=over 4

=item * client_id

A string. The app's OAuth client ID. Always here, unlike in
L<Ghojo::Type::App>.

=item * client_secret

A string. The app's OAuth client secret. Keep it out of logs.

=item * pem

A string. The app's private key, in PEM format. Use it to sign the JWT
the app authenticates with. Keep it out of logs.

=item * webhook_secret

A string, or C<undef> if the manifest set no webhook secret. GitHub
signs the app's webhook deliveries with it. Keep it out of logs.

=back

=head1 SEE ALSO

=over 4

=item * Registering a GitHub App from a manifest

L<https://docs.github.com/en/apps/sharing-github-apps/registering-a-github-app-from-a-manifest>

=item * The REST endpoints for GitHub Apps

L<https://docs.github.com/en/rest/apps/apps?apiVersion=2026-03-10#create-a-github-app-from-a-manifest>

=item * GitHub's OpenAPI description of the REST API, which defines the C<apps/create-from-manifest> response in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
