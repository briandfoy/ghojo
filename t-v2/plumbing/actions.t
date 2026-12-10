#!perl

=encoding utf8

=head1 NAME

actions.t - test Ghojo::Plumbing::Actions

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Actions>,
then read a repository's Actions secrets setup from GitHub.

The tests that read contact GitHub. They use the real test repository
that C<GHOJO_TEST_OWNER> and C<GHOJO_TEST_REPO> name (see F<t-v2/.env>)
and the token from L<Local::TestUtils/api_token>, and fail if there is
no token. They only read; nothing creates, changes, or deletes a
secret.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Actions';
my $owner = $ENV{GHOJO_TEST_OWNER};
my $repo  = $ENV{GHOJO_TEST_REPO};

my $secret     = 'Ghojo::Type::Secret';  # nosecret
my $public_key = 'Ghojo::Type::Secret::PublicKey';

my %implemented = (
	'actions/add-selected-repo-to-org-secret'     => [ 'PUT /orgs/{org}/actions/secrets/{secret_name}/repositories/{repository_id}', undef, 204 ],
	'actions/create-or-update-environment-secret' => [ 'PUT /repos/{owner}/{repo}/environments/{environment_name}/secrets/{secret_name}', undef, 201 ],
	'actions/create-or-update-org-secret'         => [ 'PUT /orgs/{org}/actions/secrets/{secret_name}', undef, 201 ],
	'actions/create-or-update-repo-secret'        => [ 'PUT /repos/{owner}/{repo}/actions/secrets/{secret_name}', undef, 201 ],
	'actions/delete-environment-secret'           => [ 'DELETE /repos/{owner}/{repo}/environments/{environment_name}/secrets/{secret_name}', undef, 204 ],
	'actions/delete-org-secret'                   => [ 'DELETE /orgs/{org}/actions/secrets/{secret_name}', undef, 204 ],
	'actions/delete-repo-secret'                  => [ 'DELETE /repos/{owner}/{repo}/actions/secrets/{secret_name}', undef, 204 ],
	'actions/get-environment-public-key'          => [ 'GET /repos/{owner}/{repo}/environments/{environment_name}/secrets/public-key', $public_key, 200 ],
	'actions/get-environment-secret'              => [ 'GET /repos/{owner}/{repo}/environments/{environment_name}/secrets/{secret_name}', $secret, 200 ],
	'actions/get-org-public-key'                  => [ 'GET /orgs/{org}/actions/secrets/public-key', $public_key, 200 ],
	'actions/get-org-secret'                      => [ 'GET /orgs/{org}/actions/secrets/{secret_name}', $secret, 200 ],
	'actions/get-repo-public-key'                 => [ 'GET /repos/{owner}/{repo}/actions/secrets/public-key', $public_key, 200 ],
	'actions/get-repo-secret'                     => [ 'GET /repos/{owner}/{repo}/actions/secrets/{secret_name}', $secret, 200 ],
	'actions/list-environment-secrets'            => [ 'GET /repos/{owner}/{repo}/environments/{environment_name}/secrets', $secret, 200 ],
	'actions/list-org-secrets'                    => [ 'GET /orgs/{org}/actions/secrets', $secret, 200 ],
	'actions/list-repo-organization-secrets'      => [ 'GET /repos/{owner}/{repo}/actions/organization-secrets', $secret, 200 ],
	'actions/list-repo-secrets'                   => [ 'GET /repos/{owner}/{repo}/actions/secrets', $secret, 200 ],
	'actions/remove-selected-repo-from-org-secret' => [ 'DELETE /orgs/{org}/actions/secrets/{secret_name}/repositories/{repository_id}', undef, 204 ],
	'actions/set-selected-repos-for-org-secret'   => [ 'PUT /orgs/{org}/actions/secrets/{secret_name}/repositories', undef, 204 ],
	);

my @lists = qw(
	actions/list-environment-secrets
	actions/list-org-secrets
	actions/list-repo-organization-secrets
	actions/list-repo-secrets
	);

my @creates = qw(
	actions/create-or-update-environment-secret
	actions/create-or-update-org-secret
	actions/create-or-update-repo-secret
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

The table has all 208 operations in GitHub's C<actions> category: 200
whose ids start with C<actions/> and 8 whose ids start with C<oidc/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 208, 'has 208 operations';
	is scalar( grep { m{\Aactions/} } @operations ), 200, 'has 200 actions operations';
	is scalar( grep { m{\Aoidc/} } @operations ), 8, 'has 8 oidc operations';
	};

=item * implemented

Each of the 19 implemented operations has its method and path, every
key of a full entry, what it returns, one of its success statuses, and
an C<actions> doc link pinned to the API version. It lists each
placeholder in its path as a required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns, $status ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns";
		ok scalar( grep { $_ == $status } $endpoint->{success}->@* ), "$id succeeds with $status";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/actions/secrets\?apiVersion=2026-03-10#}, "$id docs";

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
value and the key id as required body parameters, and succeeds with
201 when it creates and 204 when it updates.

=cut

subtest 'creates' => sub {
	foreach my $id ( @creates ) {
		my $endpoint = $class->endpoints->{$id};
		my %body = map { $_->{name} => $_ } grep { $_->{in} eq 'body' } $endpoint->{parameters}->@*;
		ok $body{encrypted_value}{required}, "$id requires encrypted_value";
		ok $body{key_id}{required}, "$id requires key_id";
		is_deeply $endpoint->{success}, [ 201, 204 ], "$id success statuses";
		}

	my $org = $class->endpoints->{'actions/create-or-update-org-secret'};
	my %body = map { $_->{name} => $_ } grep { $_->{in} eq 'body' } $org->{parameters}->@*;
	ok $body{visibility}{required}, 'org secret requires visibility';
	ok ! $body{selected_repository_ids}{required}, 'org secret does not require selected_repository_ids';
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry
and C<stub>, and it lists each placeholder in its path as a required
path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 189, 'has 189 stubs';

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
	require_ok 'Ghojo::Porcelain::Actions';
	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( actions_get_workflow => owner => 'octocat', repo => 'Hello-World', workflow_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * authenticated

With the token, Ghojo gets the test repository's public key for
Actions secrets, and can't find a secret that doesn't exist.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'actions_get_repo_public_key' )
		->call_ok( actions_get_repo_public_key => owner => $owner, repo => $repo )
		->success_isa_ok( 'Ghojo::Type::Secret::PublicKey' )
		->objects_can_ok( [ qw(key key_id) ] )

		->can_call_ok( 'actions_get_repo_secret' )
		->call_ok( actions_get_repo_secret => owner => $owner, repo => $repo, secret_name => 'GHOJO_NO_SUCH_SECRET_' . time )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Actions>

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
