#!perl

=encoding utf8

=head1 NAME

packages.t - test Ghojo::Plumbing::Packages

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::Packages>, then ask GitHub to delete and restore
packages that don't exist.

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

my $class = 'Ghojo::Plumbing::Packages';

my $missing_org     = 'ghojo-no-such-org';
my $missing_user    = 'ghojo-no-such-user';
my $missing_package = 'ghojo-no-such-package-' . time;

my %implemented = (
	'packages/delete-package-for-authenticated-user'          => 'DELETE /user/packages/{package_type}/{package_name}',
	'packages/delete-package-for-org'                         => 'DELETE /orgs/{org}/packages/{package_type}/{package_name}',
	'packages/delete-package-for-user'                        => 'DELETE /users/{username}/packages/{package_type}/{package_name}',
	'packages/delete-package-version-for-authenticated-user'  => 'DELETE /user/packages/{package_type}/{package_name}/versions/{package_version_id}',
	'packages/delete-package-version-for-org'                 => 'DELETE /orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}',
	'packages/delete-package-version-for-user'                => 'DELETE /users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}',
	'packages/restore-package-for-authenticated-user'         => 'POST /user/packages/{package_type}/{package_name}/restore',
	'packages/restore-package-for-org'                        => 'POST /orgs/{org}/packages/{package_type}/{package_name}/restore',
	'packages/restore-package-for-user'                       => 'POST /users/{username}/packages/{package_type}/{package_name}/restore',
	'packages/restore-package-version-for-authenticated-user' => 'POST /user/packages/{package_type}/{package_name}/versions/{package_version_id}/restore',
	'packages/restore-package-version-for-org'                => 'POST /orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}/restore',
	'packages/restore-package-version-for-user'               => 'POST /users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}/restore',
	);

my %query = (
	'packages/restore-package-for-authenticated-user' => [ qw(token) ],
	'packages/restore-package-for-org'                => [ qw(token) ],
	'packages/restore-package-for-user'               => [ qw(token) ],
	);

my %scopes = (
	'packages/delete-package-for-authenticated-user'          => [ qw(read:packages delete:packages) ],
	'packages/delete-package-for-org'                         => [ qw(read:packages delete:packages) ],
	'packages/delete-package-for-user'                        => [ qw(read:packages delete:packages) ],
	'packages/delete-package-version-for-authenticated-user'  => [ qw(read:packages delete:packages) ],
	'packages/delete-package-version-for-org'                 => [ qw(read:packages delete:packages) ],
	'packages/delete-package-version-for-user'                => [ qw(read:packages delete:packages) ],
	'packages/restore-package-for-authenticated-user'         => [ qw(read:packages write:packages) ],
	'packages/restore-package-for-org'                        => [ qw(read:packages write:packages) ],
	'packages/restore-package-for-user'                       => [ qw(read:packages write:packages) ],
	'packages/restore-package-version-for-authenticated-user' => [ qw(read:packages write:packages) ],
	'packages/restore-package-version-for-org'                => [ qw(read:packages write:packages) ],
	'packages/restore-package-version-for-user'               => [ qw(read:packages write:packages) ],
	);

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

The table has all 27 operations whose C<operationId> starts with
C<packages/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 27, 'has 27 operations';
	is scalar( grep { ! m{\Apackages/} } @operations ), 0, 'every one is a packages operation';
	};

=item * implemented

Each of the twelve operations that delete or restore a package or a
package version has its method and path, every key of a full entry,
returns nothing, doesn't come in pages, and has a C<packages> doc link
pinned to the API version. It lists each placeholder in its path as a
required path parameter. Restoring a whole package takes an optional
C<token> in the query; the others take nothing in the query.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $implemented{$id}, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, undef, "$id returns nothing";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/packages/packages\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";

		my @query = grep { $_->{in} eq 'query' } $endpoint->{parameters}->@*;
		is_deeply [ map { $_->{name} } @query ], $query{$id} // [], "$id query parameters";
		is scalar( grep { $_->{required} } @query ), 0, "$id requires no query parameter";
		}
	};

=item * success

Every delete and restore succeeds with a 204 and no body.

=cut

subtest 'success' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply $endpoint->{success}, [ 204 ], "$id succeeds with 204";
		is_deeply $endpoint->{media_types}, { 204 => [] }, "$id has no media type";
		}
	};

=item * body parameters

No delete or restore sends a body.

=cut

subtest 'body parameters' => sub {
	foreach my $id ( sort keys %implemented ) {
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@* ],
			[],
			"$id body parameters";
		}
	};

=item * scopes

Every delete needs C<read:packages> and C<delete:packages>. Every
restore needs C<read:packages> and C<write:packages>.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, $scopes{$id}, "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a C<packages> doc link pinned to the API version, and it
lists each placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 15, 'has 15 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/packages/packages\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Packages';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( packages_get_package_for_user => username => 'briandfoy', package_type => 'container', package_name => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * validation

A restore without a required path value fails with
L<Ghojo::Error::Validation> and sends nothing. No restore has a body,
so a missing path value is the only required value to leave out.

=cut

subtest 'validation' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( packages_restore_package_for_authenticated_user => package_type => 'container' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( packages_restore_package_for_org => org => $missing_org, package_type => 'container' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( packages_restore_package_for_user => username => $missing_user, package_type => 'container' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( packages_restore_package_version_for_authenticated_user => package_type => 'container', package_name => $missing_package )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( packages_restore_package_version_for_org => org => $missing_org, package_type => 'container', package_name => $missing_package )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( packages_restore_package_version_for_user => username => $missing_user, package_type => 'container', package_name => $missing_package )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, Ghojo can't delete or restore a package, or a version
of a package, that doesn't exist: not the token user's own, not in an
organization that doesn't exist, and not of a user that doesn't exist.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'packages_delete_package_for_authenticated_user' )
		->call_ok( packages_delete_package_for_authenticated_user => package_type => 'container', package_name => $missing_package )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'packages_delete_package_for_org' )
		->call_ok( packages_delete_package_for_org => org => $missing_org, package_type => 'container', package_name => $missing_package )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'packages_delete_package_for_user' )
		->call_ok( packages_delete_package_for_user => username => $missing_user, package_type => 'container', package_name => $missing_package )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'packages_delete_package_version_for_authenticated_user' )
		->call_ok( packages_delete_package_version_for_authenticated_user => package_type => 'container', package_name => $missing_package, package_version_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'packages_delete_package_version_for_org' )
		->call_ok( packages_delete_package_version_for_org => org => $missing_org, package_type => 'container', package_name => $missing_package, package_version_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'packages_delete_package_version_for_user' )
		->call_ok( packages_delete_package_version_for_user => username => $missing_user, package_type => 'container', package_name => $missing_package, package_version_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'packages_restore_package_for_authenticated_user' )
		->call_ok( packages_restore_package_for_authenticated_user => package_type => 'container', package_name => $missing_package )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'packages_restore_package_for_org' )
		->call_ok( packages_restore_package_for_org => org => $missing_org, package_type => 'container', package_name => $missing_package )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'packages_restore_package_for_user' )
		->call_ok( packages_restore_package_for_user => username => $missing_user, package_type => 'container', package_name => $missing_package )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'packages_restore_package_version_for_authenticated_user' )
		->call_ok( packages_restore_package_version_for_authenticated_user => package_type => 'container', package_name => $missing_package, package_version_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'packages_restore_package_version_for_org' )
		->call_ok( packages_restore_package_version_for_org => org => $missing_org, package_type => 'container', package_name => $missing_package, package_version_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'packages_restore_package_version_for_user' )
		->call_ok( packages_restore_package_version_for_user => username => $missing_user, package_type => 'container', package_name => $missing_package, package_version_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Packages>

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
