package Ghojo::Type::Migration;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		archive_url
		created_at
		exclude
		exclude_attachments
		exclude_git_data
		exclude_metadata
		exclude_owner_projects
		exclude_releases
		guid
		id
		lock_repositories
		node_id
		org_metadata_only
		owner
		repositories
		state
		updated_at
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Migration - a migration

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<migration>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * archive_url

A URL.

=item * created_at

A timestamp.

=item * exclude

A list of string. Exclude related items from being returned in the response in order to improve performance of the request.

=item * exclude_attachments

A boolean.

=item * exclude_git_data

A boolean.

=item * exclude_metadata

A boolean.

=item * exclude_owner_projects

A boolean.

=item * exclude_releases

A boolean.

=item * guid

A string.

=item * id

An integer.

=item * lock_repositories

A boolean.

=item * node_id

A string.

=item * org_metadata_only

A boolean.

=item * owner

A L<Ghojo::Type::User>. A GitHub user.

=item * repositories

A list of L<Ghojo::Type::Repository>. The repositories included in the migration.

=item * state

A string.

=item * updated_at

A timestamp.

=item * url

A URL.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository>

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
