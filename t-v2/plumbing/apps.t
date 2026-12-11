#!perl

=encoding utf8

=head1 NAME

apps.t - test Ghojo::Plumbing::Apps

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Apps>, then
send C<apps/create-from-manifest> a manifest code that doesn't exist,
and ask C<apps/add-repo-to-installation-for-authenticated-user> and
C<apps/remove-repo-from-installation-for-authenticated-user> to add a
repository to, and remove one from, an installation that doesn't
exist.

The other implemented operations get no live test: the C</app/...>
ones, including suspending an installation and updating the app's
webhook configuration, need the app's JWT, which Ghojo can't make;
checking, resetting, scoping or deleting a token or a grant needs the application's client ID and
secret as basic authentication, which Ghojo doesn't send; and revoking
an installation token acts on the token that makes the request.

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

my $class = 'Ghojo::Plumbing::Apps';

my $missing_code            = 'ghojo-no-such-code-' . time;
my $missing_installation_id = 0;

my %implemented = (
	'apps/add-repo-to-installation-for-authenticated-user'       => [ 'PUT /user/installations/{installation_id}/repositories/{repository_id}', undef ],
	'apps/check-token'                                          => [ 'POST /applications/{client_id}/token', 'Ghojo::Type::App::Authorization' ],
	'apps/create-from-manifest'                                  => [ 'POST /app-manifests/{code}/conversions', 'Ghojo::Type::App::FromManifest' ],
	'apps/create-installation-access-token'                      => [ 'POST /app/installations/{installation_id}/access_tokens', 'Ghojo::Type::App::Installation::Token' ],
	'apps/delete-authorization'                                  => [ 'DELETE /applications/{client_id}/grant', undef ],
	'apps/delete-installation'                                   => [ 'DELETE /app/installations/{installation_id}', undef ],
	'apps/delete-token'                                          => [ 'DELETE /applications/{client_id}/token', undef ],
	'apps/redeliver-webhook-delivery'                            => [ 'POST /app/hook/deliveries/{delivery_id}/attempts', 'empty_object' ],
	'apps/remove-repo-from-installation-for-authenticated-user'  => [ 'DELETE /user/installations/{installation_id}/repositories/{repository_id}', undef ],
	'apps/reset-token'                                           => [ 'PATCH /applications/{client_id}/token', 'Ghojo::Type::App::Authorization' ],
	'apps/revoke-installation-access-token'                      => [ 'DELETE /installation/token', undef ],
	'apps/scope-token'                                           => [ 'POST /applications/{client_id}/token/scoped', 'Ghojo::Type::App::Authorization' ],
	'apps/suspend-installation'                                  => [ 'PUT /app/installations/{installation_id}/suspended', undef ],
	'apps/unsuspend-installation'                               => [ 'DELETE /app/installations/{installation_id}/suspended', undef ],
	'apps/update-webhook-config-for-app'                         => [ 'PATCH /app/hook/config', 'Ghojo::Type::Hook::Config' ],
	);

my %any_of = (
	'apps/scope-token' => [ [ 'target' ], [ 'target_id' ] ],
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

The table has all 37 operations whose C<operationId> starts with
C<apps/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 37, 'has 37 operations';
	is scalar( grep { ! m{\Aapps/} } @operations ), 0, 'every one is an apps operation';
	};

=item * implemented

Each of the 15 implemented operations has its method and path, every
key of a full entry, what it returns (C<undef> for one that sends no
body), and an C<apps> doc link pinned to the API version. It doesn't
come in pages, and it lists each placeholder in its path as a required
path parameter. Only scoping a token has C<any_of>, which adds that
key to the entry.

=cut

subtest 'implemented' => sub {
	is scalar keys %implemented, 15, 'has 15 implemented operations';

	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, ( $any_of{$id} ? 'any_of' : () ) ], "$id has every key";
		is_deeply $endpoint->{any_of}, $any_of{$id}, "$id any_of";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/apps/\S+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Checking, resetting and scoping a token, and updating the app's
webhook configuration, succeed with a 200, creating an app or an
installation token with a 201, and asking for a redelivery or deleting
an installation with a 202. Deleting a grant or a token, revoking an
installation token, and suspending or unsuspending an installation
succeed with a 204, and adding a repository to, or removing one from,
an installation with a 204 or a 304.

=cut

subtest 'success' => sub {
	my %success = (
		'apps/add-repo-to-installation-for-authenticated-user'      => [ 204, 304 ],
		'apps/check-token'                                          => [ 200 ],
		'apps/create-from-manifest'                                 => [ 201 ],
		'apps/create-installation-access-token'                     => [ 201 ],
		'apps/delete-authorization'                                 => [ 204 ],
		'apps/delete-installation'                                  => [ 202 ],
		'apps/delete-token'                                         => [ 204 ],
		'apps/redeliver-webhook-delivery'                           => [ 202 ],
		'apps/remove-repo-from-installation-for-authenticated-user' => [ 204, 304 ],
		'apps/reset-token'                                          => [ 200 ],
		'apps/revoke-installation-access-token'                     => [ 204 ],
		'apps/scope-token'                                          => [ 200 ],
		'apps/suspend-installation'                                 => [ 204 ],
		'apps/unsuspend-installation'                               => [ 204 ],
		'apps/update-webhook-config-for-app'                        => [ 200 ],
		);

	foreach my $id ( sort keys %success ) {
		is_deeply $class->endpoints->{$id}{success}, $success{$id}, "$id success statuses";
		}
	};

=item * body parameters

Each implemented operation lists what goes in its body, and which of
those it requires.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'apps/add-repo-to-installation-for-authenticated-user'      => [],
		'apps/check-token'                                        => [ qw(access_token) ],
		'apps/create-from-manifest'                                 => [],
		'apps/create-installation-access-token'                     => [ qw(repositories repository_ids permissions) ],
		'apps/delete-authorization'                                 => [ qw(access_token) ],
		'apps/delete-installation'                                  => [],
		'apps/delete-token'                                         => [ qw(access_token) ],
		'apps/redeliver-webhook-delivery'                           => [],
		'apps/remove-repo-from-installation-for-authenticated-user' => [],
		'apps/reset-token'                                          => [ qw(access_token) ],
		'apps/revoke-installation-access-token'                     => [],
		'apps/scope-token'                                          => [ qw(access_token target target_id repositories repository_ids permissions) ],
		'apps/suspend-installation'                                 => [],
		'apps/unsuspend-installation'                               => [],
		'apps/update-webhook-config-for-app'                        => [ qw(url content_type secret insecure_ssl) ],
		);

	my %required = (
		'apps/add-repo-to-installation-for-authenticated-user'      => [],
		'apps/check-token'                                        => [ qw(access_token) ],
		'apps/create-from-manifest'                                 => [],
		'apps/create-installation-access-token'                     => [],
		'apps/delete-authorization'                                 => [ qw(access_token) ],
		'apps/delete-installation'                                  => [],
		'apps/delete-token'                                         => [ qw(access_token) ],
		'apps/redeliver-webhook-delivery'                           => [],
		'apps/remove-repo-from-installation-for-authenticated-user' => [],
		'apps/reset-token'                                          => [ qw(access_token) ],
		'apps/revoke-installation-access-token'                     => [],
		'apps/scope-token'                                          => [ qw(access_token) ],
		'apps/suspend-installation'                                 => [],
		'apps/unsuspend-installation'                               => [],
		'apps/update-webhook-config-for-app'                        => [],
		);

	foreach my $id ( sort keys %body ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id}, "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $required{$id}, "$id required body parameters";
		}
	};

=item * scopes

Removing a repository from an installation needs the C<repo> scope.
GitHub names no scope for any other implemented operation, so none
lists one.

=cut

subtest 'scopes' => sub {
	my %scopes = (
		'apps/remove-repo-from-installation-for-authenticated-user' => [ 'repo' ],
		);

	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, $scopes{$id} // [], "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, an C<apps> doc link pinned to the API version, and it lists
each placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 22, 'has 22 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/apps/\S+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * list keys

The three lists that GitHub wraps in an object come in pages and name
the key that holds the list.

=cut

subtest 'list keys' => sub {
	my %list_keys = (
		'apps/list-installation-repos-for-authenticated-user' => 'repositories',
		'apps/list-installations-for-authenticated-user'      => 'installations',
		'apps/list-repos-accessible-to-installation'          => 'repositories',
		);

	foreach my $id ( sort keys %list_keys ) {
		my $endpoint = $class->endpoints->{$id};
		ok $endpoint->{pages}, "$id pages";
		is $endpoint->{list_key}, $list_keys{$id}, "$id list_key";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Apps';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( apps_get_repo_installation => owner => 'briandfoy', repo => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing values

Each implemented operation called without one of its required values,
or, for scoping a token, without C<target> or C<target_id>, returns a
L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing values' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( apps_add_repo_to_installation_for_authenticated_user => installation_id => $missing_installation_id )
		->error_isa_ok( 'Ghojo::Error::Validation', 'add-repo-to-installation-for-authenticated-user without repository_id' )

		->call_ok( apps_check_token => client_id => 'Iv1.ghojo' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'check-token without access_token' )

		->call_ok( 'apps_create_from_manifest' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'create-from-manifest without code' )

		->call_ok( apps_create_installation_access_token => repositories => [ 'ghojo' ] )
		->error_isa_ok( 'Ghojo::Error::Validation', 'create-installation-access-token without installation_id' )

		->call_ok( apps_delete_authorization => client_id => 'Iv1.ghojo' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'delete-authorization without access_token' )

		->call_ok( 'apps_delete_installation' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'delete-installation without installation_id' )

		->call_ok( apps_delete_token => client_id => 'Iv1.ghojo' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'delete-token without access_token' )

		->call_ok( 'apps_redeliver_webhook_delivery' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'redeliver-webhook-delivery without delivery_id' )

		->call_ok( apps_remove_repo_from_installation_for_authenticated_user => installation_id => $missing_installation_id )
		->error_isa_ok( 'Ghojo::Error::Validation', 'remove-repo-from-installation-for-authenticated-user without repository_id' )

		->call_ok( apps_reset_token => client_id => 'Iv1.ghojo' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'reset-token without access_token' )

		->call_ok( apps_scope_token => client_id => 'Iv1.ghojo', target => 'octocat' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'scope-token without access_token' )

		->call_ok( apps_scope_token => client_id => 'Iv1.ghojo', access_token => 'ghojo-no-such-token' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'scope-token without target or target_id' )

		->call_ok( 'apps_suspend_installation' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'suspend-installation without installation_id' )

		->call_ok( 'apps_unsuspend_installation' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'unsuspend-installation without installation_id' );
	};

=item * authenticated

With the token, creating an app from a manifest code that doesn't
exist, and adding a repository to, or removing one from, an
installation that doesn't exist, each get a 404, and change nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'apps_create_from_manifest' )
		->call_ok( apps_create_from_manifest => code => $missing_code )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'apps_add_repo_to_installation_for_authenticated_user' )
		->call_ok( apps_add_repo_to_installation_for_authenticated_user => installation_id => $missing_installation_id, repository_id => 0 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'apps_remove_repo_from_installation_for_authenticated_user' )
		->call_ok( apps_remove_repo_from_installation_for_authenticated_user => installation_id => $missing_installation_id, repository_id => 0 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Apps>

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
