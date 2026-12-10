package Ghojo::Type::Organization::ClusterDeploymentRecordsJob;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		errors
		job_id
		);
	}

sub _required ( $class ) { qw(job_id) }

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

Ghojo::Type::Organization::ClusterDeploymentRecordsJob - a background job that records the deployments in a cluster

=head1 SYNOPSIS

	use Ghojo::Type::Organization::ClusterDeploymentRecordsJob;

	my $job = Ghojo::Type::Organization::ClusterDeploymentRecordsJob->new( {
		job_id => 123,
		errors => [],
		} );

	say $job->job_id;  # 123

=head1 DESCRIPTION

This represents the background job that GitHub starts to record the
deployments of artifacts in one cluster of an organization. Creating
one with
C</orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs>
returns one of these. GitHub checks each deployment before it starts
the job, and lists the deployments it rejected in C<errors>.

It comes from these API schemas:

=over 4

=item * the 202 response of C<orgs/create-cluster-deployment-records-job>, which has no schema name

=back

=over 4

=item * new( HASH_REF )

Create a new cluster deployment records job from HASH_REF, a job as
GitHub sends it. It warns about each key that is not a job field and
leaves it out. If HASH_REF does not have C<job_id>, it warns and
returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * errors

An array reference of hash references, one for each deployment that
GitHub rejected when it checked the request.

=item * job_id

An integer. The ID of the job.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for artifact metadata

L<https://docs.github.com/en/rest/orgs/artifact-metadata?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<orgs/create-cluster-deployment-records-job> response in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
