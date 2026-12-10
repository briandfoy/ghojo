package Ghojo::Type::App::Authorization;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		app
		created_at
		expires_at
		fingerprint
		hashed_token
		id
		installation
		note
		note_url
		scopes
		token
		token_last_eight
		updated_at
		url
		user
		);
	}

sub _required ( $class ) {
	qw(
		app
		created_at
		expires_at
		fingerprint
		hashed_token
		id
		note
		note_url
		scopes
		token
		token_last_eight
		updated_at
		url
		);
	}

sub _user_fields ( $class ) { qw(user) }

sub _datetime_fields ( $class ) { qw(created_at expires_at updated_at) }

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

Ghojo::Type::App::Authorization - an app's authorization for a user's token

=head1 SYNOPSIS

	use Ghojo::Type::App::Authorization;

	my $authorization = Ghojo::Type::App::Authorization->new( {
		id               => 1,
		url              => 'https://api.github.com/authorizations/1',
		scopes           => [ 'public_repo', 'user' ],
		token            => 'not-a-real-token',
		token_last_eight => 'Ae178B4a',
		hashed_token     => '25f94a2a5c7fbaf499c665bc73d67c1c87e496da8985131633ee0a95819db2e8',
		app              => {
			client_id => 'Iv1.8a61f9b3a7aba766',
			name      => 'my github app',
			url       => 'https://example.com',
			},
		note             => undef,
		note_url         => undef,
		fingerprint      => undef,
		created_at       => '2011-09-06T17:26:27Z',
		updated_at       => '2011-09-06T20:39:23Z',
		expires_at       => undef,
		} );

	say $authorization->token_last_eight;  # Ae178B4a
	say $authorization->app->{name};       # my github app

=head1 DESCRIPTION

This represents the authorization behind an OAuth token or a GitHub
App user token: which app it belongs to, the user it acts for, and the
scopes it has. Checking a token with
C<POST /applications/{client_id}/token> returns one of these, and so
does making a narrower token with
C<POST /applications/{client_id}/token/scoped>.

It comes from these API schemas:

=over 4

=item * C<authorization>

=back

=over 4

=item * new( HASH_REF )

Create a new authorization from HASH_REF, an authorization as GitHub
sends it. It warns about each key that is not an authorization field
and leaves it out. If HASH_REF does not have one of C<app>,
C<created_at>, C<expires_at>, C<fingerprint>, C<hashed_token>, C<id>,
C<note>, C<note_url>, C<scopes>, C<token>, C<token_last_eight>,
C<updated_at>, or C<url>, it warns and returns nothing. Those keys may
have the value C<undef> where the field says so.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * app

A hash reference. The app the token belongs to, with the keys
C<client_id>, C<name>, and C<url>.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the authorization was made.

=item * expires_at

A L<Ghojo::Type::Value::DateTime>, or C<undef> if the token does not
expire.

=item * fingerprint

A string, or C<undef>. A fingerprint that tells apart authorizations
for the same app and user.

=item * hashed_token

A string, or C<undef>. The SHA-256 hash of the token.

=item * id

An integer. The authorization's ID.

=item * installation

A hash reference, or C<undef>. For a scoped token, the installation it
can reach, with the keys C<permissions>, C<repository_selection>
(C<all> or C<selected>), C<single_file_name>,
C<has_multiple_single_files>, C<single_file_paths>,
C<repositories_url>, and C<account>.

=item * note

A string, or C<undef>. A note about what the authorization is for.

=item * note_url

A URL, or C<undef>. A link about what the authorization is for.

=item * scopes

An array reference of strings, or C<undef>. The OAuth scopes the token
has, such as C<public_repo>.

=item * token

A string. The token itself. Keep it secret.

=item * token_last_eight

A string, or C<undef>. The last eight characters of the token.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the authorization last changed.

=item * url

A URL. The API URL of the authorization, such as
C<https://api.github.com/authorizations/1>.

=item * user

A L<Ghojo::Type::User>, or C<undef>. The user the token acts for.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::User>

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for OAuth authorizations

L<https://docs.github.com/en/rest/apps/oauth-applications?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<authorization> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
