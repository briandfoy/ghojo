package Ghojo::Type::Repository::Workflow::Run::Artifact;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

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

sub _required ( $class ) {
	qw(
		archive_download_url
		created_at
		expired
		expires_at
		id
		name
		node_id
		size_in_bytes
		updated_at
		url
		);
	}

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

Ghojo::Type::Repository::Workflow::Run::Artifact - an Actions artifact

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Workflow::Run::Artifact;

	my $artifact = Ghojo::Type::Repository::Workflow::Run::Artifact->new( {
		id                   => 5,
		node_id              => 'MDEwOkNoZWNrU3VpdGU1',
		name                 => 'AdventureWorks.Framework',
		size_in_bytes        => 12345,
		url                  => 'https://api.github.com/repos/octo-org/octo-docs/actions/artifacts/5',
		archive_download_url => 'https://api.github.com/repos/octo-org/octo-docs/actions/artifacts/5/zip',
		expired              => false,
		created_at           => '2020-01-10T14:59:22Z',
		expires_at           => '2020-03-21T14:59:22Z',
		updated_at           => '2020-02-21T14:59:22Z',
		} );

	say $artifact->name;           # AdventureWorks.Framework
	say $artifact->size_in_bytes;  # 12345

=head1 DESCRIPTION

This represents an artifact, a file that a workflow run uploaded.
Getting one with C</repos/{owner}/{repo}/actions/artifacts/{artifact_id}>
returns one of these. Listing a repository's artifacts with
C</repos/{owner}/{repo}/actions/artifacts>, or a run's with
C</repos/{owner}/{repo}/actions/runs/{run_id}/artifacts>, returns a
list of these.

It comes from these API schemas:

=over 4

=item * C<artifact>

=back

=over 4

=item * new( HASH_REF )

Create a new artifact from HASH_REF, an artifact as GitHub sends it.
It warns about each key that is not an artifact field and leaves it
out. If HASH_REF does not have one of C<archive_download_url>,
C<created_at>, C<expired>, C<expires_at>, C<id>, C<name>, C<node_id>,
C<size_in_bytes>, C<updated_at>, or C<url>, it warns and returns
nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * archive_download_url

A URL. The API URL that downloads the artifact as a zip file.

=item * created_at

A L<Ghojo::Type::Value::DateTime>, or C<undef>. When the artifact was
made.

=item * digest

A string, or C<undef>. The SHA256 digest of the artifact, such as
C<sha256:cfc3236b...>. GitHub sends it only for artifacts uploaded with
C<upload-artifact> v4 or newer.

=item * expired

A boolean. Whether the artifact has expired.

=item * expires_at

A L<Ghojo::Type::Value::DateTime>, or C<undef>. When the artifact
expires.

=item * id

An integer. The artifact's ID.

=item * name

A string. The artifact's name, such as C<AdventureWorks.Framework>.

=item * node_id

A string. The artifact's GraphQL node ID.

=item * size_in_bytes

An integer. The size of the artifact in bytes.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>, or C<undef>. When the artifact last
changed.

=item * url

A URL. The artifact's API URL.

=item * workflow_run

A hash reference, or C<undef>. The run that made the artifact, with the
keys C<id>, C<repository_id>, C<head_repository_id>, C<head_branch>,
and C<head_sha>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for workflow artifacts

L<https://docs.github.com/en/rest/actions/artifacts?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<artifact> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
