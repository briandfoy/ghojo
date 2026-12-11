package Ghojo::Plumbing::Packages;
use v5.40;

my %Endpoints = (
	'packages/delete-package-for-authenticated-user' => {
		method      => 'DELETE',
		path        => '/user/packages/{package_type}/{package_name}',
		parameters  => [
			{ name => 'package_type', in => 'path', type => 'string', required => true },
			{ name => 'package_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'read:packages', 'delete:packages' ],
		summary     => 'Delete a package for the authenticated user',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#delete-a-package-for-the-authenticated-user',
		},
	'packages/delete-package-for-org' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/packages/{package_type}/{package_name}',
		parameters  => [
			{ name => 'org',          in => 'path', type => 'string', required => true },
			{ name => 'package_type', in => 'path', type => 'string', required => true },
			{ name => 'package_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'read:packages', 'delete:packages' ],
		summary     => 'Delete a package for an organization',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#delete-a-package-for-an-organization',
		},
	'packages/delete-package-for-user' => {
		method      => 'DELETE',
		path        => '/users/{username}/packages/{package_type}/{package_name}',
		parameters  => [
			{ name => 'username',     in => 'path', type => 'string', required => true },
			{ name => 'package_type', in => 'path', type => 'string', required => true },
			{ name => 'package_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'read:packages', 'delete:packages' ],
		summary     => 'Delete a package for a user',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#delete-a-package-for-a-user',
		},
	'packages/delete-package-version-for-authenticated-user' => {
		method      => 'DELETE',
		path        => '/user/packages/{package_type}/{package_name}/versions/{package_version_id}',
		parameters  => [
			{ name => 'package_type',       in => 'path', type => 'string',  required => true },
			{ name => 'package_name',       in => 'path', type => 'string',  required => true },
			{ name => 'package_version_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'read:packages', 'delete:packages' ],
		summary     => 'Delete a package version for the authenticated user',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#delete-a-package-version-for-the-authenticated-user',
		},
	'packages/delete-package-version-for-org' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}',
		parameters  => [
			{ name => 'org',                in => 'path', type => 'string',  required => true },
			{ name => 'package_type',       in => 'path', type => 'string',  required => true },
			{ name => 'package_name',       in => 'path', type => 'string',  required => true },
			{ name => 'package_version_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'read:packages', 'delete:packages' ],
		summary     => 'Delete package version for an organization',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#delete-package-version-for-an-organization',
		},
	'packages/delete-package-version-for-user' => {
		method      => 'DELETE',
		path        => '/users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}',
		parameters  => [
			{ name => 'username',           in => 'path', type => 'string',  required => true },
			{ name => 'package_type',       in => 'path', type => 'string',  required => true },
			{ name => 'package_name',       in => 'path', type => 'string',  required => true },
			{ name => 'package_version_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'read:packages', 'delete:packages' ],
		summary     => 'Delete package version for a user',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#delete-package-version-for-a-user',
		},
	'packages/get-all-package-versions-for-package-owned-by-authenticated-user' => {
		method      => 'GET',
		path        => '/user/packages/{package_type}/{package_name}/versions',
		stub        => true,
		parameters  => [
			{ name => 'package_type', in => 'path',  type => 'string',  required => true  },
			{ name => 'package_name', in => 'path',  type => 'string',  required => true  },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			{ name => 'state',        in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Package::Version',
		scopes      => [ 'read:packages' ],
		summary     => 'List package versions for a package owned by the authenticated user',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#list-package-versions-for-a-package-owned-by-the-authenticated-user',
		},
	'packages/get-all-package-versions-for-package-owned-by-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/packages/{package_type}/{package_name}/versions',
		stub        => true,
		parameters  => [
			{ name => 'org',          in => 'path',  type => 'string',  required => true  },
			{ name => 'package_type', in => 'path',  type => 'string',  required => true  },
			{ name => 'package_name', in => 'path',  type => 'string',  required => true  },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			{ name => 'state',        in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Package::Version',
		scopes      => [ 'read:packages' ],
		summary     => 'List package versions for a package owned by an organization',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#list-package-versions-for-a-package-owned-by-an-organization',
		},
	'packages/get-all-package-versions-for-package-owned-by-user' => {
		method      => 'GET',
		path        => '/users/{username}/packages/{package_type}/{package_name}/versions',
		stub        => true,
		parameters  => [
			{ name => 'username',     in => 'path', type => 'string', required => true },
			{ name => 'package_type', in => 'path', type => 'string', required => true },
			{ name => 'package_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Package::Version',
		scopes      => [ 'read:packages' ],
		summary     => 'List package versions for a package owned by a user',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#list-package-versions-for-a-package-owned-by-a-user',
		},
	'packages/get-package-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/packages/{package_type}/{package_name}',
		stub        => true,
		parameters  => [
			{ name => 'package_type', in => 'path', type => 'string', required => true },
			{ name => 'package_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Package',
		scopes      => [ 'read:packages' ],
		summary     => 'Get a package for the authenticated user',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-a-package-for-the-authenticated-user',
		},
	'packages/get-package-for-organization' => {
		method      => 'GET',
		path        => '/orgs/{org}/packages/{package_type}/{package_name}',
		stub        => true,
		parameters  => [
			{ name => 'org',          in => 'path', type => 'string', required => true },
			{ name => 'package_type', in => 'path', type => 'string', required => true },
			{ name => 'package_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Package',
		scopes      => [ 'read:packages' ],
		summary     => 'Get a package for an organization',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-a-package-for-an-organization',
		},
	'packages/get-package-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/packages/{package_type}/{package_name}',
		stub        => true,
		parameters  => [
			{ name => 'username',     in => 'path', type => 'string', required => true },
			{ name => 'package_type', in => 'path', type => 'string', required => true },
			{ name => 'package_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Package',
		scopes      => [ 'read:packages' ],
		summary     => 'Get a package for a user',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-a-package-for-a-user',
		},
	'packages/get-package-version-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/packages/{package_type}/{package_name}/versions/{package_version_id}',
		stub        => true,
		parameters  => [
			{ name => 'package_type',       in => 'path', type => 'string',  required => true },
			{ name => 'package_name',       in => 'path', type => 'string',  required => true },
			{ name => 'package_version_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Package::Version',
		scopes      => [ 'read:packages' ],
		summary     => 'Get a package version for the authenticated user',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-a-package-version-for-the-authenticated-user',
		},
	'packages/get-package-version-for-organization' => {
		method      => 'GET',
		path        => '/orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',                in => 'path', type => 'string',  required => true },
			{ name => 'package_type',       in => 'path', type => 'string',  required => true },
			{ name => 'package_name',       in => 'path', type => 'string',  required => true },
			{ name => 'package_version_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Package::Version',
		scopes      => [ 'read:packages' ],
		summary     => 'Get a package version for an organization',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-a-package-version-for-an-organization',
		},
	'packages/get-package-version-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}',
		stub        => true,
		parameters  => [
			{ name => 'username',           in => 'path', type => 'string',  required => true },
			{ name => 'package_type',       in => 'path', type => 'string',  required => true },
			{ name => 'package_name',       in => 'path', type => 'string',  required => true },
			{ name => 'package_version_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Package::Version',
		scopes      => [ 'read:packages' ],
		summary     => 'Get a package version for a user',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-a-package-version-for-a-user',
		},
	'packages/list-docker-migration-conflicting-packages-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/docker/conflicts',
		stub        => true,
		parameters  => [],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Package',
		scopes      => [ 'read:packages' ],
		summary     => 'Get list of conflicting packages during Docker migration for authenticated-user',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-list-of-conflicting-packages-during-docker-migration-for-authenticated-user',
		},
	'packages/list-docker-migration-conflicting-packages-for-organization' => {
		method      => 'GET',
		path        => '/orgs/{org}/docker/conflicts',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Package',
		scopes      => [ 'read:packages' ],
		summary     => 'Get list of conflicting packages during Docker migration for organization',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-list-of-conflicting-packages-during-docker-migration-for-organization',
		},
	'packages/list-docker-migration-conflicting-packages-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/docker/conflicts',
		stub        => true,
		parameters  => [
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Package',
		scopes      => [ 'read:packages' ],
		summary     => 'Get list of conflicting packages during Docker migration for user',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-list-of-conflicting-packages-during-docker-migration-for-user',
		},
	'packages/list-packages-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/packages',
		stub        => true,
		parameters  => [
			{ name => 'package_type', in => 'query', type => 'string',  required => true  },
			{ name => 'visibility',   in => 'query', type => 'string',  required => false },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Package',
		scopes      => [ 'read:packages' ],
		summary     => 'List packages for the authenticated user\'s namespace',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#list-packages-for-the-authenticated-users-namespace',
		},
	'packages/list-packages-for-organization' => {
		method      => 'GET',
		path        => '/orgs/{org}/packages',
		stub        => true,
		parameters  => [
			{ name => 'org',          in => 'path',  type => 'string',  required => true  },
			{ name => 'package_type', in => 'query', type => 'string',  required => true  },
			{ name => 'visibility',   in => 'query', type => 'string',  required => false },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Package',
		scopes      => [ 'read:packages' ],
		summary     => 'List packages for an organization',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#list-packages-for-an-organization',
		},
	'packages/list-packages-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/packages',
		stub        => true,
		parameters  => [
			{ name => 'username',     in => 'path',  type => 'string',  required => true  },
			{ name => 'package_type', in => 'query', type => 'string',  required => true  },
			{ name => 'visibility',   in => 'query', type => 'string',  required => false },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Package',
		scopes      => [ 'read:packages' ],
		summary     => 'List packages for a user',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#list-packages-for-a-user',
		},
	'packages/restore-package-for-authenticated-user' => {
		method      => 'POST',
		path        => '/user/packages/{package_type}/{package_name}/restore',
		parameters  => [
			{ name => 'package_type', in => 'path',  type => 'string', required => true  },
			{ name => 'package_name', in => 'path',  type => 'string', required => true  },
			{ name => 'token',        in => 'query', type => 'string', required => false },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'read:packages', 'write:packages' ],
		summary     => 'Restore a package for the authenticated user',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#restore-a-package-for-the-authenticated-user',
		},
	'packages/restore-package-for-org' => {
		method      => 'POST',
		path        => '/orgs/{org}/packages/{package_type}/{package_name}/restore',
		parameters  => [
			{ name => 'org',          in => 'path',  type => 'string', required => true  },
			{ name => 'package_type', in => 'path',  type => 'string', required => true  },
			{ name => 'package_name', in => 'path',  type => 'string', required => true  },
			{ name => 'token',        in => 'query', type => 'string', required => false },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'read:packages', 'write:packages' ],
		summary     => 'Restore a package for an organization',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#restore-a-package-for-an-organization',
		},
	'packages/restore-package-for-user' => {
		method      => 'POST',
		path        => '/users/{username}/packages/{package_type}/{package_name}/restore',
		parameters  => [
			{ name => 'username',     in => 'path',  type => 'string', required => true  },
			{ name => 'package_type', in => 'path',  type => 'string', required => true  },
			{ name => 'package_name', in => 'path',  type => 'string', required => true  },
			{ name => 'token',        in => 'query', type => 'string', required => false },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'read:packages', 'write:packages' ],
		summary     => 'Restore a package for a user',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#restore-a-package-for-a-user',
		},
	'packages/restore-package-version-for-authenticated-user' => {
		method      => 'POST',
		path        => '/user/packages/{package_type}/{package_name}/versions/{package_version_id}/restore',
		parameters  => [
			{ name => 'package_type',       in => 'path', type => 'string',  required => true },
			{ name => 'package_name',       in => 'path', type => 'string',  required => true },
			{ name => 'package_version_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'read:packages', 'write:packages' ],
		summary     => 'Restore a package version for the authenticated user',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#restore-a-package-version-for-the-authenticated-user',
		},
	'packages/restore-package-version-for-org' => {
		method      => 'POST',
		path        => '/orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}/restore',
		parameters  => [
			{ name => 'org',                in => 'path', type => 'string',  required => true },
			{ name => 'package_type',       in => 'path', type => 'string',  required => true },
			{ name => 'package_name',       in => 'path', type => 'string',  required => true },
			{ name => 'package_version_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'read:packages', 'write:packages' ],
		summary     => 'Restore package version for an organization',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#restore-package-version-for-an-organization',
		},
	'packages/restore-package-version-for-user' => {
		method      => 'POST',
		path        => '/users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}/restore',
		parameters  => [
			{ name => 'username',           in => 'path', type => 'string',  required => true },
			{ name => 'package_type',       in => 'path', type => 'string',  required => true },
			{ name => 'package_name',       in => 'path', type => 'string',  required => true },
			{ name => 'package_version_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'read:packages', 'write:packages' ],
		summary     => 'Restore package version for a user',
		docs        => 'https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#restore-package-version-for-a-user',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Packages - the packages operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Packages;

	my $endpoint = Ghojo::Plumbing::Packages->endpoints->{'packages/list-packages-for-user'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /users/{username}/packages

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<packages/>: packages in GitHub Packages and their versions, owned by
an organization, by a user, or by the token user. It covers listing,
getting, deleting and restoring packages and package versions, and
listing the packages that conflicted during the Docker migration.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</orgs/{org}/packages/{package_type}/{package_name}>.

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

An array reference of the classic token scopes that every call of the
operation needs. The call needs all of them, not just one.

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

=item * packages/delete-package-for-authenticated-user

C<DELETE /user/packages/{package_type}/{package_name}>. Delete one of
the token user's packages. GitHub won't delete a public package that
has a version with more than 5,000 downloads. It requires
C<package_type> and C<package_name>. A success holds nothing.
This response returns no message body.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#delete-a-package-for-the-authenticated-user>

=item * packages/delete-package-for-org

C<DELETE /orgs/{org}/packages/{package_type}/{package_name}>. Delete a
whole package in an organization. GitHub won't delete a public package
that has a version with more than 5,000 downloads. It requires C<org>,
C<package_type> and C<package_name>. A success holds nothing.
This response returns no message body.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#delete-a-package-for-an-organization>

=item * packages/delete-package-for-user

C<DELETE /users/{username}/packages/{package_type}/{package_name}>.
Delete a whole package of a user. GitHub won't delete a public package
that has a version with more than 5,000 downloads. It requires
C<username>, C<package_type> and C<package_name>. A success holds
nothing.
This response returns no message body.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#delete-a-package-for-a-user>

=item * packages/delete-package-version-for-authenticated-user

C<DELETE /user/packages/{package_type}/{package_name}/versions/{package_version_id}>.
Delete a version of one of the token user's packages. GitHub won't
delete a version of a public package that has more than 5,000
downloads. It requires C<package_type>, C<package_name> and
C<package_version_id>. A success holds nothing.
This response returns no message body.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#delete-a-package-version-for-the-authenticated-user>

=item * packages/delete-package-version-for-org

C<DELETE /orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}>.
Delete a package version in an organization. GitHub won't delete a
version of a public package that has more than 5,000 downloads. It
requires C<org>, C<package_type>, C<package_name> and
C<package_version_id>. A success holds nothing.
This response returns no message body.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#delete-package-version-for-an-organization>

=item * packages/delete-package-version-for-user

C<DELETE /users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}>.
Delete a version of a user's package. GitHub won't delete a version of
a public package that has more than 5,000 downloads. It requires
C<username>, C<package_type>, C<package_name> and
C<package_version_id>. A success holds nothing.
This response returns no message body.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#delete-package-version-for-a-user>

=item * packages/get-all-package-versions-for-package-owned-by-authenticated-user

C<GET /user/packages/{package_type}/{package_name}/versions>. List the
versions of one of the token user's packages, optionally only those in
C<state> (C<active> or C<deleted>). It returns a paged list of
L<Ghojo::Type::Package::Version>. Not implemented yet.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#list-package-versions-for-a-package-owned-by-the-authenticated-user>

=item * packages/get-all-package-versions-for-package-owned-by-org

C<GET /orgs/{org}/packages/{package_type}/{package_name}/versions>.
List the versions of a package in an organization, optionally only
those in C<state> (C<active> or C<deleted>). It returns a paged list of
L<Ghojo::Type::Package::Version>. Not implemented yet.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#list-package-versions-for-a-package-owned-by-an-organization>

=item * packages/get-all-package-versions-for-package-owned-by-user

C<GET /users/{username}/packages/{package_type}/{package_name}/versions>.
List the versions of a user's public package. It returns a list of
L<Ghojo::Type::Package::Version>. Not implemented yet.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#list-package-versions-for-a-package-owned-by-a-user>

=item * packages/get-package-for-authenticated-user

C<GET /user/packages/{package_type}/{package_name}>. Get one of the
token user's packages. It returns a L<Ghojo::Type::Package>. Not
implemented yet.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-a-package-for-the-authenticated-user>

=item * packages/get-package-for-organization

C<GET /orgs/{org}/packages/{package_type}/{package_name}>. Get a
package in an organization. It returns a L<Ghojo::Type::Package>. Not
implemented yet.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-a-package-for-an-organization>

=item * packages/get-package-for-user

C<GET /users/{username}/packages/{package_type}/{package_name}>. Get a
user's public package. It returns a L<Ghojo::Type::Package>. Not
implemented yet.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-a-package-for-a-user>

=item * packages/get-package-version-for-authenticated-user

C<GET /user/packages/{package_type}/{package_name}/versions/{package_version_id}>.
Get a version of one of the token user's packages. It returns a
L<Ghojo::Type::Package::Version>. Not implemented yet.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-a-package-version-for-the-authenticated-user>

=item * packages/get-package-version-for-organization

C<GET /orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}>.
Get a package version in an organization. It returns a
L<Ghojo::Type::Package::Version>. Not implemented yet.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-a-package-version-for-an-organization>

=item * packages/get-package-version-for-user

C<GET /users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}>.
Get a version of a user's public package. It returns a
L<Ghojo::Type::Package::Version>. Not implemented yet.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-a-package-version-for-a-user>

=item * packages/list-docker-migration-conflicting-packages-for-authenticated-user

C<GET /user/docker/conflicts>. Get the token user's packages that had a
conflict during the Docker migration. It returns a list of
L<Ghojo::Type::Package>. Not implemented yet.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-list-of-conflicting-packages-during-docker-migration-for-authenticated-user>

=item * packages/list-docker-migration-conflicting-packages-for-organization

C<GET /orgs/{org}/docker/conflicts>. Get the packages in the
organization C<org> that the token user can read and that had a
conflict during the Docker migration. It returns a list of
L<Ghojo::Type::Package>. Not implemented yet.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-list-of-conflicting-packages-during-docker-migration-for-organization>

=item * packages/list-docker-migration-conflicting-packages-for-user

C<GET /users/{username}/docker/conflicts>. Get the packages of the user
C<username> that the token user can see and that had a conflict during
the Docker migration. It returns a list of L<Ghojo::Type::Package>. Not
implemented yet.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-list-of-conflicting-packages-during-docker-migration-for-user>

=item * packages/list-packages-for-authenticated-user

C<GET /user/packages>. List the token user's packages of type
C<package_type>, optionally only those with C<visibility> (C<public>,
C<private> or C<internal>). It returns a paged list of
L<Ghojo::Type::Package>. Not implemented yet.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#list-packages-for-the-authenticated-users-namespace>

=item * packages/list-packages-for-organization

C<GET /orgs/{org}/packages>. List the packages of type C<package_type>
in the organization C<org> that the token user can read, optionally
only those with C<visibility> (C<public>, C<private> or C<internal>).
It returns a paged list of L<Ghojo::Type::Package>. Not implemented
yet.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#list-packages-for-an-organization>

=item * packages/list-packages-for-user

C<GET /users/{username}/packages>. List the packages of type
C<package_type> of the user C<username> that the token user can see,
optionally only those with C<visibility> (C<public>, C<private> or
C<internal>). It returns a paged list of L<Ghojo::Type::Package>. Not
implemented yet.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#list-packages-for-a-user>

=item * packages/restore-package-for-authenticated-user

C<POST /user/packages/{package_type}/{package_name}/restore>. Restore
one of the token user's packages that was deleted in the last 30 days.
It requires C<package_type> and C<package_name>, and takes an optional
package C<token>. A success holds nothing.
This response returns no message body.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#restore-a-package-for-the-authenticated-user>

=item * packages/restore-package-for-org

C<POST /orgs/{org}/packages/{package_type}/{package_name}/restore>.
Restore a package in an organization that was deleted in the last 30
days. It requires C<org>, C<package_type> and C<package_name>, and
takes an optional package C<token>. A success holds nothing.
This response returns no message body.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#restore-a-package-for-an-organization>

=item * packages/restore-package-for-user

C<POST /users/{username}/packages/{package_type}/{package_name}/restore>.
Restore a package of a user that was deleted in the last 30 days. It
requires C<username>, C<package_type> and C<package_name>, and takes an
optional package C<token>. A success holds nothing.
This response returns no message body.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#restore-a-package-for-a-user>

=item * packages/restore-package-version-for-authenticated-user

C<POST /user/packages/{package_type}/{package_name}/versions/{package_version_id}/restore>.
Restore a version of one of the token user's packages that was deleted
in the last 30 days. It requires C<package_type>, C<package_name> and
C<package_version_id>. A success holds nothing.
This response returns no message body.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#restore-a-package-version-for-the-authenticated-user>

=item * packages/restore-package-version-for-org

C<POST /orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}/restore>.
Restore a package version in an organization that was deleted in the
last 30 days. It requires C<org>, C<package_type>, C<package_name> and
C<package_version_id>. A success holds nothing.
This response returns no message body.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#restore-package-version-for-an-organization>

=item * packages/restore-package-version-for-user

C<POST /users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}/restore>.
Restore a version of a user's package that was deleted in the last 30
days. It requires C<username>, C<package_type>, C<package_name> and
C<package_version_id>. A success holds nothing.
This response returns no message body.

L<https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#restore-package-version-for-a-user>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<packages> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
