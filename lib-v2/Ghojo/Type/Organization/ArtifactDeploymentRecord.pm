package Ghojo::Type::Organization::ArtifactDeploymentRecord;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		attestation_id
		cluster
		created_at
		deployment_name
		digest
		id
		logical_environment
		physical_environment
		runtime_risks
		tags
		updated_at
		);
	}

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::ArtifactDeploymentRecord - a record of where an artifact is deployed

=head1 SYNOPSIS

	use Ghojo::Type::Organization::ArtifactDeploymentRecord;

	my $record = Ghojo::Type::Organization::ArtifactDeploymentRecord->new( {
		id                  => 123,
		digest              => 'sha256:1bb1e949e55dcefc6353e7b36c8897d2a107d8e8dca49d4e3c0ea8493fc0bc72',
		logical_environment => 'prod',
		deployment_name     => 'prod-deployment',
		} );

	say $record->deployment_name;      # prod-deployment
	say $record->logical_environment;  # prod

=head1 DESCRIPTION

This represents a deployment record in an organization's artifact
metadata: one artifact, named by its digest, deployed to an
environment. Creating a record with
C</orgs/{org}/artifacts/metadata/deployment-record>, setting the
records of a cluster with
C</orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}>,
and listing the records of an artifact with
C</orgs/{org}/artifacts/{subject_digest}/metadata/deployment-records>
return these.

It comes from these API schemas:

=over 4

=item * C<artifact-deployment-record>

=back

=over 4

=item * new( HASH_REF )

Create a new deployment record from HASH_REF, a deployment record as
GitHub sends it. It warns about each key that is not a deployment
record field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * attestation_id

An integer, or C<undef>. The ID of the provenance attestation for the
deployment.

=item * cluster

A string. The cluster the artifact is deployed to, such as C<moda-1>.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the record was created.

=item * deployment_name

A string. The name of the deployment, such as C<prod-deployment>.

=item * digest

A string. The digest of the artifact, such as C<sha256:1bb1e9...>.

=item * id

An integer. The ID of the deployment record.

=item * logical_environment

A string. The stage of the deployment, such as C<prod> or C<staging>.

=item * physical_environment

A string. Where the deployment runs, such as a region like
C<pacific-east>.

=item * runtime_risks

An array reference of up to four strings, each one of
C<critical-resource>, C<internet-exposed>, C<lateral-movement>, or
C<sensitive-data>. The runtime risks of the deployment.

=item * tags

A hash reference of string keys and string values. Custom metadata for
the deployment, such as C<< { data => 'sensitive' } >>.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the record was last changed.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for artifact metadata

L<https://docs.github.com/en/rest/orgs/artifact-metadata?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<artifact-deployment-record> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
