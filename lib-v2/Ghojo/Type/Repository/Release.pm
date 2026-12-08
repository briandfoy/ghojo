package Ghojo::Type::Repository::Release;
use v5.40;
use parent qw(Ghojo::Type::Base);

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

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Release - a release

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<release>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * assets

A list of L<Ghojo::Type::Repository::Release::Asset>.

=item * assets_url

A URL.

=item * author

A L<Ghojo::Type::User>. A GitHub user.

=item * body

A string.

=item * body_html

A string.

=item * body_text

A string.

=item * created_at

A timestamp.

=item * discussion_url

A URL. The URL of the release discussion.

=item * draft

A boolean. true to create a draft (unpublished) release, false to create a published one.

=item * html_url

A URL.

=item * id

An integer.

=item * immutable

A boolean. Whether or not the release is immutable.

=item * mentions_count

An integer.

=item * name

A string.

=item * node_id

A string.

=item * prerelease

A boolean. Whether to identify the release as a prerelease or a full release.

=item * published_at

A timestamp.

=item * reactions

A L<Ghojo::Type::ReactionRollup>.

=item * tag_name

A string. The name of the tag.

=item * tarball_url

A URL.

=item * target_commitish

A string. Specifies the commitish value that determines where the Git tag is created from.

=item * updated_at

A timestamp.

=item * upload_url

A string.

=item * url

A URL.

=item * zipball_url

A URL.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::ReactionRollup>

=item * L<Ghojo::Type::Repository::Release::Asset>

=item * L<Ghojo::Type::User>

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
