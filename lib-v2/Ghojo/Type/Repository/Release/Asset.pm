package Ghojo::Type::Repository::Release::Asset;
use v5.40;
use parent qw(Ghojo::Type::Base);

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

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Release::Asset - a file attached to a release

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<release-asset>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * browser_download_url

A URL.

=item * content_type

A string.

=item * created_at

A timestamp.

=item * digest

A string.

=item * download_count

An integer.

=item * id

An integer.

=item * label

A string.

=item * name

A string. The file name of the asset.

=item * node_id

A string.

=item * size

An integer.

=item * state

One of C<uploaded>, C<open>. State of the release asset.

=item * updated_at

A timestamp.

=item * uploader

A L<Ghojo::Type::User>. A GitHub user.

=item * url

A URL.

=back

=head2 Contains

These fields hold other types:

=over 4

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
