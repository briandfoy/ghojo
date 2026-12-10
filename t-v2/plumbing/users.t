#!perl

=encoding utf8

=head1 NAME

users.t - test Ghojo::Plumbing::Users

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Users>, then
fetch users from GitHub.

The tests that fetch contact GitHub. They look up the real test account
that C<GHOJO_TEST_OWNER> names (see F<t-v2/.env>). The authenticated
ones use the token from L<Local::TestUtils/api_token>, and fail if
there is no token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Users';
my $owner = $ENV{GHOJO_TEST_OWNER};

my %implemented = (
	'users/block'                                         => [ 'PUT /user/blocks/{username}',                                   undef ],
	'users/check-blocked'                                 => [ 'GET /user/blocks/{username}',                                   'boolean' ],
	'users/check-following-for-user'                      => [ 'GET /users/{username}/following/{target_user}',                 'boolean' ],
	'users/check-person-is-followed-by-authenticated'     => [ 'GET /user/following/{username}',                                'boolean' ],
	'users/create-gpg-key-for-authenticated-user'         => [ 'POST /user/gpg_keys',                                           'Ghojo::Type::User::GPGKey' ],
	'users/create-issue-type-for-authenticated-user'      => [ 'POST /user/issue-types',                                        'Ghojo::Type::Organization::IssueType' ],
	'users/create-public-ssh-key-for-authenticated-user'  => [ 'POST /user/keys',                                               'Ghojo::Type::User::SSHKey' ],
	'users/create-ssh-signing-key-for-authenticated-user' => [ 'POST /user/ssh_signing_keys',                                   'Ghojo::Type::User::SSHSigningKey' ],
	'users/delete-attestations-bulk'                      => [ 'POST /users/{username}/attestations/delete-request',            undef ],
	'users/delete-attestations-by-id'                     => [ 'DELETE /users/{username}/attestations/{attestation_id}',        undef ],
	'users/delete-attestations-by-subject-digest'         => [ 'DELETE /users/{username}/attestations/digest/{subject_digest}', undef ],
	'users/delete-email-for-authenticated-user'           => [ 'DELETE /user/emails',                                           undef ],
	'users/delete-gpg-key-for-authenticated-user'         => [ 'DELETE /user/gpg_keys/{gpg_key_id}',                            undef ],
	'users/delete-issue-field-for-authenticated-user'     => [ 'DELETE /user/issue-fields/{issue_field_id}',                    undef ],
	'users/delete-issue-type-for-authenticated-user'      => [ 'DELETE /user/issue-types/{issue_type_id}',                      undef ],
	'users/delete-public-ssh-key-for-authenticated-user'  => [ 'DELETE /user/keys/{key_id}',                                    undef ],
	'users/delete-social-account-for-authenticated-user'  => [ 'DELETE /user/social_accounts',                                  undef ],
	'users/delete-ssh-signing-key-for-authenticated-user' => [ 'DELETE /user/ssh_signing_keys/{ssh_signing_key_id}',            undef ],
	'users/follow'                                        => [ 'PUT /user/following/{username}',                                undef ],
	'users/get-authenticated'                             => [ 'GET /user',                                                     'Ghojo::Type::User' ],
	'users/get-by-id'                                     => [ 'GET /user/{account_id}',                                        'Ghojo::Type::User' ],
	'users/get-by-username'                               => [ 'GET /users/{username}',                                         'Ghojo::Type::User' ],
	'users/get-gpg-key-for-authenticated-user'            => [ 'GET /user/gpg_keys/{gpg_key_id}',                               'Ghojo::Type::User::GPGKey' ],
	'users/get-public-ssh-key-for-authenticated-user'     => [ 'GET /user/keys/{key_id}',                                       'Ghojo::Type::User::SSHKey' ],
	'users/get-ssh-signing-key-for-authenticated-user'    => [ 'GET /user/ssh_signing_keys/{ssh_signing_key_id}',               'Ghojo::Type::User::SSHSigningKey' ],
	'users/unblock'                                       => [ 'DELETE /user/blocks/{username}',                                undef ],
	'users/unfollow'                                      => [ 'DELETE /user/following/{username}',                             undef ],
	'users/update-authenticated'                          => [ 'PATCH /user',                                                   'Ghojo::Type::User' ],
	'users/update-issue-type-for-authenticated-user'      => [ 'PUT /user/issue-types/{issue_type_id}',                         'Ghojo::Type::Organization::IssueType' ],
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

The table has all 55 operations in GitHub's C<users> category.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 55, 'has 55 operations';
	is scalar( grep { ! m{\Ausers/} } @operations ), 0, 'every one is a users operation';
	};

=item * implemented

Each of the 29 implemented operations has its method and path, every
key of a full entry, and a C<users> doc link pinned to the API version.
It returns its type, C<undef> when it answers with no body, or
C<boolean> when it answers yes or no. It succeeds with a 200, 201, or
204, a yes-or-no operation also succeeds with a 404, it lists each
placeholder in its path as a required path parameter, and every
parameter goes in the path or the body.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		my( $method_path, $returns ) = $implemented{$id}->@*;

		is "$endpoint->{method} $endpoint->{path}", $method_path, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns " . ( $returns // 'nothing' );
		ok scalar( grep { $_ == 200 or $_ == 201 or $_ == 204 } $endpoint->{success}->@* ), "$id succeeds with 200, 201, or 204";
		ok scalar( grep { $_ == 404 } $endpoint->{success}->@* ), "$id succeeds with 404"
			if ( $returns // '' ) eq 'boolean';
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/users/\S+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		is scalar( grep { $_->{in} ne 'path' and $_->{in} ne 'body' } $endpoint->{parameters}->@* ), 0,
			"$id parameters go in the path or the body";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry
and C<stub>, and it lists each placeholder in its path as a required
path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 26, 'has 26 stubs';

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
	require_ok 'Ghojo::Porcelain::Users';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( users_get_context_for_user => username => 'octocat' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * unauthenticated

Without a token, Ghojo gets the test account by username and by id,
can't find a user that doesn't exist, and can't get the authenticated
user.

=cut

subtest 'unauthenticated' => sub {
	my $id;
	Local::Test::Ghojo->new
		->ghojo_ok

		->can_call_ok( 'users_get_by_username' )
		->call_ok( users_get_by_username => username => $owner )
		->user_is( $owner )

		->success_isa_ok( 'Ghojo::Type::User' )
		->interstitial( sub ( $ghojo, $result ) {
			$id = $result->objects->first->id;
			}, 'got the user id' )

		->can_call_ok( 'users_get_by_id' )
		->call_ok( users_get_by_id => account_id => $id )
		->user_is( $owner )

		->call_ok( users_get_by_username => username => 'ghojo-no-such-user-' . time )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'users_get_authenticated' )
		->call_ok( 'users_get_authenticated' )
		->error_isa_ok( 'Ghojo::Error::NeedsAuth' )
		->http_status_is( 401 );
	};

=item * authenticated

With the token, Ghojo gets the authenticated user, which is the test
account, and gets the test account by username and by id.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	my $id;
	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'users_get_authenticated' )
		->call_ok( 'users_get_authenticated' )
		->user_is( $owner )

		->success_isa_ok( 'Ghojo::Type::User' )
		->interstitial( sub ( $ghojo, $result ) {
			$id = $result->objects->first->id;
			}, 'got the user id' )

		->can_call_ok( 'users_get_by_username' )
		->call_ok( users_get_by_username => username => $owner )
		->user_is( $owner )

		->can_call_ok( 'users_get_by_id' )
		->call_ok( users_get_by_id => account_id => $id )
		->user_is( $owner );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Users>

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
