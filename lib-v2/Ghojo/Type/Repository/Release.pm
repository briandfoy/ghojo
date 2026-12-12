package Ghojo::Type::Repository::Release;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

use Ghojo::Type::ReactionRollup;
use Ghojo::Type::Repository::Release::Asset;

sub _accepts ( $class ) {
	qw(
		assets
		assets_url
		author
		body
		body_html
		body_text
		created_at
		discussion_url
		draft
		html_url
		id
		immutable
		mentions_count
		name
		node_id
		prerelease
		published_at
		reactions
		tag_name
		tarball_url
		target_commitish
		updated_at
		upload_url
		url
		zipball_url
		);
	}

sub _required ( $class ) {
	qw(
		assets
		assets_url
		author
		created_at
		draft
		html_url
		id
		name
		node_id
		prerelease
		published_at
		tag_name
		tarball_url
		target_commitish
		upload_url
		url
		zipball_url
		);
	}

sub _user_fields ( $class ) { qw(author) }

sub _datetime_fields ( $class ) { qw(created_at published_at updated_at) }

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{assets} = [ map { Ghojo::Type::Repository::Release::Asset->new( $_ ) } $data{assets}->@* ]
		if defined $data{assets};

	$data{reactions} = Ghojo::Type::ReactionRollup->new( $data{reactions} )
		if defined $data{reactions};

	$class->SUPER::new( \%data );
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

Ghojo::Type::Repository::Release - a release

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Release;

	my $release = Ghojo::Type::Repository::Release->new( $hash_from_json );

	say $release->tag_name;      # v1.0.0
	say $release->author->login; # octocat

	foreach my $asset ( $release->assets->@* ) {
		say $asset->name;
		}

=head1 DESCRIPTION

This represents a release of a repository: a tag with a name, notes,
and files attached to it. Getting, creating, or updating a release
under C</repos/{owner}/{repo}/releases>, including the latest release
and a release by its tag, returns one of these, and listing a
repository's releases returns a list of them.

It comes from these API schemas:

=over 4

=item * C<release>

=back

=over 4

=item * new( HASH_REF )

Create a new release from HASH_REF, a release as GitHub sends it. It
warns about each key that is not a release field and leaves it out.
C<author> comes back as a L<Ghojo::Type::User>, each of C<assets> as a
L<Ghojo::Type::Repository::Release::Asset>, C<reactions> as a
L<Ghojo::Type::ReactionRollup>, and the timestamps as
L<Ghojo::Type::Value::DateTime> objects. If HASH_REF does not have one
of C<assets>, C<assets_url>, C<author>, C<created_at>, C<draft>,
C<html_url>, C<id>, C<name>, C<node_id>, C<prerelease>,
C<published_at>, C<tag_name>, C<tarball_url>, C<target_commitish>,
C<upload_url>, C<url>, or C<zipball_url>, it warns and returns nothing.
A field that is C<undef> stays C<undef>. HASH_REF itself is not
changed.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * assets

An array reference of L<Ghojo::Type::Repository::Release::Asset>
objects, the files attached to the release.

=item * assets_url

A URL. The API address of the release's assets.

=item * author

A L<Ghojo::Type::User>. The user who made the release.

=item * body

A string, or C<undef>. The release notes, in Markdown.

=item * body_html

A string. The release notes rendered as HTML. GitHub sends it only
when the request asks for the HTML or full media type.

=item * body_text

A string. The release notes as plain text. GitHub sends it only when
the request asks for the text or full media type.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the release was made.

=item * discussion_url

A URL. The web page of the discussion about the release.

=item * draft

A boolean. Whether the release is a draft, which only users with push
access can see.

=item * html_url

A URL. The web page of the release, such as
C<https://github.com/octocat/Hello-World/releases/v1.0.0>.

=item * id

An integer. The ID of the release.

=item * immutable

A boolean. Whether the release can no longer be changed.

=item * mentions_count

An integer. How many users the release notes mention.

=item * name

A string, or C<undef>. The title of the release.

=item * node_id

A string. The GraphQL ID of the release.

=item * prerelease

A boolean. Whether the release is a prerelease rather than a full
release.

=item * published_at

A L<Ghojo::Type::Value::DateTime>, or C<undef> for a draft. When the
release was published.

=item * reactions

A L<Ghojo::Type::ReactionRollup>. The counts of reactions to the
release.

=item * tag_name

A string. The name of the release's tag, such as C<v1.0.0>.

=item * tarball_url

A URL, or C<undef>. The API address that downloads the source as a
tarball.

=item * target_commitish

A string. The branch or commit the tag was made from, such as
C<main>.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>, or C<undef>. When the release last
changed.

=item * upload_url

A string. The URI template for uploading an asset, such as
C<https://uploads.github.com/repos/octocat/Hello-World/releases/1/assets{?name,label}>.

=item * url

A URL. The API address of the release.

=item * zipball_url

A URL, or C<undef>. The API address that downloads the source as a
zip file.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for releases

L<https://docs.github.com/en/rest/releases/releases?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<release> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
