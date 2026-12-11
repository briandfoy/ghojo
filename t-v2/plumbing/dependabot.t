#!perl

=encoding utf8

=head1 NAME

dependabot.t - test Ghojo::Plumbing::Dependabot

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Dependabot>,
then read a repository's Dependabot secrets setup from GitHub.

The tests that read contact GitHub. They use the real test repository
that C<GHOJO_TEST_OWNER> and C<GHOJO_TEST_REPO> name (see F<t-v2/.env>)
and the token from L<Local::TestUtils/api_token>, and fail if there is
no token. They only read; nothing creates, changes, or deletes a
secret. The tests that set something send it to an organization,
enterprise or repository that doesn't exist, so they change nothing.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Dependabot';
my $owner = $ENV{GHOJO_TEST_OWNER};
my $repo  = $ENV{GHOJO_TEST_REPO};

my $missing_org        = 'ghojo-no-such-org';
my $missing_enterprise = 'ghojo-no-such-enterprise';
my @missing_repo       = ( owner => 'briandfoy', repo => 'ghojo-no-such-repo' );

my $secret          = 'Ghojo::Type::Secret';  # nosecret
my $public_key      = 'Ghojo::Type::Secret::PublicKey';
my $runner_settings = 'Ghojo::Type::Repository::DependabotRunnerSettings';
my $alert           = 'Ghojo::Type::Repository::DependabotAlert';

my %implemented = (
	'dependabot/add-selected-repo-to-org-secret'                    => [ 'PUT /orgs/{org}/dependabot/secrets/{secret_name}/repositories/{repository_id}', undef, 204 ],
	'dependabot/create-or-update-org-secret'                        => [ 'PUT /orgs/{org}/dependabot/secrets/{secret_name}', 'empty_object', 201 ],
	'dependabot/create-or-update-repo-secret'                       => [ 'PUT /repos/{owner}/{repo}/dependabot/secrets/{secret_name}', 'empty_object', 201 ],
	'dependabot/delete-org-secret'                                  => [ 'DELETE /orgs/{org}/dependabot/secrets/{secret_name}', undef, 204 ],
	'dependabot/delete-repo-secret'                                 => [ 'DELETE /repos/{owner}/{repo}/dependabot/secrets/{secret_name}', undef, 204 ],
	'dependabot/get-org-public-key'                                 => [ 'GET /orgs/{org}/dependabot/secrets/public-key', $public_key, 200 ],
	'dependabot/get-org-secret'                                     => [ 'GET /orgs/{org}/dependabot/secrets/{secret_name}', $secret, 200 ],
	'dependabot/get-repo-public-key'                                => [ 'GET /repos/{owner}/{repo}/dependabot/secrets/public-key', $public_key, 200 ],
	'dependabot/get-repo-secret'                                    => [ 'GET /repos/{owner}/{repo}/dependabot/secrets/{secret_name}', $secret, 200 ],
	'dependabot/list-org-secrets'                                   => [ 'GET /orgs/{org}/dependabot/secrets', $secret, 200 ],
	'dependabot/list-repo-secrets'                                  => [ 'GET /repos/{owner}/{repo}/dependabot/secrets', $secret, 200 ],
	'dependabot/remove-selected-repo-from-org-secret'               => [ 'DELETE /orgs/{org}/dependabot/secrets/{secret_name}/repositories/{repository_id}', undef, 204 ],
	'dependabot/set-repository-access-default-level'                => [ 'PUT /orgs/{org}/dependabot/repository-access/default-level', undef, 204 ],
	'dependabot/set-repository-access-default-level-for-enterprise' => [ 'PUT /enterprises/{enterprise}/dependabot/repository-access/default-level', undef, 204 ],
	'dependabot/set-repository-runner-settings'                     => [ 'PUT /repos/{owner}/{repo}/dependabot/runner-settings', $runner_settings, 200 ],
	'dependabot/set-selected-repos-for-org-secret'                  => [ 'PUT /orgs/{org}/dependabot/secrets/{secret_name}/repositories', undef, 204 ],
	'dependabot/update-alert'                                       => [ 'PATCH /repos/{owner}/{repo}/dependabot/alerts/{alert_number}', $alert, 200 ],
	'dependabot/update-repository-access-for-enterprise'            => [ 'PATCH /enterprises/{enterprise}/dependabot/repository-access', undef, 204 ],
	'dependabot/update-repository-access-for-org'                   => [ 'PATCH /orgs/{org}/dependabot/repository-access', undef, 204 ],
	);

my @lists = qw(
	dependabot/list-org-secrets
	dependabot/list-repo-secrets
	);

my @creates = qw(
	dependabot/create-or-update-org-secret
	dependabot/create-or-update-repo-secret
	);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

my %any_of = (
	'dependabot/update-alert' => [ [ 'state' ], [ 'assignees' ] ],
	);

my %private_scopes = (
	'dependabot/get-repo-public-key' => [ 'repo' ],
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

The table has all 27 operations in GitHub's C<dependabot> category.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 27, 'has 27 operations';
	is scalar( grep { ! m{\Adependabot/} } @operations ), 0, 'every one is a dependabot operation';
	};

=item * implemented

Each of the 19 implemented operations has its method and path, every
key of a full entry, what it returns, one of its success statuses, and
a C<dependabot> doc link pinned to the API version. It lists each
placeholder in its path as a required path parameter. Only getting a
repository's public key has C<private_scopes>, and only updating an
alert has C<any_of>; each adds that key to the entry.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns, $status ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		my @extra_keys = (
			( $private_scopes{$id} ? 'private_scopes' : () ),
			( $any_of{$id}         ? 'any_of'         : () ),
			);

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, @extra_keys ], "$id has every key";
		is_deeply $endpoint->{private_scopes}, $private_scopes{$id}, "$id private_scopes";
		is_deeply $endpoint->{any_of}, $any_of{$id}, "$id any_of";
		is $endpoint->{returns}, $returns, "$id returns";
		ok scalar( grep { $_ == $status } $endpoint->{success}->@* ), "$id succeeds with $status";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/dependabot/\S+\?apiVersion=2026-03-10#}, "$id docs";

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
creates and 204 when it updates. GitHub's description requires neither
for Dependabot, but an organization secret requires C<visibility>.

=cut

subtest 'creates' => sub {
	foreach my $id ( @creates ) {
		my $endpoint = $class->endpoints->{$id};
		my %body = map { $_->{name} => $_ } grep { $_->{in} eq 'body' } $endpoint->{parameters}->@*;
		ok exists $body{encrypted_value}, "$id takes encrypted_value";
		ok exists $body{key_id}, "$id takes key_id";
		is_deeply $endpoint->{success}, [ 201, 204 ], "$id success statuses";
		}

	my $org = $class->endpoints->{'dependabot/create-or-update-org-secret'};
	my %body = map { $_->{name} => $_ } grep { $_->{in} eq 'body' } $org->{parameters}->@*;
	ok $body{visibility}{required}, 'org secret requires visibility';
	};

=item * success

The operations that get or list succeed with a 200, as do setting a
repository's runner settings, which returns the new settings as JSON,
and updating an alert, which returns the updated alert as JSON.
Creating or updating a secret succeeds with a 201, whose body is an
empty JSON object, or a 204 with no body. The rest succeed with a 204
and no body.

=cut

subtest 'success' => sub {
	my %success = (
		'dependabot/add-selected-repo-to-org-secret'                    => [ 204 ],
		'dependabot/create-or-update-org-secret'                        => [ 201, 204 ],
		'dependabot/create-or-update-repo-secret'                       => [ 201, 204 ],
		'dependabot/delete-org-secret'                                  => [ 204 ],
		'dependabot/delete-repo-secret'                                 => [ 204 ],
		'dependabot/remove-selected-repo-from-org-secret'               => [ 204 ],
		'dependabot/set-repository-access-default-level'                => [ 204 ],
		'dependabot/set-repository-access-default-level-for-enterprise' => [ 204 ],
		'dependabot/set-selected-repos-for-org-secret'                  => [ 204 ],
		'dependabot/update-repository-access-for-enterprise'            => [ 204 ],
		'dependabot/update-repository-access-for-org'                   => [ 204 ],
		);

	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{success}, $success{$id} // [ 200 ], "$id success statuses";
		}

	foreach my $id ( qw(dependabot/set-repository-runner-settings dependabot/update-alert) ) {
		is_deeply
			$class->endpoints->{$id}{media_types},
			{ 200 => [ 'application/json' ] },
			"$id media types";
		}

	foreach my $id ( qw(dependabot/update-repository-access-for-enterprise dependabot/update-repository-access-for-org) ) {
		is $class->endpoints->{$id}{returns}, undef, "$id returns";
		is_deeply $class->endpoints->{$id}{media_types}, { 204 => [] }, "$id media types";
		}

	foreach my $id ( @creates ) {
		is $class->endpoints->{$id}{returns}, 'empty_object', "$id returns";
		is_deeply
			$class->endpoints->{$id}{media_types},
			{ 201 => [ 'application/json' ], 204 => [] },
			"$id media types";
		}
	};

=item * body parameters

The operations that send a body list what goes in it, and which of
those are required. Setting a repository's runner settings requires
only C<runner_type>. Updating an alert or a repository access list
requires no single body value.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'dependabot/create-or-update-org-secret'                        => [ qw(encrypted_value key_id visibility selected_repository_ids) ],
		'dependabot/create-or-update-repo-secret'                       => [ qw(encrypted_value key_id) ],
		'dependabot/set-repository-access-default-level'                => [ qw(default_level) ],
		'dependabot/set-repository-access-default-level-for-enterprise' => [ qw(default_level) ],
		'dependabot/set-repository-runner-settings'                     => [ qw(runner_type runner_labels runner_group) ],
		'dependabot/set-selected-repos-for-org-secret'                  => [ qw(selected_repository_ids) ],
		'dependabot/update-alert'                                       => [ qw(state dismissed_reason dismissed_comment assignees agent_assignment) ],
		'dependabot/update-repository-access-for-enterprise'            => [ qw(repository_ids_to_add repository_ids_to_remove) ],
		'dependabot/update-repository-access-for-org'                   => [ qw(repository_ids_to_add repository_ids_to_remove) ],
		);

	my %required = (
		'dependabot/create-or-update-org-secret'                        => [ qw(visibility) ],
		'dependabot/set-repository-access-default-level'                => [ qw(default_level) ],
		'dependabot/set-repository-access-default-level-for-enterprise' => [ qw(default_level) ],
		'dependabot/set-repository-runner-settings'                     => [ qw(runner_type) ],
		'dependabot/set-selected-repos-for-org-secret'                  => [ qw(selected_repository_ids) ],
		);

	foreach my $id ( sort keys %implemented ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id} // [], "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $required{$id} // [], "$id required body parameters";
		}
	};

=item * scopes

A repository operation needs C<repo>, except getting the public key,
which needs it only for a private repository. An organization secret
operation needs C<admin:org>, and setting an organization's default
access level or updating its repository access list needs
C<write:org>. Updating an alert needs C<security_events>. GitHub names
no scope for setting an enterprise's default access level or updating
its repository access list.

=cut

subtest 'scopes' => sub {
	my %scopes = (
		'dependabot/add-selected-repo-to-org-secret'                    => [ 'admin:org' ],
		'dependabot/create-or-update-org-secret'                        => [ 'admin:org' ],
		'dependabot/create-or-update-repo-secret'                       => [ 'repo' ],
		'dependabot/delete-org-secret'                                  => [ 'admin:org' ],
		'dependabot/delete-repo-secret'                                 => [ 'repo' ],
		'dependabot/get-org-public-key'                                 => [ 'admin:org' ],
		'dependabot/get-org-secret'                                     => [ 'admin:org' ],
		'dependabot/get-repo-public-key'                                => [],
		'dependabot/get-repo-secret'                                    => [ 'repo' ],
		'dependabot/list-org-secrets'                                   => [ 'admin:org' ],
		'dependabot/list-repo-secrets'                                  => [ 'repo' ],
		'dependabot/remove-selected-repo-from-org-secret'               => [ 'admin:org' ],
		'dependabot/set-repository-access-default-level'                => [ 'write:org' ],
		'dependabot/set-repository-access-default-level-for-enterprise' => [],
		'dependabot/set-repository-runner-settings'                     => [ 'repo' ],
		'dependabot/set-selected-repos-for-org-secret'                  => [ 'admin:org' ],
		'dependabot/update-alert'                                       => [ 'security_events' ],
		'dependabot/update-repository-access-for-enterprise'            => [],
		'dependabot/update-repository-access-for-org'                   => [ 'write:org' ],
		);

	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, $scopes{$id}, "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry
and C<stub>, and it lists each placeholder in its path as a required
path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 8, 'has 8 stubs';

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
	require_ok 'Ghojo::Porcelain::Dependabot';
	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( dependabot_get_alert => owner => 'octocat', repo => 'Hello-World', alert_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing values

Setting a default access level without C<default_level>, runner
settings without C<runner_type>, or updating an alert with neither
C<state> nor C<assignees>, returns a L<Ghojo::Error::Validation> and
sends nothing.

=cut

subtest 'missing values' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( dependabot_set_repository_access_default_level => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( dependabot_set_repository_access_default_level_for_enterprise => enterprise => $missing_enterprise )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( dependabot_set_repository_runner_settings => @missing_repo )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( dependabot_update_alert => @missing_repo, alert_number => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( dependabot_update_alert => @missing_repo, alert_number => 1, dismissed_reason => 'tolerable_risk' )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, Ghojo gets the test repository's public key for
Dependabot secrets, and can't find a secret that doesn't exist.
Setting the default access level for an organization or enterprise
that doesn't exist, the runner settings for a repository that doesn't
exist, updating an alert in a repository that doesn't exist, or
updating the repository access list of an organization or enterprise
that doesn't exist, gets a 404 and changes nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'dependabot_get_repo_public_key' )
		->call_ok( dependabot_get_repo_public_key => owner => $owner, repo => $repo )
		->success_isa_ok( 'Ghojo::Type::Secret::PublicKey' )
		->objects_can_ok( [ qw(key key_id) ] )

		->can_call_ok( 'dependabot_get_repo_secret' )
		->call_ok( dependabot_get_repo_secret => owner => $owner, repo => $repo, secret_name => 'GHOJO_NO_SUCH_SECRET_' . time )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'dependabot_set_repository_access_default_level' )
		->call_ok( dependabot_set_repository_access_default_level => org => $missing_org, default_level => 'public' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'dependabot_set_repository_access_default_level_for_enterprise' )
		->call_ok( dependabot_set_repository_access_default_level_for_enterprise => enterprise => $missing_enterprise, default_level => 'public' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'dependabot_set_repository_runner_settings' )
		->call_ok( dependabot_set_repository_runner_settings => @missing_repo, runner_type => 'standard' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'dependabot_update_alert' )
		->call_ok( dependabot_update_alert => @missing_repo, alert_number => 1, state => 'open' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'dependabot_update_repository_access_for_org' )
		->call_ok( dependabot_update_repository_access_for_org => org => $missing_org, repository_ids_to_add => [ 1 ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'dependabot_update_repository_access_for_enterprise' )
		->call_ok( dependabot_update_repository_access_for_enterprise => enterprise => $missing_enterprise, repository_ids_to_add => [ 1 ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Dependabot>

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
