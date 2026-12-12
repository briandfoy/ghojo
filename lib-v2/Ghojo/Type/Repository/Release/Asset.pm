package Ghojo::Type::Repository::Release::Asset;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		browser_download_url
		content_type
		created_at
		digest
		download_count
		id
		label
		name
		node_id
		size
		state
		updated_at
		uploader
		url
		);
	}

sub _required ( $class ) {
	qw(
		browser_download_url
		content_type
		created_at
		digest
		download_count
		id
		label
		name
		node_id
		size
		state
		updated_at
		uploader
		url
		);
	}

sub _user_fields ( $class ) { qw(uploader) }

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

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

Ghojo::Type::Repository::Release::Asset - a file attached to a release

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Release::Asset;

	my $asset = Ghojo::Type::Repository::Release::Asset->new( $hash_from_json );

	say $asset->name;            # example.zip
	say $asset->size;            # 1024
	say $asset->download_count;  # 42

=head1 DESCRIPTION

This represents a file attached to a release, such as a tarball or a
binary. Getting, updating, or uploading an asset under
C</repos/{owner}/{repo}/releases> returns one of these, and listing a
release's assets returns a list of them. A L<Ghojo::Type::Repository::Release>
holds its assets as these.

It comes from these API schemas:

=over 4

=item * C<release-asset>

=back

=over 4

=item * new( HASH_REF )

Create a new release asset from HASH_REF, a release asset as GitHub
sends it. It warns about each key that is not a release asset field
and leaves it out. C<uploader> comes back as a L<Ghojo::Type::User>,
and the timestamps as L<Ghojo::Type::Value::DateTime> objects. If
HASH_REF does not have every one of the fields below, it warns and
returns nothing. A field that is C<undef> stays C<undef>.

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * browser_download_url

A URL. The web address that downloads the file, such as
C<https://github.com/octocat/Hello-World/releases/download/v1.0.0/example.zip>.

=item * content_type

A string. The media type of the file, such as C<application/zip>.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the asset was uploaded.

=item * digest

A string, or C<undef>. The digest of the file, such as
C<sha256:...>.

=item * download_count

An integer. How many times the file was downloaded.

=item * id

An integer. The ID of the asset.

=item * label

A string, or C<undef>. A short description shown in place of the file
name.

=item * name

A string. The file name of the asset.

=item * node_id

A string. The GraphQL ID of the asset.

=item * size

An integer. The size of the file in bytes.

=item * state

One of C<uploaded> or C<open>. Whether the upload is finished.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the asset last changed.

=item * uploader

A L<Ghojo::Type::User>, or C<undef>. The user who uploaded the file.

=item * url

A URL. The API address of the asset.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for release assets

L<https://docs.github.com/en/rest/releases/assets?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<release-asset> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
