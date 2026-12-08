package Ghojo::Type::Repository::Workflow::Run::Artifact;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		archive_download_url
		created_at
		digest
		expired
		expires_at
		id
		name
		node_id
		size_in_bytes
		updated_at
		url
		workflow_run
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Workflow::Run::Artifact - an Actions artifact

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<artifact>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * archive_download_url

A string.

=item * created_at

A timestamp.

=item * digest

A string. The SHA256 digest of the artifact.

=item * expired

A boolean. Whether or not the artifact has expired.

=item * expires_at

A timestamp.

=item * id

An integer.

=item * name

A string. The name of the artifact.

=item * node_id

A string.

=item * size_in_bytes

An integer. The size in bytes of the artifact.

=item * updated_at

A timestamp.

=item * url

A string.

=item * workflow_run

An object.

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
