#!perl

=encoding utf8

=head1 NAME

codespaces.t - test Ghojo::Plumbing::Codespaces

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Codespaces>,
check that calls with missing body values send nothing, then send
each codespace POST, PATCH and DELETE that has a placeholder in its
path, and the PUT that sets who can use an organization's codespaces,
to a target that doesn't exist.

The tests that ask GitHub change nothing: every target is a
repository, organization, user, or codespace that doesn't exist, so
nothing can be created, started, stopped, published, exported,
updated, or deleted.
They use the token from L<Local::TestUtils/api_token>, and fail if
there is no token. Creating a codespace with C<POST /user/codespaces>
has no placeholder to aim at a missing target, so it has no live
test.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Codespaces';

my $secret     = 'Ghojo::Type::Secret';  # nosecret
my $public_key = 'Ghojo::Type::Secret::PublicKey';
my $codespace  = 'Ghojo::Type::Codespace';
my $export     = 'Ghojo::Type::Codespace::ExportDetails';

my $missing_owner     = 'briandfoy';
my $missing_repo      = 'ghojo-no-such-repo';
my $missing_org       = 'ghojo-no-such-org';
my $missing_user      = 'ghojo-no-such-user';
my $missing_codespace = 'ghojo-no-such-codespace-' . time;

my %implemented = (
	'codespaces/add-repository-for-secret-for-authenticated-user'    => [ 'PUT /user/codespaces/secrets/{secret_name}/repositories/{repository_id}', undef, 204 ],
	'codespaces/add-selected-repo-to-org-secret'                     => [ 'PUT /orgs/{org}/codespaces/secrets/{secret_name}/repositories/{repository_id}', undef, 204 ],
	'codespaces/create-for-authenticated-user'                       => [ 'POST /user/codespaces', $codespace, 201 ],
	'codespaces/create-or-update-org-secret'                         => [ 'PUT /orgs/{org}/codespaces/secrets/{secret_name}', 'empty_object', 201 ],
	'codespaces/create-or-update-repo-secret'                        => [ 'PUT /repos/{owner}/{repo}/codespaces/secrets/{secret_name}', 'empty_object', 201 ],
	'codespaces/create-or-update-secret-for-authenticated-user'      => [ 'PUT /user/codespaces/secrets/{secret_name}', 'empty_object', 201 ],
	'codespaces/create-with-pr-for-authenticated-user'               => [ 'POST /repos/{owner}/{repo}/pulls/{pull_number}/codespaces', $codespace, 201 ],
	'codespaces/create-with-repo-for-authenticated-user'             => [ 'POST /repos/{owner}/{repo}/codespaces', $codespace, 201 ],
	'codespaces/delete-codespaces-access-users'                      => [ 'DELETE /orgs/{org}/codespaces/access/selected_users', undef, 204 ],
	'codespaces/delete-for-authenticated-user'                       => [ 'DELETE /user/codespaces/{codespace_name}', 'empty_object', 202 ],
	'codespaces/delete-from-organization'                            => [ 'DELETE /orgs/{org}/members/{username}/codespaces/{codespace_name}', 'empty_object', 202 ],
	'codespaces/delete-org-secret'                                   => [ 'DELETE /orgs/{org}/codespaces/secrets/{secret_name}', undef, 204 ],
	'codespaces/delete-repo-secret'                                  => [ 'DELETE /repos/{owner}/{repo}/codespaces/secrets/{secret_name}', undef, 204 ],
	'codespaces/delete-secret-for-authenticated-user'                => [ 'DELETE /user/codespaces/secrets/{secret_name}', undef, 204 ],
	'codespaces/export-for-authenticated-user'                       => [ 'POST /user/codespaces/{codespace_name}/exports', $export, 202 ],
	'codespaces/get-org-public-key'                                  => [ 'GET /orgs/{org}/codespaces/secrets/public-key', $public_key, 200 ],
	'codespaces/get-org-secret'                                      => [ 'GET /orgs/{org}/codespaces/secrets/{secret_name}', $secret, 200 ],
	'codespaces/get-public-key-for-authenticated-user'               => [ 'GET /user/codespaces/secrets/public-key', $public_key, 200 ],
	'codespaces/get-repo-public-key'                                 => [ 'GET /repos/{owner}/{repo}/codespaces/secrets/public-key', $public_key, 200 ],
	'codespaces/get-repo-secret'                                     => [ 'GET /repos/{owner}/{repo}/codespaces/secrets/{secret_name}', $secret, 200 ],
	'codespaces/get-secret-for-authenticated-user'                   => [ 'GET /user/codespaces/secrets/{secret_name}', $secret, 200 ],
	'codespaces/list-org-secrets'                                    => [ 'GET /orgs/{org}/codespaces/secrets', $secret, 200 ],
	'codespaces/list-repo-secrets'                                   => [ 'GET /repos/{owner}/{repo}/codespaces/secrets', $secret, 200 ],
	'codespaces/list-secrets-for-authenticated-user'                 => [ 'GET /user/codespaces/secrets', $secret, 200 ],
	'codespaces/publish-for-authenticated-user'                      => [ 'POST /user/codespaces/{codespace_name}/publish', $codespace, 201 ],
	'codespaces/remove-repository-for-secret-for-authenticated-user' => [ 'DELETE /user/codespaces/secrets/{secret_name}/repositories/{repository_id}', undef, 204 ],
	'codespaces/remove-selected-repo-from-org-secret'                => [ 'DELETE /orgs/{org}/codespaces/secrets/{secret_name}/repositories/{repository_id}', undef, 204 ],
	'codespaces/set-codespaces-access'                               => [ 'PUT /orgs/{org}/codespaces/access', undef, 204 ],
	'codespaces/set-codespaces-access-users'                         => [ 'POST /orgs/{org}/codespaces/access/selected_users', undef, 204 ],
	'codespaces/set-repositories-for-secret-for-authenticated-user'  => [ 'PUT /user/codespaces/secrets/{secret_name}/repositories', undef, 204 ],
	'codespaces/set-selected-repos-for-org-secret'                   => [ 'PUT /orgs/{org}/codespaces/secrets/{secret_name}/repositories', undef, 204 ],
	'codespaces/start-for-authenticated-user'                        => [ 'POST /user/codespaces/{codespace_name}/start', $codespace, 200 ],
	'codespaces/stop-for-authenticated-user'                         => [ 'POST /user/codespaces/{codespace_name}/stop', $codespace, 200 ],
	'codespaces/stop-in-organization'                                => [ 'POST /orgs/{org}/members/{username}/codespaces/{codespace_name}/stop', $codespace, 200 ],
	'codespaces/update-for-authenticated-user'                       => [ 'PATCH /user/codespaces/{codespace_name}', $codespace, 200 ],
	);

my @create_codespace_body = qw(
	location geo client_ip machine devcontainer_path
	multi_repo_permissions_opt_out working_directory idle_timeout_minutes
	display_name retention_period_minutes
	);

my %writes = (
	'codespaces/create-for-authenticated-user' => {
		success => [ 201, 202 ],
		body    => [ 'repository_id', 'ref', @create_codespace_body, 'pull_request' ],
		scopes  => [ 'codespace' ],
		},
	'codespaces/delete-codespaces-access-users' => {
		success  => [ 204, 304 ],
		body     => [ qw(selected_usernames) ],
		required => [ qw(selected_usernames) ],
		scopes   => [ 'admin:org' ],
		},
	'codespaces/delete-for-authenticated-user' => {
		success => [ 202, 304 ],
		body    => [],
		scopes  => [ 'codespace' ],
		},
	'codespaces/delete-from-organization' => {
		success => [ 202, 304 ],
		body    => [],
		scopes  => [ 'admin:org' ],
		},
	'codespaces/create-with-pr-for-authenticated-user' => {
		success => [ 201, 202 ],
		body    => [ @create_codespace_body ],
		scopes  => [ 'codespace' ],
		},
	'codespaces/create-with-repo-for-authenticated-user' => {
		success => [ 201, 202 ],
		body    => [ 'ref', @create_codespace_body ],
		scopes  => [ 'codespace' ],
		},
	'codespaces/export-for-authenticated-user' => {
		success => [ 202 ],
		body    => [],
		scopes  => [ 'codespace' ],
		},
	'codespaces/publish-for-authenticated-user' => {
		success => [ 201 ],
		body    => [ qw(name private) ],
		scopes  => [ 'codespace' ],
		},
	'codespaces/set-codespaces-access' => {
		success  => [ 204, 304 ],
		body     => [ qw(visibility selected_usernames) ],
		required => [ qw(visibility) ],
		scopes   => [ 'admin:org' ],
		},
	'codespaces/set-codespaces-access-users' => {
		success  => [ 204, 304 ],
		body     => [ qw(selected_usernames) ],
		required => [ qw(selected_usernames) ],
		scopes   => [ 'admin:org' ],
		},
	'codespaces/start-for-authenticated-user' => {
		success => [ 200, 304 ],
		body    => [],
		scopes  => [ 'codespace' ],
		},
	'codespaces/stop-for-authenticated-user' => {
		success => [ 200 ],
		body    => [],
		scopes  => [ 'codespace' ],
		},
	'codespaces/stop-in-organization' => {
		success => [ 200, 304 ],
		body    => [],
		scopes  => [ 'admin:org' ],
		},
	'codespaces/update-for-authenticated-user' => {
		success => [ 200 ],
		body    => [ qw(machine display_name recent_folders) ],
		scopes  => [ 'codespace' ],
		},
	);

my %one_of = (
	'codespaces/create-for-authenticated-user' => [ [ 'repository_id' ], [ 'pull_request' ] ],
	);

my @lists = qw(
	codespaces/list-org-secrets
	codespaces/list-repo-secrets
	codespaces/list-secrets-for-authenticated-user
	);

my @creates = qw(
	codespaces/create-or-update-org-secret
	codespaces/create-or-update-repo-secret
	codespaces/create-or-update-secret-for-authenticated-user
	);

my %private_scopes = (
	'codespaces/get-repo-public-key' => [ 'repo' ],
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

The table has all 48 operations in GitHub's C<codespaces> category.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 48, 'has 48 operations';
	is scalar( grep { ! m{\Acodespaces/} } @operations ), 0, 'every one is a codespaces operation';
	};

=item * implemented

Each of the 35 implemented operations has its method and path, every
key of a full entry, what it returns, one of its success statuses, and
a C<codespaces> doc link pinned to the API version. It lists each
placeholder in its path as a required path parameter. Only getting a
repository's public key has C<private_scopes>, the C<repo> scope a
private repository needs, and only creating a codespace for the token
user has C<one_of>.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns, $status ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		my @keys = ( @entry_keys, ( $private_scopes{$id} ? 'private_scopes' : () ), ( $one_of{$id} ? 'one_of' : () ) );

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @keys ], "$id has every key";
		is_deeply $endpoint->{private_scopes}, $private_scopes{$id}, "$id private_scopes";
		is_deeply $endpoint->{one_of}, $one_of{$id}, "$id one_of";
		is $endpoint->{returns}, $returns, "$id returns";
		ok scalar( grep { $_ == $status } $endpoint->{success}->@* ), "$id succeeds with $status";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/codespaces/[a-z-]+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * lists

Each operation that lists secrets comes in pages, keeps the list under
C<secrets>, and takes C<per_page> and C<page> as query parameters.

=cut

subtest 'lists' => sub {
	foreach my $id ( @lists ) {
		my $endpoint = $class->endpoints->{$id};
		ok $endpoint->{pages}, "$id comes in pages";
		is $endpoint->{list_key}, 'secrets', "$id list key";
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'query' } $endpoint->{parameters}->@* ],
			[ qw(per_page page) ],
			"$id query parameters";
		}
	};

=item * creates

Each operation that creates or updates a secret takes the encrypted
value and the key id as body parameters, and succeeds with 201 when it
creates and 204 when it updates. A user secret requires C<key_id>, and
an organization secret requires C<visibility>.

=cut

subtest 'creates' => sub {
	foreach my $id ( @creates ) {
		my $endpoint = $class->endpoints->{$id};
		my %body = map { $_->{name} => $_ } grep { $_->{in} eq 'body' } $endpoint->{parameters}->@*;
		ok exists $body{encrypted_value}, "$id takes encrypted_value";
		ok exists $body{key_id}, "$id takes key_id";
		is_deeply $endpoint->{success}, [ 201, 204 ], "$id success statuses";
		}

	my $user = $class->endpoints->{'codespaces/create-or-update-secret-for-authenticated-user'};
	my %user_body = map { $_->{name} => $_ } grep { $_->{in} eq 'body' } $user->{parameters}->@*;
	ok $user_body{key_id}{required}, 'user secret requires key_id';

	my $org = $class->endpoints->{'codespaces/create-or-update-org-secret'};
	my %org_body = map { $_->{name} => $_ } grep { $_->{in} eq 'body' } $org->{parameters}->@*;
	ok $org_body{visibility}{required}, 'org secret requires visibility';
	};

=item * user scopes

The token user's secret and codespace operations need the
C<codespace> scope.

=cut

subtest 'user scopes' => sub {
	foreach my $id ( grep { m/-authenticated-user\z/ } sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, [ 'codespace' ], "$id scopes";
		}
	};

=item * success

Each codespace POST, PATCH and DELETE, and the PUT that sets who can
use an organization's codespaces, lists its success statuses. Creating a
codespace succeeds with a 201, or a 202 when GitHub keeps working on
it later, and an export always with a 202. Deleting a codespace
succeeds with a 202, since GitHub deletes it later.

=cut

subtest 'success' => sub {
	foreach my $id ( sort keys %writes ) {
		is_deeply $class->endpoints->{$id}{success}, $writes{$id}{success}, "$id success statuses";
		}
	};

=item * body parameters

Each codespace POST, PATCH and DELETE, and the PUT that sets who can
use an organization's codespaces, lists what goes in its body, in
GitHub's order. Adding users to or removing users from an organization's
Codespaces access requires C<selected_usernames>, setting who can use
an organization's codespaces requires C<visibility>, and no other body
value is required.

=cut

subtest 'body parameters' => sub {
	foreach my $id ( sort keys %writes ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $writes{$id}{body}, "$id body parameters";
		is_deeply
			[ map { $_->{name} } grep { $_->{required} } @body ],
			$writes{$id}{required} // [],
			"$id required body parameters";
		}
	};

=item * scopes

The organization's codespace POSTs, PUT and DELETEs need the
C<admin:org> scope, and the token user's POSTs, PATCH and DELETE need
the C<codespace> scope.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %writes ) {
		is_deeply $class->endpoints->{$id}{scopes}, $writes{$id}{scopes}, "$id scopes";
		}
	};

=item * validation

Without a token or the network, a call missing a required body value,
or giving neither or both of C<repository_id> and C<pull_request> when
it creates a codespace, fails with L<Ghojo::Error::Validation> and
sends nothing.

=cut

subtest 'validation' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( codespaces_set_codespaces_access => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( codespaces_set_codespaces_access_users => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( codespaces_delete_codespaces_access_users => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( 'codespaces_create_for_authenticated_user' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( codespaces_create_for_authenticated_user => ref => 'main' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( codespaces_create_for_authenticated_user =>
			repository_id => 1,
			pull_request  => { pull_request_number => 1, repository_id => 1 },
			)
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry
and C<stub>, and it lists each placeholder in its path as a required
path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 13, 'has 13 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";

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
	require_ok 'Ghojo::Porcelain::Codespaces';
	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( 'codespaces_list_for_authenticated_user' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * authenticated

With the token, each codespace POST, PATCH and DELETE with a
placeholder in its path, and the PUT that sets who can use an
organization's codespaces, goes to a repository, organization, user,
or codespace that doesn't exist, and GitHub answers 404. None of them
can create, start, stop, publish, export, update, or delete a real
codespace, or change who can use an organization's codespaces.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->call_ok( codespaces_create_with_repo_for_authenticated_user => owner => $missing_owner, repo => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( codespaces_create_with_pr_for_authenticated_user => owner => $missing_owner, repo => $missing_repo, pull_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( codespaces_export_for_authenticated_user => codespace_name => $missing_codespace )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( codespaces_publish_for_authenticated_user => codespace_name => $missing_codespace )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( codespaces_start_for_authenticated_user => codespace_name => $missing_codespace )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( codespaces_stop_for_authenticated_user => codespace_name => $missing_codespace )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( codespaces_stop_in_organization => org => $missing_org, username => $missing_user, codespace_name => $missing_codespace )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( codespaces_update_for_authenticated_user => codespace_name => $missing_codespace, display_name => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( codespaces_set_codespaces_access => org => $missing_org, visibility => 'disabled' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( codespaces_set_codespaces_access_users => org => $missing_org, selected_usernames => [ $missing_user ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( codespaces_delete_codespaces_access_users => org => $missing_org, selected_usernames => [ $missing_user ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( codespaces_delete_for_authenticated_user => codespace_name => $missing_codespace )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( codespaces_delete_from_organization => org => $missing_org, username => $missing_user, codespace_name => $missing_codespace )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Codespaces>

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
