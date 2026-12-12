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

my $no_digest = 'sha256:' . '0' x 64;

my %implemented = (
	'users/add-email-for-authenticated-user'              => [ 'POST /user/emails',                                             'Ghojo::Type::User::Email' ],
	'users/add-social-account-for-authenticated-user'     => [ 'POST /user/social_accounts',                                    'Ghojo::Type::User::SocialAccount' ],
	'users/block'                                         => [ 'PUT /user/blocks/{username}',                                   undef ],
	'users/check-blocked'                                 => [ 'GET /user/blocks/{username}',                                   'boolean' ],
	'users/check-following-for-user'                      => [ 'GET /users/{username}/following/{target_user}',                 'boolean' ],
	'users/check-person-is-followed-by-authenticated'     => [ 'GET /user/following/{username}',                                'boolean' ],
	'users/create-gpg-key-for-authenticated-user'         => [ 'POST /user/gpg_keys',                                           'Ghojo::Type::User::GPGKey' ],
	'users/create-issue-field-for-authenticated-user'     => [ 'POST /user/issue-fields',                                       'Ghojo::Type::User::IssueField' ],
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
	'users/get-context-for-user'                          => [ 'GET /users/{username}/hovercard',                               'Ghojo::Type::User::Hovercard' ],
	'users/get-gpg-key-for-authenticated-user'            => [ 'GET /user/gpg_keys/{gpg_key_id}',                               'Ghojo::Type::User::GPGKey' ],
	'users/get-public-ssh-key-for-authenticated-user'     => [ 'GET /user/keys/{key_id}',                                       'Ghojo::Type::User::SSHKey' ],
	'users/get-ssh-signing-key-for-authenticated-user'    => [ 'GET /user/ssh_signing_keys/{ssh_signing_key_id}',               'Ghojo::Type::User::SSHSigningKey' ],
	'users/list-attestations-bulk'                        => [ 'POST /users/{username}/attestations/bulk-list',                 'Ghojo::Type::Attestation::BulkList' ],
	'users/list-issue-fields-for-authenticated-user'      => [ 'GET /user/issue-fields',                                        'Ghojo::Type::User::IssueField' ],
	'users/list-issue-types-for-authenticated-user'       => [ 'GET /user/issue-types',                                         'Ghojo::Type::Organization::IssueType' ],
	'users/set-primary-email-visibility-for-authenticated-user' => [ 'PATCH /user/email/visibility',                            'Ghojo::Type::User::Email' ],
	'users/unblock'                                       => [ 'DELETE /user/blocks/{username}',                                undef ],
	'users/unfollow'                                      => [ 'DELETE /user/following/{username}',                             undef ],
	'users/update-authenticated'                          => [ 'PATCH /user',                                                   'Ghojo::Type::User' ],
	'users/update-issue-field-for-authenticated-user'     => [ 'PATCH /user/issue-fields/{issue_field_id}',                     'Ghojo::Type::User::IssueField' ],
	'users/update-issue-type-for-authenticated-user'      => [ 'PUT /user/issue-types/{issue_type_id}',                         'Ghojo::Type::Organization::IssueType' ],
	);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

my %one_of = (
	'users/delete-attestations-bulk' => [ [ 'subject_digests' ], [ 'attestation_ids' ] ],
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

The table has all 55 operations in GitHub's C<users> category.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 55, 'has 55 operations';
	is scalar( grep { ! m{\Ausers/} } @operations ), 0, 'every one is a users operation';
	};

=item * implemented

Each of the 38 implemented operations has its method and path, every
key of a full entry, and a C<users> doc link pinned to the API version.
It returns its type, C<undef> when it answers with no body, or
C<boolean> when it answers yes or no. It succeeds with a 200, 201, or
204, a yes-or-no operation also succeeds with a 404, it lists each
placeholder in its path as a required path parameter, and every
parameter goes in the path or the body, except that listing
attestations in bulk also takes C<per_page>, C<before> and C<after> in
the query and comes in pages, and getting a user's hovercard also
takes C<subject_type> and C<subject_id> in the query, neither of them
required. Only deleting attestations in bulk has C<one_of>, which adds
that key to the entry.

=cut

subtest 'implemented' => sub {
	is scalar keys %implemented, 38, 'has 38 implemented operations';

	my %has_query = map { $_ => 1 } qw(users/get-context-for-user users/list-attestations-bulk);

	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		my( $method_path, $returns ) = $implemented{$id}->@*;

		is "$endpoint->{method} $endpoint->{path}", $method_path, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, ( $one_of{$id} ? 'one_of' : () ) ], "$id has every key";
		is_deeply $endpoint->{one_of}, $one_of{$id}, "$id one_of";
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
		next if $has_query{$id};
		is scalar( grep { $_->{in} ne 'path' and $_->{in} ne 'body' } $endpoint->{parameters}->@* ), 0,
			"$id parameters go in the path or the body";
		}

	my $bulk = $class->endpoints->{'users/list-attestations-bulk'};
	is_deeply
		[ map { $_->{name} } grep { $_->{in} eq 'query' } $bulk->{parameters}->@* ],
		[ qw(per_page before after) ],
		'users/list-attestations-bulk query parameters';
	ok $bulk->{pages}, 'users/list-attestations-bulk comes in pages';
	ok ! defined $bulk->{list_key}, 'users/list-attestations-bulk has no list_key';

	my @hovercard = grep { $_->{in} eq 'query' } $class->endpoints->{'users/get-context-for-user'}{parameters}->@*;
	is_deeply [ map { $_->{name} } @hovercard ], [ qw(subject_type subject_id) ], 'users/get-context-for-user query parameters';
	is scalar( grep { $_->{required} } @hovercard ), 0, 'users/get-context-for-user requires no query parameters';
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry
and C<stub>, and it lists each placeholder in its path as a required
path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 17, 'has 17 stubs';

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

=item * success

Each implemented operation lists the statuses that mean it worked.
Unless listed here, that is only a 200.

=cut

subtest 'success' => sub {
	my %success = (
		'users/add-email-for-authenticated-user'              => [ 201, 304 ],
		'users/add-social-account-for-authenticated-user'     => [ 201, 304 ],
		'users/block'                                         => [ 204, 304 ],
		'users/check-blocked'                                 => [ 204, 304, 404 ],
		'users/check-following-for-user'                      => [ 204, 404 ],
		'users/check-person-is-followed-by-authenticated'     => [ 204, 304, 404 ],
		'users/create-gpg-key-for-authenticated-user'         => [ 201, 304 ],
		'users/create-public-ssh-key-for-authenticated-user'  => [ 201, 304 ],
		'users/create-ssh-signing-key-for-authenticated-user' => [ 201, 304 ],
		'users/delete-attestations-by-id'                     => [ 200, 204 ],
		'users/delete-attestations-by-subject-digest'         => [ 200, 204 ],
		'users/delete-email-for-authenticated-user'           => [ 204, 304 ],
		'users/delete-gpg-key-for-authenticated-user'         => [ 204, 304 ],
		'users/delete-issue-field-for-authenticated-user'     => [ 204 ],
		'users/delete-issue-type-for-authenticated-user'      => [ 204 ],
		'users/delete-public-ssh-key-for-authenticated-user'  => [ 204, 304 ],
		'users/delete-social-account-for-authenticated-user'  => [ 204, 304 ],
		'users/delete-ssh-signing-key-for-authenticated-user' => [ 204, 304 ],
		'users/follow'                                        => [ 204, 304 ],
		'users/get-authenticated'                             => [ 200, 304 ],
		'users/get-gpg-key-for-authenticated-user'            => [ 200, 304 ],
		'users/get-public-ssh-key-for-authenticated-user'     => [ 200, 304 ],
		'users/get-ssh-signing-key-for-authenticated-user'    => [ 200, 304 ],
		'users/set-primary-email-visibility-for-authenticated-user' => [ 200, 304 ],
		'users/unblock'                                       => [ 204, 304 ],
		'users/unfollow'                                      => [ 204, 304 ],
		'users/update-authenticated'                          => [ 200, 304 ],
		);

	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{success}, $success{$id} // [ 200 ], "$id success";
		}
	};

=item * media types

Getting a user's hovercard and listing the token user's issue fields
or issue types each answer a 200 with JSON. None comes in pages or is
wrapped in an object: the hovercard is one object, and each list is a
bare list.

=cut

subtest 'media types' => sub {
	foreach my $id ( qw(
		users/get-context-for-user
		users/list-issue-fields-for-authenticated-user
		users/list-issue-types-for-authenticated-user
		) ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply $endpoint->{media_types}, { 200 => [ 'application/json' ] }, "$id media types";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		ok ! defined $endpoint->{list_key}, "$id has no list_key";
		}
	};

=item * body parameters

The implemented operations that send a body list what goes in it, and
which of those are required.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'users/add-email-for-authenticated-user'              => [ qw(emails) ],
		'users/add-social-account-for-authenticated-user'     => [ qw(account_urls) ],
		'users/create-gpg-key-for-authenticated-user'         => [ qw(armored_public_key name) ],
		'users/create-issue-field-for-authenticated-user'     => [ qw(name description data_type visibility options) ],
		'users/create-issue-type-for-authenticated-user'      => [ qw(name is_enabled description color) ],
		'users/create-public-ssh-key-for-authenticated-user'  => [ qw(key title) ],
		'users/create-ssh-signing-key-for-authenticated-user' => [ qw(key title) ],
		'users/delete-attestations-bulk'                      => [ qw(subject_digests attestation_ids) ],
		'users/delete-email-for-authenticated-user'           => [ qw(emails) ],
		'users/delete-social-account-for-authenticated-user'  => [ qw(account_urls) ],
		'users/list-attestations-bulk'                        => [ qw(subject_digests predicate_type) ],
		'users/set-primary-email-visibility-for-authenticated-user' => [ qw(visibility) ],
		'users/update-authenticated'                          => [ qw(name email blog twitter_username company location hireable bio) ],
		'users/update-issue-field-for-authenticated-user'     => [ qw(name description visibility options) ],
		'users/update-issue-type-for-authenticated-user'      => [ qw(name is_enabled description color) ],
		);

	my %required = (
		'users/add-email-for-authenticated-user'              => [ qw(emails) ],
		'users/add-social-account-for-authenticated-user'     => [ qw(account_urls) ],
		'users/create-gpg-key-for-authenticated-user'         => [ qw(armored_public_key) ],
		'users/create-issue-field-for-authenticated-user'     => [ qw(name data_type) ],
		'users/create-issue-type-for-authenticated-user'      => [ qw(name is_enabled) ],
		'users/create-public-ssh-key-for-authenticated-user'  => [ qw(key) ],
		'users/create-ssh-signing-key-for-authenticated-user' => [ qw(key) ],
		'users/delete-email-for-authenticated-user'           => [ qw(emails) ],
		'users/delete-social-account-for-authenticated-user'  => [ qw(account_urls) ],
		'users/list-attestations-bulk'                        => [ qw(subject_digests) ],
		'users/set-primary-email-visibility-for-authenticated-user' => [ qw(visibility) ],
		'users/update-issue-type-for-authenticated-user'      => [ qw(name is_enabled) ],
		);

	foreach my $id ( sort keys %implemented ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id} // [], "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $required{$id} // [], "$id required body parameters";
		}
	};

=item * scopes

Each implemented operation lists the classic token scopes it needs.
Unless listed here, it needs none.

=cut

subtest 'scopes' => sub {
	my %scopes = (
		'users/add-email-for-authenticated-user'              => [ 'user' ],
		'users/add-social-account-for-authenticated-user'     => [ 'user' ],
		'users/create-gpg-key-for-authenticated-user'         => [ 'write:gpg_key' ],
		'users/create-issue-field-for-authenticated-user'     => [ 'user' ],
		'users/create-issue-type-for-authenticated-user'      => [ 'user' ],
		'users/create-public-ssh-key-for-authenticated-user'  => [ 'write:public_key' ],
		'users/create-ssh-signing-key-for-authenticated-user' => [ 'write:ssh_signing_key' ],
		'users/delete-email-for-authenticated-user'           => [ 'user' ],
		'users/delete-gpg-key-for-authenticated-user'         => [ 'admin:gpg_key' ],
		'users/delete-issue-field-for-authenticated-user'     => [ 'user' ],
		'users/delete-issue-type-for-authenticated-user'      => [ 'user' ],
		'users/delete-public-ssh-key-for-authenticated-user'  => [ 'admin:public_key' ],
		'users/delete-social-account-for-authenticated-user'  => [ 'user' ],
		'users/delete-ssh-signing-key-for-authenticated-user' => [ 'admin:ssh_signing_key' ],
		'users/follow'                                        => [ 'user:follow' ],
		'users/get-context-for-user'                          => [ 'repo' ],
		'users/get-gpg-key-for-authenticated-user'            => [ 'read:gpg_key' ],
		'users/get-public-ssh-key-for-authenticated-user'     => [ 'read:public_key' ],
		'users/get-ssh-signing-key-for-authenticated-user'    => [ 'read:ssh_signing_key' ],
		'users/list-issue-fields-for-authenticated-user'      => [ 'read:user' ],
		'users/list-issue-types-for-authenticated-user'       => [ 'read:user' ],
		'users/unfollow'                                      => [ 'user:follow' ],
		'users/update-issue-field-for-authenticated-user'     => [ 'user' ],
		'users/update-issue-type-for-authenticated-user'      => [ 'user' ],
		);

	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, $scopes{$id} // [], "$id scopes";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>. Adding email
addresses, adding social accounts, creating an issue field, listing
attestations in bulk, or setting the primary email's visibility
without a required body value is a failure with
L<Ghojo::Error::Validation>, and sends nothing.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Users';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( 'users_list' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' )

		->can_call_ok( 'users_add_email_for_authenticated_user' )
		->call_ok( 'users_add_email_for_authenticated_user' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->can_call_ok( 'users_add_social_account_for_authenticated_user' )
		->call_ok( 'users_add_social_account_for_authenticated_user' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->can_call_ok( 'users_create_issue_field_for_authenticated_user' )
		->call_ok( users_create_issue_field_for_authenticated_user => name => 'Priority' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->can_call_ok( 'users_list_attestations_bulk' )
		->call_ok( users_list_attestations_bulk => username => 'octocat' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->can_call_ok( 'users_set_primary_email_visibility_for_authenticated_user' )
		->call_ok( 'users_set_primary_email_visibility_for_authenticated_user' )
		->error_isa_ok( 'Ghojo::Error::Validation' );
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
account, and gets the test account by username and by id. Listing the
test account's attestations for a digest that nothing has gets a
L<Ghojo::Error::NotFound>, because GitHub answers 404 when none of the
digests has an attestation. It only reads, so it changes nothing.
Updating the token user's issue field with id 0, which no issue field
has, gets a L<Ghojo::Error::NotFound>, so it changes nothing either.
Getting the hovercard of a user that doesn't exist gets a
L<Ghojo::Error::NotFound>.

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
		->user_is( $owner )

		->can_call_ok( 'users_list_attestations_bulk' )
		->call_ok( users_list_attestations_bulk => username => $owner, subject_digests => [ $no_digest ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'users_update_issue_field_for_authenticated_user' )
		->call_ok( users_update_issue_field_for_authenticated_user => issue_field_id => 0, name => 'ghojo-no-such-field' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'users_get_context_for_user' )
		->call_ok( users_get_context_for_user => username => 'ghojo-no-such-user' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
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
