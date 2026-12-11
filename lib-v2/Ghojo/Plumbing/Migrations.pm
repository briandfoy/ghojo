package Ghojo::Plumbing::Migrations;
use v5.40;

my %Endpoints = (
	'migrations/cancel-import' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/import',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Cancel an import',
		docs        => 'https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#cancel-an-import',
		},
	'migrations/delete-archive-for-authenticated-user' => {
		method      => 'DELETE',
		path        => '/user/migrations/{migration_id}/archive',
		parameters  => [
			{ name => 'migration_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a user migration archive',
		docs        => 'https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#delete-a-user-migration-archive',
		},
	'migrations/delete-archive-for-org' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/migrations/{migration_id}/archive',
		parameters  => [
			{ name => 'org',          in => 'path', type => 'string',  required => true },
			{ name => 'migration_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete an organization migration archive',
		docs        => 'https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#delete-an-organization-migration-archive',
		},
	'migrations/download-archive-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/migrations/{migration_id}/archive',
		stub        => true,
		parameters  => [
			{ name => 'org',          in => 'path', type => 'string',  required => true },
			{ name => 'migration_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 302 ],
		pages       => false,
		list_key    => undef,
		media_types => { 302 => [] },
		returns     => 'Ghojo::Type::Download',
		scopes      => [],
		summary     => 'Download an organization migration archive',
		docs        => 'https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#download-an-organization-migration-archive',
		},
	'migrations/get-archive-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/migrations/{migration_id}/archive',
		stub        => true,
		parameters  => [
			{ name => 'migration_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 302, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 302 => [], 304 => [] },
		returns     => 'Ghojo::Type::Download',
		scopes      => [],
		summary     => 'Download a user migration archive',
		docs        => 'https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#download-a-user-migration-archive',
		},
	'migrations/get-commit-authors' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/import/authors',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',  in => 'path',  type => 'string',  required => true  },
			{ name => 'since', in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Import::Author',
		scopes      => [],
		summary     => 'Get commit authors',
		docs        => 'https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#get-commit-authors',
		},
	'migrations/get-import-status' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/import',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Import',
		scopes      => [],
		summary     => 'Get an import status',
		docs        => 'https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#get-an-import-status',
		},
	'migrations/get-large-files' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/import/large_files',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Import::LargeFile',
		scopes      => [],
		summary     => 'Get large files',
		docs        => 'https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#get-large-files',
		},
	'migrations/get-status-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/migrations/{migration_id}',
		stub        => true,
		parameters  => [
			{ name => 'migration_id', in => 'path',  type => 'integer', required => true  },
			{ name => 'exclude',      in => 'query', type => 'array',   required => false },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Migration',
		scopes      => [],
		summary     => 'Get a user migration status',
		docs        => 'https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#get-a-user-migration-status',
		},
	'migrations/get-status-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/migrations/{migration_id}',
		stub        => true,
		parameters  => [
			{ name => 'org',          in => 'path',  type => 'string',  required => true  },
			{ name => 'migration_id', in => 'path',  type => 'integer', required => true  },
			{ name => 'exclude',      in => 'query', type => 'array',   required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Migration',
		scopes      => [],
		summary     => 'Get an organization migration status',
		docs        => 'https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#get-an-organization-migration-status',
		},
	'migrations/list-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/migrations',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Migration',
		scopes      => [],
		summary     => 'List user migrations',
		docs        => 'https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#list-user-migrations',
		},
	'migrations/list-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/migrations',
		stub        => true,
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			{ name => 'exclude',  in => 'query', type => 'array',   required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Migration',
		scopes      => [],
		summary     => 'List organization migrations',
		docs        => 'https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#list-organization-migrations',
		},
	'migrations/list-repos-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/migrations/{migration_id}/repositories',
		stub        => true,
		parameters  => [
			{ name => 'migration_id', in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'List repositories for a user migration',
		docs        => 'https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#list-repositories-for-a-user-migration',
		},
	'migrations/list-repos-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/migrations/{migration_id}/repositories',
		stub        => true,
		parameters  => [
			{ name => 'org',          in => 'path',  type => 'string',  required => true  },
			{ name => 'migration_id', in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'List repositories in an organization migration',
		docs        => 'https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#list-repositories-in-an-organization-migration',
		},
	'migrations/map-commit-author' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/import/authors/{author_id}',
		parameters  => [
			{ name => 'owner',     in => 'path', type => 'string',  required => true  },
			{ name => 'repo',      in => 'path', type => 'string',  required => true  },
			{ name => 'author_id', in => 'path', type => 'integer', required => true  },
			{ name => 'email',     in => 'body', type => 'string',  required => false },
			{ name => 'name',      in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Import::Author',
		scopes      => [],
		summary     => 'Map a commit author',
		docs        => 'https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#map-a-commit-author',
		},
	'migrations/set-lfs-preference' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/import/lfs',
		parameters  => [
			{ name => 'owner',   in => 'path', type => 'string', required => true },
			{ name => 'repo',    in => 'path', type => 'string', required => true },
			{ name => 'use_lfs', in => 'body', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Import',
		scopes      => [],
		summary     => 'Update Git LFS preference',
		docs        => 'https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#update-git-lfs-preference',
		},
	'migrations/start-for-authenticated-user' => {
		method      => 'POST',
		path        => '/user/migrations',
		parameters  => [
			{ name => 'lock_repositories',      in => 'body', type => 'boolean', required => false },
			{ name => 'exclude_metadata',       in => 'body', type => 'boolean', required => false },
			{ name => 'exclude_git_data',       in => 'body', type => 'boolean', required => false },
			{ name => 'exclude_attachments',    in => 'body', type => 'boolean', required => false },
			{ name => 'exclude_releases',       in => 'body', type => 'boolean', required => false },
			{ name => 'exclude_owner_projects', in => 'body', type => 'boolean', required => false },
			{ name => 'org_metadata_only',      in => 'body', type => 'boolean', required => false },
			{ name => 'exclude',                in => 'body', type => 'array',   required => false },
			{ name => 'repositories',           in => 'body', type => 'array',   required => true  },
			],
		success     => [ 201, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Migration',
		scopes      => [],
		summary     => 'Start a user migration',
		docs        => 'https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#start-a-user-migration',
		},
	'migrations/start-for-org' => {
		method      => 'POST',
		path        => '/orgs/{org}/migrations',
		parameters  => [
			{ name => 'org',                    in => 'path', type => 'string',  required => true  },
			{ name => 'repositories',           in => 'body', type => 'array',   required => true  },
			{ name => 'lock_repositories',      in => 'body', type => 'boolean', required => false },
			{ name => 'exclude_metadata',       in => 'body', type => 'boolean', required => false },
			{ name => 'exclude_git_data',       in => 'body', type => 'boolean', required => false },
			{ name => 'exclude_attachments',    in => 'body', type => 'boolean', required => false },
			{ name => 'exclude_releases',       in => 'body', type => 'boolean', required => false },
			{ name => 'exclude_owner_projects', in => 'body', type => 'boolean', required => false },
			{ name => 'org_metadata_only',      in => 'body', type => 'boolean', required => false },
			{ name => 'exclude',                in => 'body', type => 'array',   required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Migration',
		scopes      => [],
		summary     => 'Start an organization migration',
		docs        => 'https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#start-an-organization-migration',
		},
	'migrations/start-import' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/import',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string', required => true  },
			{ name => 'repo',         in => 'path', type => 'string', required => true  },
			{ name => 'vcs_url',      in => 'body', type => 'string', required => true  },
			{ name => 'vcs',          in => 'body', type => 'string', required => false },
			{ name => 'vcs_username', in => 'body', type => 'string', required => false },
			{ name => 'vcs_password', in => 'body', type => 'string', required => false },
			{ name => 'tfvc_project', in => 'body', type => 'string', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Import',
		scopes      => [],
		summary     => 'Start an import',
		docs        => 'https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#start-an-import',
		},
	'migrations/unlock-repo-for-authenticated-user' => {
		method      => 'DELETE',
		path        => '/user/migrations/{migration_id}/repos/{repo_name}/lock',
		parameters  => [
			{ name => 'migration_id', in => 'path', type => 'integer', required => true },
			{ name => 'repo_name',    in => 'path', type => 'string',  required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Unlock a user repository',
		docs        => 'https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#unlock-a-user-repository',
		},
	'migrations/unlock-repo-for-org' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/migrations/{migration_id}/repos/{repo_name}/lock',
		parameters  => [
			{ name => 'org',          in => 'path', type => 'string',  required => true },
			{ name => 'migration_id', in => 'path', type => 'integer', required => true },
			{ name => 'repo_name',    in => 'path', type => 'string',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Unlock an organization repository',
		docs        => 'https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#unlock-an-organization-repository',
		},
	'migrations/update-import' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/import',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string', required => true  },
			{ name => 'repo',         in => 'path', type => 'string', required => true  },
			{ name => 'vcs_username', in => 'body', type => 'string', required => false },
			{ name => 'vcs_password', in => 'body', type => 'string', required => false },
			{ name => 'vcs',          in => 'body', type => 'string', required => false },
			{ name => 'tfvc_project', in => 'body', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Import',
		scopes      => [],
		summary     => 'Update an import',
		docs        => 'https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#update-an-import',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Migrations - the migration and source import operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Migrations;

	my $endpoint = Ghojo::Plumbing::Migrations->endpoints->{'migrations/list-for-org'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /orgs/{org}/migrations

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<migrations/>: exporting an organization's or the token user's
repositories into a migration archive, downloading and deleting that
archive, and unlocking the repositories afterward. It also has the
source import operations, which brought a repository from another
version control system into GitHub; GitHub has deprecated and shut
those down.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</orgs/{org}/migrations>.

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

=item * migrations/cancel-import

C<DELETE /repos/{owner}/{repo}/import>. Cancel a source import into the
repository. C<owner> and C<repo> are required. This response returns
no message body. GitHub has deprecated this operation and no longer
answers it.

L<https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#cancel-an-import>

=item * migrations/delete-archive-for-authenticated-user

C<DELETE /user/migrations/{migration_id}/archive>. Delete the archive
of one of the token user's migrations before GitHub deletes it on its
own after seven days. C<migration_id> is required. The migration itself
stays listed. This response returns no message body. A success may
also be a C<304 Not Modified>, with no body.

L<https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#delete-a-user-migration-archive>

=item * migrations/delete-archive-for-org

C<DELETE /orgs/{org}/migrations/{migration_id}/archive>. Delete an
organization migration archive before GitHub deletes it on its own
after seven days. C<org> and C<migration_id> are required. This
response returns no message body.

L<https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#delete-an-organization-migration-archive>

=item * migrations/download-archive-for-org

C<GET /orgs/{org}/migrations/{migration_id}/archive>. Download an
organization migration archive. GitHub answers with the URL of the
archive, and Ghojo fetches the archive from it. It returns a
L<Ghojo::Type::Download>. Not implemented yet.

L<https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#download-an-organization-migration-archive>

=item * migrations/get-archive-for-authenticated-user

C<GET /user/migrations/{migration_id}/archive>. Download the archive
of one of the token user's migrations, a C<tar.gz> file. GitHub
answers with the URL of the archive, and Ghojo fetches the archive
from it. It returns a L<Ghojo::Type::Download>, or nothing when GitHub
answers that the archive hasn't changed. Not implemented yet.

L<https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#download-a-user-migration-archive>

=item * migrations/get-commit-authors

C<GET /repos/{owner}/{repo}/import/authors>. Get the commit authors a
source import found, optionally only those whose ID is greater than
C<since>. It returns a list of
L<Ghojo::Type::Repository::Import::Author>. GitHub has deprecated this
operation and no longer answers it. Not implemented yet.

L<https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#get-commit-authors>

=item * migrations/get-import-status

C<GET /repos/{owner}/{repo}/import>. Get the status of a source import
into the repository. It returns a L<Ghojo::Type::Repository::Import>.
GitHub has deprecated this operation and no longer answers it. Not
implemented yet.

L<https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#get-an-import-status>

=item * migrations/get-large-files

C<GET /repos/{owner}/{repo}/import/large_files>. Get the files larger
than 100MB that a source import found. It returns a list of
L<Ghojo::Type::Repository::Import::LargeFile>. GitHub has deprecated
this operation and no longer answers it. Not implemented yet.

L<https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#get-large-files>

=item * migrations/get-status-for-authenticated-user

C<GET /user/migrations/{migration_id}>. Get the status of one of the
token user's migrations, with an optional C<exclude>. It returns a
L<Ghojo::Type::Migration>, whose C<state> is C<pending>, C<exporting>,
C<exported> or C<failed>. Not implemented yet.

L<https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#get-a-user-migration-status>

=item * migrations/get-status-for-org

C<GET /orgs/{org}/migrations/{migration_id}>. Get an organization
migration status, with an optional C<exclude>. It returns a
L<Ghojo::Type::Migration>, whose C<state> is C<pending>, C<exporting>,
C<exported> or C<failed>. Not implemented yet.

L<https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#get-an-organization-migration-status>

=item * migrations/list-for-authenticated-user

C<GET /user/migrations>. List the migrations the token user has
started. It returns a paged list of L<Ghojo::Type::Migration>. Not
implemented yet.

L<https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#list-user-migrations>

=item * migrations/list-for-org

C<GET /orgs/{org}/migrations>. List an organization's most recent
migrations, both exports and imports. With C<exclude> set to
C<[ 'repositories' ]>, the migrations come without their repository
lists. It returns a paged list of L<Ghojo::Type::Migration>. Not
implemented yet.

L<https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#list-organization-migrations>

=item * migrations/list-repos-for-authenticated-user

C<GET /user/migrations/{migration_id}/repositories>. List the
repositories in one of the token user's migrations. It returns a paged
list of L<Ghojo::Type::Repository>. Not implemented yet.

L<https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#list-repositories-for-a-user-migration>

=item * migrations/list-repos-for-org

C<GET /orgs/{org}/migrations/{migration_id}/repositories>. List
repositories in an organization migration. It returns a paged list of
L<Ghojo::Type::Repository>. Not implemented yet.

L<https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#list-repositories-in-an-organization-migration>

=item * migrations/map-commit-author

C<PATCH /repos/{owner}/{repo}/import/authors/{author_id}>. Map a
commit author from a source import to a new Git C<email> and C<name>.
C<owner>, C<repo> and C<author_id> are required; C<email> and C<name>
are optional. A success, a 200, holds the updated
L<Ghojo::Type::Repository::Import::Author>. GitHub has deprecated this
operation and no longer answers it.

L<https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#map-a-commit-author>

=item * migrations/set-lfs-preference

C<PATCH /repos/{owner}/{repo}/import/lfs>. Update Git LFS preference
for a source import: C<use_lfs> is C<opt_in> to keep large files in Git
LFS or C<opt_out> to remove them. C<owner>, C<repo> and C<use_lfs>
are required. A success, a 200, holds the
L<Ghojo::Type::Repository::Import>. GitHub has deprecated this
operation and no longer answers it.

L<https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#update-git-lfs-preference>

=item * migrations/start-for-authenticated-user

C<POST /user/migrations>. Start a migration of the token user's
C<repositories>, each named as C<owner/name>. C<repositories> is
required. It takes the same optional arguments as
C<migrations/start-for-org>: C<lock_repositories>,
C<exclude_metadata>, C<exclude_git_data>, C<exclude_attachments>,
C<exclude_releases>, C<exclude_owner_projects>, C<org_metadata_only>
and C<exclude>. A success means GitHub has started the migration, not
that it has finished; GitHub makes the archive later. A success holds
the new L<Ghojo::Type::Migration>, whose C<state> is usually
C<pending>, or nothing when GitHub answers C<304 Not Modified>. Use
C<migrations/get-status-for-authenticated-user> to see when it is
C<exported>.

L<https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#start-a-user-migration>

=item * migrations/start-for-org

C<POST /orgs/{org}/migrations>. Start an organization migration, which
makes a migration archive of the C<repositories> named, each as
C<owner/name>. C<repositories> is required. It takes these optional
booleans: C<lock_repositories>, to lock the repositories while they
migrate; C<exclude_metadata>, C<exclude_git_data>,
C<exclude_attachments>, C<exclude_releases> and
C<exclude_owner_projects>, to leave those out of the archive; and
C<org_metadata_only>, to export only the organization's metadata, with
an empty C<repositories>. It also takes C<exclude>. A success means
GitHub has started the migration, not that it has finished; GitHub
makes the archive later. A success holds the new
L<Ghojo::Type::Migration>, whose C<state> is usually C<pending>. Use
C<migrations/get-status-for-org> to see when it is C<exported>.

L<https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#start-an-organization-migration>

=item * migrations/start-import

C<PUT /repos/{owner}/{repo}/import>. Start a source import into the
repository from C<vcs_url>. C<owner>, C<repo> and C<vcs_url> are
required. It takes these optional arguments: C<vcs> (C<subversion>,
C<git>, C<mercurial> or C<tfvc>); C<vcs_username> and
C<vcs_password>, for a source that needs them; and C<tfvc_project>,
for a C<tfvc> import. A success, a 201, holds the new
L<Ghojo::Type::Repository::Import>. GitHub has deprecated this
operation and no longer answers it.

L<https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#start-an-import>

=item * migrations/unlock-repo-for-authenticated-user

C<DELETE /user/migrations/{migration_id}/repos/{repo_name}/lock>.
Unlock the token user's repository C<repo_name> that was locked for
the migration. C<migration_id> and C<repo_name> are required. A
repository that isn't locked is not found. This response returns no
message body. A success may also be a C<304 Not Modified>, with no
body.

L<https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#unlock-a-user-repository>

=item * migrations/unlock-repo-for-org

C<DELETE /orgs/{org}/migrations/{migration_id}/repos/{repo_name}/lock>.
Unlock the organization repository C<repo_name> that was locked for
the migration. C<org>, C<migration_id> and C<repo_name> are required.
This response returns no message body.

L<https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#unlock-an-organization-repository>

=item * migrations/update-import

C<PATCH /repos/{owner}/{repo}/import>. Update a source import with new
credentials, C<vcs_username> and C<vcs_password>, or with a project
choice, C<vcs> and C<tfvc_project>. C<owner> and C<repo> are
required; the others are optional, and with none of them it restarts
the import. A success, a 200, holds the
L<Ghojo::Type::Repository::Import>. GitHub has deprecated this
operation and no longer answers it.

L<https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#update-an-import>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<migrations> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
