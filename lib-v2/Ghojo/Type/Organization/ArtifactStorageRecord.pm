package Ghojo::Type::Organization::ArtifactStorageRecord;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		artifact_url
		created_at
		digest
		id
		name
		registry_url
		repository
		status
		updated_at
		);
	}

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::ArtifactStorageRecord - where an organization's artifact is stored

=head1 SYNOPSIS

	use Ghojo::Type::Organization::ArtifactStorageRecord;

	my $record = Ghojo::Type::Organization::ArtifactStorageRecord->new( {
		name         => 'libfoo',
		digest       => 'sha256:1bb1e949e55dcefc6353e7b36c8897d2a107d8e8dca49d4e3c0ea8493fc0bc72',
		artifact_url => 'https://reg.example.com/artifactory/bar/libfoo-1.2.3',
		registry_url => 'https://reg.example.com/artifactory/',
		repository   => 'bar',
		status       => 'active',
		} );

	say $record->name;          # libfoo
	say $record->registry_url;  # https://reg.example.com/artifactory/

=head1 DESCRIPTION

This represents an artifact metadata storage record: where an artifact
from one of an organization's repositories is kept in an artifact
registry. Creating one with
C<POST /orgs/{org}/artifacts/metadata/storage-record> returns these,
and so does listing them with
C<GET /orgs/{org}/artifacts/{subject_digest}/metadata/storage-records>.

It comes from these API schemas:

=over 4

=item * The items of C<storage_records> in the responses of
C<orgs/create-artifact-storage-record> and
C<orgs/list-artifact-storage-records>, which have no named API schema

=back

=over 4

=item * new( HASH_REF )

Create a new storage record from HASH_REF, a storage record as GitHub
sends it. It warns about each key that is not a storage record field
and leaves it out. GitHub requires none of the fields.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * artifact_url

A string, or C<undef>. The URL where the artifact is stored, such as
C<https://reg.example.com/artifactory/bar/libfoo-1.2.3>.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the record was made.

=item * digest

A string. The artifact's digest, such as C<sha256:> followed by 64 hex
digits.

=item * id

An integer. The storage record's ID.

=item * name

A string. The name of the artifact, such as C<libfoo>.

=item * registry_url

A string. The base URL of the artifact registry, such as
C<https://reg.example.com/artifactory/>.

=item * repository

A string, or C<undef>. The repository's name within the registry, such
as C<bar>. This is not a GitHub repository.

=item * status

One of C<active>, C<eol>, or C<deleted>. The state of the artifact.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the record last changed.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for artifact metadata

L<https://docs.github.com/en/rest/orgs/artifact-metadata?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<orgs/create-artifact-storage-record> operation in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
