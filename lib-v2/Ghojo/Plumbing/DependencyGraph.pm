package Ghojo::Plumbing::DependencyGraph;
use v5.40;

my %Endpoints = (
	'dependency-graph/create-repository-snapshot' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/dependency-graph/snapshots',
		parameters  => [
			{ name => 'owner',     in => 'path', type => 'string',  required => true  },
			{ name => 'repo',      in => 'path', type => 'string',  required => true  },
			{ name => 'version',   in => 'body', type => 'integer', required => true  },
			{ name => 'job',       in => 'body', type => 'object',  required => true  },
			{ name => 'sha',       in => 'body', type => 'string',  required => true  },
			{ name => 'ref',       in => 'body', type => 'string',  required => true  },
			{ name => 'detector',  in => 'body', type => 'object',  required => true  },
			{ name => 'metadata',  in => 'body', type => 'object',  required => false },
			{ name => 'manifests', in => 'body', type => 'object',  required => false },
			{ name => 'scanned',   in => 'body', type => 'string',  required => true  },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::DependencySnapshotResult',
		scopes      => [ 'repo' ],
		summary     => 'Create a snapshot of dependencies for a repository',
		docs        => 'https://docs.github.com/rest/dependency-graph/dependency-submission?apiVersion=2026-03-10#create-a-snapshot-of-dependencies-for-a-repository',
		},
	'dependency-graph/diff-range' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/dependency-graph/compare/{basehead}',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string', required => true  },
			{ name => 'repo',     in => 'path',  type => 'string', required => true  },
			{ name => 'basehead', in => 'path',  type => 'string', required => true  },
			{ name => 'name',     in => 'query', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::DependencyDiff',
		scopes      => [],
		summary     => 'Get a diff of the dependencies between commits',
		docs        => 'https://docs.github.com/rest/dependency-graph/dependency-review?apiVersion=2026-03-10#get-a-diff-of-the-dependencies-between-commits',
		},
	'dependency-graph/export-sbom' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/dependency-graph/sbom',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Sbom',
		scopes      => [],
		summary     => 'Export a software bill of materials (SBOM) for a repository.',
		docs        => 'https://docs.github.com/rest/dependency-graph/sboms?apiVersion=2026-03-10#export-a-software-bill-of-materials-sbom-for-a-repository',
		},
	'dependency-graph/fetch-sbom-report' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/dependency-graph/sbom/fetch-report/{sbom_uuid}',
		stub        => true,
		parameters  => [
			{ name => 'owner',     in => 'path', type => 'string', required => true },
			{ name => 'repo',      in => 'path', type => 'string', required => true },
			{ name => 'sbom_uuid', in => 'path', type => 'string', required => true },
			],
		success     => [ 202, 302 ],
		pages       => false,
		list_key    => undef,
		media_types => { 202 => [], 302 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Fetch a software bill of materials (SBOM) for a repository.',
		docs        => 'https://docs.github.com/rest/dependency-graph/sboms?apiVersion=2026-03-10#fetch-a-software-bill-of-materials-sbom-for-a-repository',
		},
	'dependency-graph/generate-sbom-report' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/dependency-graph/sbom/generate-report',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Sbom::ReportRequest',
		scopes      => [],
		summary     => 'Request generation of a software bill of materials (SBOM) for a repository.',
		docs        => 'https://docs.github.com/rest/dependency-graph/sboms?apiVersion=2026-03-10#request-generation-of-a-software-bill-of-materials-sbom-for-a-repository',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::DependencyGraph - the dependency graph operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::DependencyGraph;

	my $endpoint = Ghojo::Plumbing::DependencyGraph->endpoints->{'dependency-graph/diff-range'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /repos/{owner}/{repo}/dependency-graph/compare/{basehead}

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<dependency-graph/>: the dependency changes between two commits, a
repository's software bill of materials (SBOM) in SPDX JSON format,
and snapshots of dependencies that a build submits for a repository.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</repos/{owner}/{repo}/dependency-graph/sbom>.

=item * parameters

An array reference of the operation's parameters. Each is a hash
reference with the parameter's C<name>, where it goes (C<in>), its
C<type>, and whether it is C<required>.

=item * success

An array reference of the HTTP statuses that mean the operation
worked.

=item * pages

True if the response is a list that comes in pages.

=item * list_key

For a list that GitHub wraps in an object, the key that holds the
list. Otherwise C<undef>.

=item * media_types

A hash reference whose keys are the HTTP statuses of a successful
response and whose values are array references of the media types a
response with that status can have. A status whose response has no
body has an empty array reference.

=item * returns

The L<Ghojo::Type> class of a successful response, C<boolean> for an
operation that answers yes or no with its status, or C<undef> for an
operation that sends no body.

=item * scopes

An array reference of the classic token scopes that every call needs.
When it lists several, the call needs every one of them.

=item * stub

True if Ghojo doesn't implement the operation yet. A stub has every
key a full entry has, and calling it returns a failure without sending
anything.

=item * summary

GitHub's one-line summary of the operation.

=item * docs

The URL of GitHub's documentation for the operation.

=back

=head2 Methods

=over 4

=item * endpoints

Returns the endpoint table, a hash reference of each C<operationId> to
its entry.

=cut

sub endpoints ( $class ) { \%Endpoints }

=back

=head2 Operations

=over 4

=item * dependency-graph/create-repository-snapshot

C<POST /repos/{owner}/{repo}/dependency-graph/snapshots>. Create a
snapshot of a repository's dependencies. It requires the snapshot's
C<version>, C<job> (a hash with C<id>, C<correlator> and an optional
C<html_url>), C<sha>, C<ref>, C<detector> (a hash with C<name>,
C<version> and C<url>), and C<scanned> time, and takes optional
C<metadata> and C<manifests>. The token user must have access to the
repository. A success is a 201 and holds a
L<Ghojo::Type::Repository::DependencySnapshotResult>, which says
whether GitHub updated the repository's dependencies.

L<https://docs.github.com/rest/dependency-graph/dependency-submission?apiVersion=2026-03-10#create-a-snapshot-of-dependencies-for-a-repository>

=item * dependency-graph/diff-range

C<GET /repos/{owner}/{repo}/dependency-graph/compare/{basehead}>. Get a
diff of the dependencies between two commits, from the changes to the
dependency manifests in those commits. It takes C<basehead>, the two
revisions as C<BASE...HEAD>, and an optional C<name>, the path of one
manifest file to limit the diff to. It returns a list of
L<Ghojo::Type::Repository::DependencyDiff>, one for each dependency
added or removed. Not implemented yet.

L<https://docs.github.com/rest/dependency-graph/dependency-review?apiVersion=2026-03-10#get-a-diff-of-the-dependencies-between-commits>

=item * dependency-graph/export-sbom

C<GET /repos/{owner}/{repo}/dependency-graph/sbom>. Export the
software bill of materials (SBOM) for a repository in SPDX JSON
format. It returns a L<Ghojo::Type::Repository::Sbom>. GitHub
has closed this operation down; use
C<dependency-graph/generate-sbom-report> and
C<dependency-graph/fetch-sbom-report> instead. Not implemented yet.

L<https://docs.github.com/rest/dependency-graph/sboms?apiVersion=2026-03-10#export-a-software-bill-of-materials-sbom-for-a-repository>

=item * dependency-graph/fetch-sbom-report

C<GET /repos/{owner}/{repo}/dependency-graph/sbom/fetch-report/{sbom_uuid}>.
Fetch a software bill of materials (SBOM) that
C<dependency-graph/generate-sbom-report> asked for. It takes the
C<sbom_uuid> of that request. When the SBOM is ready, GitHub redirects
to a temporary URL to download it in SPDX JSON format; while it is
still being made, GitHub answers 202. This response returns no message
body. GitHub keeps a report for up to a week. Not implemented yet.

L<https://docs.github.com/rest/dependency-graph/sboms?apiVersion=2026-03-10#fetch-a-software-bill-of-materials-sbom-for-a-repository>

=item * dependency-graph/generate-sbom-report

C<GET /repos/{owner}/{repo}/dependency-graph/sbom/generate-report>.
Ask GitHub to make a software bill of materials (SBOM) for a
repository in SPDX JSON format. It returns a
L<Ghojo::Type::Repository::Sbom::ReportRequest>, which has the
C<sbom_url> to check for the finished report. Not implemented yet.

L<https://docs.github.com/rest/dependency-graph/sboms?apiVersion=2026-03-10#request-generation-of-a-software-bill-of-materials-sbom-for-a-repository>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<dependency-graph> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
