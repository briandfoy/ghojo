#!perl

=encoding utf8

=head1 NAME

agents.t - test Ghojo::Plumbing::Agents

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Agents>,
then send each implemented operation to an organization or a
repository that doesn't exist.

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

my $class = 'Ghojo::Plumbing::Agents';

my $owner        = 'briandfoy';
my $missing_repo = 'ghojo-no-such-repo';
my $missing_org  = 'ghojo-no-such-org';

my %implemented = (
	'agents/add-selected-repo-to-org-secret'        => [ 'PUT /orgs/{org}/agents/secrets/{secret_name}/repositories/{repository_id}', undef ],
	'agents/add-selected-repo-to-org-variable'      => [ 'PUT /orgs/{org}/agents/variables/{name}/repositories/{repository_id}', undef ],
	'agents/create-or-update-org-secret'            => [ 'PUT /orgs/{org}/agents/secrets/{secret_name}', 'empty_object' ],
	'agents/create-or-update-repo-secret'           => [ 'PUT /repos/{owner}/{repo}/agents/secrets/{secret_name}', 'empty_object' ],
	'agents/create-org-variable'                    => [ 'POST /orgs/{org}/agents/variables', 'empty_object' ],
	'agents/create-repo-variable'                   => [ 'POST /repos/{owner}/{repo}/agents/variables', 'empty_object' ],
	'agents/delete-org-secret'                      => [ 'DELETE /orgs/{org}/agents/secrets/{secret_name}', undef ],
	'agents/delete-org-variable'                    => [ 'DELETE /orgs/{org}/agents/variables/{name}', undef ],
	'agents/delete-repo-secret'                     => [ 'DELETE /repos/{owner}/{repo}/agents/secrets/{secret_name}', undef ],
	'agents/delete-repo-variable'                   => [ 'DELETE /repos/{owner}/{repo}/agents/variables/{name}', undef ],
	'agents/remove-selected-repo-from-org-secret'   => [ 'DELETE /orgs/{org}/agents/secrets/{secret_name}/repositories/{repository_id}', undef ],
	'agents/remove-selected-repo-from-org-variable' => [ 'DELETE /orgs/{org}/agents/variables/{name}/repositories/{repository_id}', undef ],
	'agents/set-selected-repos-for-org-secret'      => [ 'PUT /orgs/{org}/agents/secrets/{secret_name}/repositories', undef ],
	'agents/set-selected-repos-for-org-variable'    => [ 'PUT /orgs/{org}/agents/variables/{name}/repositories', undef ],
	'agents/update-org-variable'                    => [ 'PATCH /orgs/{org}/agents/variables/{current_name}', undef ],
	'agents/update-repo-variable'                   => [ 'PATCH /repos/{owner}/{repo}/agents/variables/{current_name}', undef ],
	);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

my %private_scopes = map { $_ => [ 'repo' ] } qw(
	agents/add-selected-repo-to-org-secret
	agents/add-selected-repo-to-org-variable
	agents/create-or-update-org-secret
	agents/create-org-variable
	agents/delete-org-secret
	agents/delete-org-variable
	agents/get-org-public-key
	agents/get-org-secret
	agents/get-org-variable
	agents/get-repo-public-key
	agents/list-org-secrets
	agents/list-org-variables
	agents/list-selected-repos-for-org-secret
	agents/list-selected-repos-for-org-variable
	agents/remove-selected-repo-from-org-secret
	agents/remove-selected-repo-from-org-variable
	agents/set-selected-repos-for-org-secret
	agents/set-selected-repos-for-org-variable
	agents/update-org-variable
	);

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

The table has all 30 operations whose C<operationId> starts with
C<agents/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 30, 'has 30 operations';
	is scalar( grep { ! m{\Aagents/} } @operations ), 0, 'every one is an agents operation';
	};

=item * implemented

Each of the 16 implemented operations has its method and path, every
key of a full entry, what it returns, and an C<agents> doc link pinned
to the API version. It doesn't come in pages, and it lists each
placeholder in its path as a required path parameter. An operation
that needs C<repo> only for a private repository has
C<private_scopes>.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, ( $private_scopes{$id} ? 'private_scopes' : () ) ], "$id has every key";
		is_deeply $endpoint->{private_scopes}, $private_scopes{$id}, "$id private_scopes";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/agents/\w+\?apiVersion=2026-03-10#}a, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Creating a variable succeeds with a 201 whose body is an empty JSON
object. Creating or updating a secret succeeds with a 201 whose body is
an empty JSON object when the secret is new, or a 204 and no body when
it is updated. Every other operation succeeds with a 204 and no body.

=cut

subtest 'success' => sub {
	my %created = map { $_ => 1 } qw(agents/create-org-variable agents/create-repo-variable);
	my %secrets = map { $_ => 1 } qw(agents/create-or-update-org-secret agents/create-or-update-repo-secret);

	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};

		if( $secrets{$id} ) {
			is_deeply $endpoint->{success}, [ 201, 204 ], "$id success statuses";
			is_deeply $endpoint->{media_types}, { 201 => [ 'application/json' ], 204 => [] }, "$id media types";
			next;
			}

		my( $status, $media_types ) = $created{$id} ? ( 201, [ 'application/json' ] ) : ( 204, [] );
		is_deeply $endpoint->{success}, [ $status ], "$id success statuses";
		is_deeply $endpoint->{media_types}, { $status => $media_types }, "$id media types";
		}
	};

=item * body parameters

Creating an organization variable requires C<name>, C<value> and
C<visibility>, and takes C<selected_repository_ids>. Creating a
repository variable requires C<name> and C<value>. Creating or
updating an organization secret requires C<encrypted_value>, C<key_id>
and C<visibility>, and takes C<selected_repository_ids>. Creating or
updating a repository secret requires C<encrypted_value> and
C<key_id>. Setting the selected repositories requires
C<selected_repository_ids>. Updating an organization variable takes
C<new_name>, C<value>, C<visibility> and C<selected_repository_ids>,
and updating a repository variable takes C<new_name> and C<value>,
none of them required. The add, delete and remove operations send no
body.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'agents/create-or-update-org-secret'         => [ qw(encrypted_value key_id visibility selected_repository_ids) ],
		'agents/create-or-update-repo-secret'        => [ qw(encrypted_value key_id) ],
		'agents/create-org-variable'                 => [ qw(name value visibility selected_repository_ids) ],
		'agents/create-repo-variable'                => [ qw(name value) ],
		'agents/set-selected-repos-for-org-secret'   => [ qw(selected_repository_ids) ],
		'agents/set-selected-repos-for-org-variable' => [ qw(selected_repository_ids) ],
		'agents/update-org-variable'                 => [ qw(new_name value visibility selected_repository_ids) ],
		'agents/update-repo-variable'                => [ qw(new_name value) ],
		);

	my %required = (
		'agents/create-or-update-org-secret'         => [ qw(encrypted_value key_id visibility) ],
		'agents/create-or-update-repo-secret'        => [ qw(encrypted_value key_id) ],
		'agents/create-org-variable'                 => [ qw(name value visibility) ],
		'agents/create-repo-variable'                => [ qw(name value) ],
		'agents/set-selected-repos-for-org-secret'   => [ qw(selected_repository_ids) ],
		'agents/set-selected-repos-for-org-variable' => [ qw(selected_repository_ids) ],
		);

	foreach my $id ( sort keys %implemented ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id} // [], "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $required{$id} // [], "$id required body parameters";
		}
	};

=item * scopes

The organization operations need C<admin:org>, and the repository
operations need C<repo>.

=cut

subtest 'scopes' => sub {
	my %scopes = (
		'agents/add-selected-repo-to-org-secret'        => [ 'admin:org' ],
		'agents/add-selected-repo-to-org-variable'      => [ 'admin:org' ],
		'agents/create-or-update-org-secret'            => [ 'admin:org' ],
		'agents/create-or-update-repo-secret'           => [ 'repo' ],
		'agents/create-org-variable'                    => [ 'admin:org' ],
		'agents/create-repo-variable'                   => [ 'repo' ],
		'agents/delete-org-secret'                      => [ 'admin:org' ],
		'agents/delete-org-variable'                    => [ 'admin:org' ],
		'agents/delete-repo-secret'                     => [ 'repo' ],
		'agents/delete-repo-variable'                   => [ 'repo' ],
		'agents/remove-selected-repo-from-org-secret'   => [ 'admin:org' ],
		'agents/remove-selected-repo-from-org-variable' => [ 'admin:org' ],
		'agents/set-selected-repos-for-org-secret'      => [ 'admin:org' ],
		'agents/set-selected-repos-for-org-variable'    => [ 'admin:org' ],
		'agents/update-org-variable'                    => [ 'admin:org' ],
		'agents/update-repo-variable'                   => [ 'repo' ],
		);

	foreach my $id ( sort keys %scopes ) {
		is_deeply $class->endpoints->{$id}{scopes}, $scopes{$id}, "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, an C<agents> doc link pinned to the API version, and it lists
each placeholder in its path as a required path parameter. An
operation that needs C<repo> only for a private repository has
C<private_scopes>.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 14, 'has 14 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub', ( $private_scopes{$id} ? 'private_scopes' : () ) ], "$id has every key and stub";
		is_deeply $endpoint->{private_scopes}, $private_scopes{$id}, "$id private_scopes";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/agents/\w+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * list keys

The eight lists that GitHub wraps in an object come in pages and name
the key that holds the list.

=cut

subtest 'list keys' => sub {
	my %list_keys = (
		'agents/list-org-secrets'                     => 'secrets',
		'agents/list-org-variables'                   => 'variables',
		'agents/list-repo-organization-secrets'       => 'secrets',
		'agents/list-repo-organization-variables'     => 'variables',
		'agents/list-repo-secrets'                    => 'secrets',
		'agents/list-repo-variables'                  => 'variables',
		'agents/list-selected-repos-for-org-secret'   => 'repositories',
		'agents/list-selected-repos-for-org-variable' => 'repositories',
		);

	foreach my $id ( sort keys %list_keys ) {
		my $endpoint = $class->endpoints->{$id};
		ok $endpoint->{pages}, "$id pages";
		is $endpoint->{list_key}, $list_keys{$id}, "$id list_key";
		}
	};

=item * argument names

No operation has two parameters with the same name. The update-variable
operations take C<current_name> for the path and C<new_name>, sent to
GitHub as C<name>, for the body.

=cut

subtest 'argument names' => sub {
	foreach my $id ( sort keys $class->endpoints->%* ) {
		my %seen;
		my @repeated = grep { $seen{$_}++ } map { $_->{name} } $class->endpoints->{$id}{parameters}->@*;
		is_deeply \@repeated, [], "$id has no repeated parameter name";
		}

	foreach my $id ( qw(agents/update-org-variable agents/update-repo-variable) ) {
		my %parameters = map { $_->{name} => $_ } $class->endpoints->{$id}{parameters}->@*;
		is $parameters{current_name}{in}, 'path', "$id current_name is in the path";
		is $parameters{new_name}{in}, 'body', "$id new_name is in the body";
		is $parameters{new_name}{field}, 'name', "$id new_name goes as name";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Agents';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( agents_list_repo_secrets => owner => 'briandfoy', repo => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing values

Creating an organization variable without C<visibility>, a repository
variable without C<value>, an organization secret without
C<visibility>, or a repository secret without C<key_id>, or setting
the selected repositories without C<selected_repository_ids>, returns
a L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing values' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( agents_create_org_variable => org => $missing_org, name => 'GHOJO_TEST', value => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( agents_create_repo_variable => owner => $owner, repo => $missing_repo, name => 'GHOJO_TEST' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( agents_create_or_update_org_secret => org => $missing_org, secret_name => 'GHOJO_TEST', encrypted_value => 'c2VjcmV0', key_id => '012345678912345678' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( agents_create_or_update_repo_secret => owner => $owner, repo => $missing_repo, secret_name => 'GHOJO_TEST', encrypted_value => 'c2VjcmV0' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( agents_set_selected_repos_for_org_secret => org => $missing_org, secret_name => 'GHOJO_TEST' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( agents_set_selected_repos_for_org_variable => org => $missing_org, name => 'GHOJO_TEST' )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, each implemented operation sent to an organization or
a repository that doesn't exist gets a 404, and changes nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'agents_add_selected_repo_to_org_secret' )
		->call_ok( agents_add_selected_repo_to_org_secret => org => $missing_org, secret_name => 'GHOJO_TEST', repository_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agents_add_selected_repo_to_org_variable' )
		->call_ok( agents_add_selected_repo_to_org_variable => org => $missing_org, name => 'GHOJO_TEST', repository_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agents_create_or_update_org_secret' )
		->call_ok( agents_create_or_update_org_secret => org => $missing_org, secret_name => 'GHOJO_TEST', encrypted_value => 'c2VjcmV0', key_id => '012345678912345678', visibility => 'private' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agents_create_or_update_repo_secret' )
		->call_ok( agents_create_or_update_repo_secret => owner => $owner, repo => $missing_repo, secret_name => 'GHOJO_TEST', encrypted_value => 'c2VjcmV0', key_id => '012345678912345678' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agents_create_org_variable' )
		->call_ok( agents_create_org_variable => org => $missing_org, name => 'GHOJO_TEST', value => 'ghojo', visibility => 'private' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agents_create_repo_variable' )
		->call_ok( agents_create_repo_variable => owner => $owner, repo => $missing_repo, name => 'GHOJO_TEST', value => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agents_delete_org_secret' )
		->call_ok( agents_delete_org_secret => org => $missing_org, secret_name => 'GHOJO_TEST' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agents_delete_org_variable' )
		->call_ok( agents_delete_org_variable => org => $missing_org, name => 'GHOJO_TEST' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agents_delete_repo_secret' )
		->call_ok( agents_delete_repo_secret => owner => $owner, repo => $missing_repo, secret_name => 'GHOJO_TEST' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agents_delete_repo_variable' )
		->call_ok( agents_delete_repo_variable => owner => $owner, repo => $missing_repo, name => 'GHOJO_TEST' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agents_remove_selected_repo_from_org_secret' )
		->call_ok( agents_remove_selected_repo_from_org_secret => org => $missing_org, secret_name => 'GHOJO_TEST', repository_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agents_remove_selected_repo_from_org_variable' )
		->call_ok( agents_remove_selected_repo_from_org_variable => org => $missing_org, name => 'GHOJO_TEST', repository_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agents_set_selected_repos_for_org_secret' )
		->call_ok( agents_set_selected_repos_for_org_secret => org => $missing_org, secret_name => 'GHOJO_TEST', selected_repository_ids => [ 1 ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agents_set_selected_repos_for_org_variable' )
		->call_ok( agents_set_selected_repos_for_org_variable => org => $missing_org, name => 'GHOJO_TEST', selected_repository_ids => [ 1 ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agents_update_org_variable' )
		->call_ok( agents_update_org_variable => org => $missing_org, current_name => 'GHOJO_TEST', value => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agents_update_repo_variable' )
		->call_ok( agents_update_repo_variable => owner => $owner, repo => $missing_repo, current_name => 'GHOJO_TEST', value => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Agents>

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
