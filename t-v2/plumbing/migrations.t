#!perl

=encoding utf8

=head1 NAME

migrations.t - test Ghojo::Plumbing::Migrations

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Migrations>,
then start a migration or an import, delete an archive and unlock a
repository where none of them exist.

The tests that ask GitHub change nothing. The authenticated ones use
the token from L<Local::TestUtils/api_token>, and fail if there is no
token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Migrations';

my $missing_org  = 'ghojo-no-such-org';
my $missing_repo = 'ghojo-no-such-repo';

my $migration = 'Ghojo::Type::Migration';
my $import    = 'Ghojo::Type::Repository::Import';

my %implemented = (
	'migrations/cancel-import'                         => [ 'DELETE /repos/{owner}/{repo}/import', undef ],
	'migrations/delete-archive-for-authenticated-user' => [ 'DELETE /user/migrations/{migration_id}/archive', undef ],
	'migrations/delete-archive-for-org'                => [ 'DELETE /orgs/{org}/migrations/{migration_id}/archive', undef ],
	'migrations/map-commit-author'                     => [ 'PATCH /repos/{owner}/{repo}/import/authors/{author_id}', 'Ghojo::Type::Repository::Import::Author' ],
	'migrations/set-lfs-preference'                    => [ 'PATCH /repos/{owner}/{repo}/import/lfs', $import ],
	'migrations/start-for-authenticated-user'          => [ 'POST /user/migrations', $migration ],
	'migrations/start-for-org'                         => [ 'POST /orgs/{org}/migrations', $migration ],
	'migrations/start-import'                          => [ 'PUT /repos/{owner}/{repo}/import', $import ],
	'migrations/unlock-repo-for-authenticated-user'   => [ 'DELETE /user/migrations/{migration_id}/repos/{repo_name}/lock', undef ],
	'migrations/unlock-repo-for-org'                   => [ 'DELETE /orgs/{org}/migrations/{migration_id}/repos/{repo_name}/lock', undef ],
	'migrations/update-import'                         => [ 'PATCH /repos/{owner}/{repo}/import', $import ],
	);

my @deletes = qw(
	migrations/cancel-import
	migrations/delete-archive-for-authenticated-user
	migrations/delete-archive-for-org
	migrations/unlock-repo-for-authenticated-user
	migrations/unlock-repo-for-org
	);

my @start_body = qw(lock_repositories exclude_metadata exclude_git_data exclude_attachments exclude_releases exclude_owner_projects org_metadata_only exclude);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

=item * sanity

The module loads.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * operations

The table has all 22 operations whose C<operationId> starts with
C<migrations/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 22, 'has 22 operations';
	is scalar( grep { ! m{\Amigrations/} } @operations ), 0, 'every one is a migrations operation';
	};

=item * implemented

Each of the 11 implemented operations has its method and path, every
key of a full entry, what it returns, and a C<migrations> doc link
pinned to the API version. It doesn't come in pages, and it lists each
placeholder in its path as a required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/migrations/\S+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Starting a migration or an import succeeds with a 201. Updating an
import, its Git LFS preference or a commit author succeeds with a 200.
Canceling an import, deleting an archive and unlocking a repository
succeed with a 204 and no body. The token user's operations may also
answer 304 with no body.

=cut

subtest 'success' => sub {
	my %success = (
		'migrations/cancel-import'                         => [ 204 ],
		'migrations/delete-archive-for-authenticated-user' => [ 204, 304 ],
		'migrations/delete-archive-for-org'                => [ 204 ],
		'migrations/map-commit-author'                     => [ 200 ],
		'migrations/set-lfs-preference'                    => [ 200 ],
		'migrations/start-for-authenticated-user'          => [ 201, 304 ],
		'migrations/start-for-org'                         => [ 201 ],
		'migrations/start-import'                          => [ 201 ],
		'migrations/unlock-repo-for-authenticated-user'    => [ 204, 304 ],
		'migrations/unlock-repo-for-org'                   => [ 204 ],
		'migrations/update-import'                         => [ 200 ],
		);

	my %media_types = (
		'migrations/cancel-import'                         => { 204 => [] },
		'migrations/delete-archive-for-authenticated-user' => { 204 => [], 304 => [] },
		'migrations/delete-archive-for-org'                => { 204 => [] },
		'migrations/map-commit-author'                     => { 200 => [ 'application/json' ] },
		'migrations/set-lfs-preference'                    => { 200 => [ 'application/json' ] },
		'migrations/start-for-authenticated-user'          => { 201 => [ 'application/json' ], 304 => [] },
		'migrations/start-for-org'                         => { 201 => [ 'application/json' ] },
		'migrations/start-import'                          => { 201 => [ 'application/json' ] },
		'migrations/unlock-repo-for-authenticated-user'    => { 204 => [], 304 => [] },
		'migrations/unlock-repo-for-org'                   => { 204 => [] },
		'migrations/update-import'                         => { 200 => [ 'application/json' ] },
		);

	foreach my $id ( sort keys %success ) {
		is_deeply $class->endpoints->{$id}{success}, $success{$id}, "$id success statuses";
		is_deeply $class->endpoints->{$id}{media_types}, $media_types{$id}, "$id media types";
		}
	};

=item * body parameters

Starting a migration requires C<repositories> in the body and takes
eight optional settings. Starting an import requires C<vcs_url> and
takes four optional settings. Updating an import takes four optional
settings, and mapping a commit author takes an optional C<email> and
C<name>. Updating the Git LFS preference requires C<use_lfs>.
Canceling an import, deleting an archive and unlocking a repository
take no body.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'migrations/map-commit-author'            => [ qw(email name) ],
		'migrations/set-lfs-preference'           => [ 'use_lfs' ],
		'migrations/start-for-authenticated-user' => [ @start_body, 'repositories' ],
		'migrations/start-for-org'                => [ 'repositories', @start_body ],
		'migrations/start-import'                 => [ qw(vcs_url vcs vcs_username vcs_password tfvc_project) ],
		'migrations/update-import'                => [ qw(vcs_username vcs_password vcs tfvc_project) ],
		);

	my %required = (
		'migrations/map-commit-author'            => [],
		'migrations/set-lfs-preference'           => [ 'use_lfs' ],
		'migrations/start-for-authenticated-user' => [ 'repositories' ],
		'migrations/start-for-org'                => [ 'repositories' ],
		'migrations/start-import'                 => [ 'vcs_url' ],
		'migrations/update-import'                => [],
		);

	foreach my $id ( sort keys %body ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id}, "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $required{$id}, "$id required body parameters";
		}

	foreach my $id ( @deletes ) {
		is_deeply [ grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@* ], [], "$id has no body parameters";
		}
	};

=item * scopes

GitHub names no scope for any implemented operation, so none lists
one.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, [], "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a doc link pinned to the API version, and it lists each
placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 11, 'has 11 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/\S+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * archive downloads

Downloading a migration archive answers with a redirect to the
archive and no body, and returns a L<Ghojo::Type::Download>.

=cut

subtest 'archive downloads' => sub {
	my %success = (
		'migrations/download-archive-for-org'           => [ 302 ],
		'migrations/get-archive-for-authenticated-user' => [ 302, 304 ],
		);

	my %media_types = (
		'migrations/download-archive-for-org'           => { 302 => [] },
		'migrations/get-archive-for-authenticated-user' => { 302 => [], 304 => [] },
		);

	foreach my $id ( sort keys %success ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply $endpoint->{success}, $success{$id}, "$id success statuses";
		is_deeply $endpoint->{media_types}, $media_types{$id}, "$id has no media types";
		is $endpoint->{returns}, 'Ghojo::Type::Download', "$id returns a download";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Migrations';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( migrations_list_for_org => org => 'briandfoy' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing values

Starting a migration without C<repositories>, an import without
C<vcs_url>, or updating the Git LFS preference without C<use_lfs>,
returns a L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing values' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( migrations_start_for_authenticated_user => lock_repositories => false )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( migrations_start_for_org => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( migrations_start_import => owner => 'briandfoy', repo => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( migrations_set_lfs_preference => owner => 'briandfoy', repo => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, starting a migration, deleting an archive and
unlocking a repository for an organization that doesn't exist each get
a 404, as do starting, updating and canceling an import into a
repository that doesn't exist, updating its Git LFS preference, and
mapping one of its commit authors. Deleting an archive and unlocking a repository for the token
user use migration 0, which can't exist because GitHub's ids start at
1, and the unlock names a repository that doesn't exist; each gets a
404. None of them changes anything. Starting a migration for the token
user has no target that doesn't exist, so it isn't sent.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'migrations_start_for_org' )
		->call_ok( migrations_start_for_org => org => $missing_org, repositories => [ "$missing_org/$missing_repo" ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'migrations_start_import' )
		->call_ok( migrations_start_import => owner => 'briandfoy', repo => $missing_repo, vcs_url => 'https://example.com/ghojo-no-such-source.git' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'migrations_update_import' )
		->call_ok( migrations_update_import => owner => 'briandfoy', repo => $missing_repo, vcs => 'git' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'migrations_set_lfs_preference' )
		->call_ok( migrations_set_lfs_preference => owner => 'briandfoy', repo => $missing_repo, use_lfs => 'opt_out' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'migrations_map_commit_author' )
		->call_ok( migrations_map_commit_author => owner => 'briandfoy', repo => $missing_repo, author_id => 1, name => 'Ghojo Test' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'migrations_cancel_import' )
		->call_ok( migrations_cancel_import => owner => 'briandfoy', repo => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'migrations_delete_archive_for_org' )
		->call_ok( migrations_delete_archive_for_org => org => $missing_org, migration_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'migrations_unlock_repo_for_org' )
		->call_ok( migrations_unlock_repo_for_org => org => $missing_org, migration_id => 1, repo_name => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'migrations_delete_archive_for_authenticated_user' )
		->call_ok( migrations_delete_archive_for_authenticated_user => migration_id => 0 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'migrations_unlock_repo_for_authenticated_user' )
		->call_ok( migrations_unlock_repo_for_authenticated_user => migration_id => 0, repo_name => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Migrations>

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
