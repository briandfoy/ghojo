package Ghojo::Plumbing::Users;
use v5.40;

my %Endpoints = (
	'users/add-email-for-authenticated-user' => {
		method  => 'POST',
		path    => '/user/emails',
		stub    => true,
		summary => 'Add an email address for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#add-an-email-address-for-the-authenticated-user',
		},
	'users/add-social-account-for-authenticated-user' => {
		method  => 'POST',
		path    => '/user/social_accounts',
		stub    => true,
		summary => 'Add social accounts for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/social-accounts?apiVersion=2026-03-10#add-social-accounts-for-the-authenticated-user',
		},
	'users/block' => {
		method  => 'PUT',
		path    => '/user/blocks/{username}',
		stub    => true,
		summary => 'Block a user',
		docs    => 'https://docs.github.com/rest/users/blocking?apiVersion=2026-03-10#block-a-user',
		},
	'users/check-blocked' => {
		method  => 'GET',
		path    => '/user/blocks/{username}',
		stub    => true,
		summary => 'Check if a user is blocked by the authenticated user',
		docs    => 'https://docs.github.com/rest/users/blocking?apiVersion=2026-03-10#check-if-a-user-is-blocked-by-the-authenticated-user',
		},
	'users/check-following-for-user' => {
		method  => 'GET',
		path    => '/users/{username}/following/{target_user}',
		stub    => true,
		summary => 'Check if a user follows another user',
		docs    => 'https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#check-if-a-user-follows-another-user',
		},
	'users/check-person-is-followed-by-authenticated' => {
		method  => 'GET',
		path    => '/user/following/{username}',
		stub    => true,
		summary => 'Check if a person is followed by the authenticated user',
		docs    => 'https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#check-if-a-person-is-followed-by-the-authenticated-user',
		},
	'users/create-gpg-key-for-authenticated-user' => {
		method  => 'POST',
		path    => '/user/gpg_keys',
		stub    => true,
		summary => 'Create a GPG key for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#create-a-gpg-key-for-the-authenticated-user',
		},
	'users/create-issue-field-for-authenticated-user' => {
		method  => 'POST',
		path    => '/user/issue-fields',
		stub    => true,
		summary => 'Create an issue field',
		docs    => 'https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#create-an-issue-field',
		},
	'users/create-issue-type-for-authenticated-user' => {
		method  => 'POST',
		path    => '/user/issue-types',
		stub    => true,
		summary => 'Create an issue type',
		docs    => 'https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#create-an-issue-type',
		},
	'users/create-public-ssh-key-for-authenticated-user' => {
		method  => 'POST',
		path    => '/user/keys',
		stub    => true,
		summary => 'Create a public SSH key for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#create-a-public-ssh-key-for-the-authenticated-user',
		},
	'users/create-ssh-signing-key-for-authenticated-user' => {
		method  => 'POST',
		path    => '/user/ssh_signing_keys',
		stub    => true,
		summary => 'Create a SSH signing key for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#create-a-ssh-signing-key-for-the-authenticated-user',
		},
	'users/delete-attestations-bulk' => {
		method  => 'POST',
		path    => '/users/{username}/attestations/delete-request',
		stub    => true,
		summary => 'Delete attestations in bulk',
		docs    => 'https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#delete-attestations-in-bulk',
		},
	'users/delete-attestations-by-id' => {
		method  => 'DELETE',
		path    => '/users/{username}/attestations/{attestation_id}',
		stub    => true,
		summary => 'Delete attestations by ID',
		docs    => 'https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#delete-attestations-by-id',
		},
	'users/delete-attestations-by-subject-digest' => {
		method  => 'DELETE',
		path    => '/users/{username}/attestations/digest/{subject_digest}',
		stub    => true,
		summary => 'Delete attestations by subject digest',
		docs    => 'https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#delete-attestations-by-subject-digest',
		},
	'users/delete-email-for-authenticated-user' => {
		method  => 'DELETE',
		path    => '/user/emails',
		stub    => true,
		summary => 'Delete an email address for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#delete-an-email-address-for-the-authenticated-user',
		},
	'users/delete-gpg-key-for-authenticated-user' => {
		method  => 'DELETE',
		path    => '/user/gpg_keys/{gpg_key_id}',
		stub    => true,
		summary => 'Delete a GPG key for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#delete-a-gpg-key-for-the-authenticated-user',
		},
	'users/delete-issue-field-for-authenticated-user' => {
		method  => 'DELETE',
		path    => '/user/issue-fields/{issue_field_id}',
		stub    => true,
		summary => 'Delete an issue field',
		docs    => 'https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#delete-an-issue-field',
		},
	'users/delete-issue-type-for-authenticated-user' => {
		method  => 'DELETE',
		path    => '/user/issue-types/{issue_type_id}',
		stub    => true,
		summary => 'Delete an issue type',
		docs    => 'https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#delete-an-issue-type',
		},
	'users/delete-public-ssh-key-for-authenticated-user' => {
		method  => 'DELETE',
		path    => '/user/keys/{key_id}',
		stub    => true,
		summary => 'Delete a public SSH key for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#delete-a-public-ssh-key-for-the-authenticated-user',
		},
	'users/delete-social-account-for-authenticated-user' => {
		method  => 'DELETE',
		path    => '/user/social_accounts',
		stub    => true,
		summary => 'Delete social accounts for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/social-accounts?apiVersion=2026-03-10#delete-social-accounts-for-the-authenticated-user',
		},
	'users/delete-ssh-signing-key-for-authenticated-user' => {
		method  => 'DELETE',
		path    => '/user/ssh_signing_keys/{ssh_signing_key_id}',
		stub    => true,
		summary => 'Delete an SSH signing key for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#delete-an-ssh-signing-key-for-the-authenticated-user',
		},
	'users/follow' => {
		method  => 'PUT',
		path    => '/user/following/{username}',
		stub    => true,
		summary => 'Follow a user',
		docs    => 'https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#follow-a-user',
		},
	'users/get-authenticated' => {
		method      => 'GET',
		path        => '/user',
		parameters  => [],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'Get the authenticated user',
		docs        => 'https://docs.github.com/rest/users/users?apiVersion=2026-03-10#get-the-authenticated-user',
		},
	'users/get-by-id' => {
		method      => 'GET',
		path        => '/user/{account_id}',
		parameters  => [
			{ name => 'account_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'Get a user using their ID',
		docs        => 'https://docs.github.com/rest/users/users?apiVersion=2026-03-10#get-a-user-using-their-id',
		},
	'users/get-by-username' => {
		method      => 'GET',
		path        => '/users/{username}',
		parameters  => [
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'Get a user',
		docs        => 'https://docs.github.com/rest/users/users?apiVersion=2026-03-10#get-a-user',
		},
	'users/get-context-for-user' => {
		method  => 'GET',
		path    => '/users/{username}/hovercard',
		stub    => true,
		summary => 'Get contextual information for a user',
		docs    => 'https://docs.github.com/rest/users/users?apiVersion=2026-03-10#get-contextual-information-for-a-user',
		},
	'users/get-gpg-key-for-authenticated-user' => {
		method  => 'GET',
		path    => '/user/gpg_keys/{gpg_key_id}',
		stub    => true,
		summary => 'Get a GPG key for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#get-a-gpg-key-for-the-authenticated-user',
		},
	'users/get-public-ssh-key-for-authenticated-user' => {
		method  => 'GET',
		path    => '/user/keys/{key_id}',
		stub    => true,
		summary => 'Get a public SSH key for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#get-a-public-ssh-key-for-the-authenticated-user',
		},
	'users/get-ssh-signing-key-for-authenticated-user' => {
		method  => 'GET',
		path    => '/user/ssh_signing_keys/{ssh_signing_key_id}',
		stub    => true,
		summary => 'Get an SSH signing key for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#get-an-ssh-signing-key-for-the-authenticated-user',
		},
	'users/list' => {
		method  => 'GET',
		path    => '/users',
		stub    => true,
		summary => 'List users',
		docs    => 'https://docs.github.com/rest/users/users?apiVersion=2026-03-10#list-users',
		},
	'users/list-attestations' => {
		method  => 'GET',
		path    => '/users/{username}/attestations/{subject_digest}',
		stub    => true,
		summary => 'List attestations',
		docs    => 'https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#list-attestations',
		},
	'users/list-attestations-bulk' => {
		method  => 'POST',
		path    => '/users/{username}/attestations/bulk-list',
		stub    => true,
		summary => 'List attestations by bulk subject digests',
		docs    => 'https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#list-attestations-by-bulk-subject-digests',
		},
	'users/list-blocked-by-authenticated-user' => {
		method  => 'GET',
		path    => '/user/blocks',
		stub    => true,
		summary => 'List users blocked by the authenticated user',
		docs    => 'https://docs.github.com/rest/users/blocking?apiVersion=2026-03-10#list-users-blocked-by-the-authenticated-user',
		},
	'users/list-emails-for-authenticated-user' => {
		method  => 'GET',
		path    => '/user/emails',
		stub    => true,
		summary => 'List email addresses for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#list-email-addresses-for-the-authenticated-user',
		},
	'users/list-followed-by-authenticated-user' => {
		method  => 'GET',
		path    => '/user/following',
		stub    => true,
		summary => 'List the people the authenticated user follows',
		docs    => 'https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#list-the-people-the-authenticated-user-follows',
		},
	'users/list-followers-for-authenticated-user' => {
		method  => 'GET',
		path    => '/user/followers',
		stub    => true,
		summary => 'List followers of the authenticated user',
		docs    => 'https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#list-followers-of-the-authenticated-user',
		},
	'users/list-followers-for-user' => {
		method  => 'GET',
		path    => '/users/{username}/followers',
		stub    => true,
		summary => 'List followers of a user',
		docs    => 'https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#list-followers-of-a-user',
		},
	'users/list-following-for-user' => {
		method  => 'GET',
		path    => '/users/{username}/following',
		stub    => true,
		summary => 'List the people a user follows',
		docs    => 'https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#list-the-people-a-user-follows',
		},
	'users/list-gpg-keys-for-authenticated-user' => {
		method  => 'GET',
		path    => '/user/gpg_keys',
		stub    => true,
		summary => 'List GPG keys for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#list-gpg-keys-for-the-authenticated-user',
		},
	'users/list-gpg-keys-for-user' => {
		method  => 'GET',
		path    => '/users/{username}/gpg_keys',
		stub    => true,
		summary => 'List GPG keys for a user',
		docs    => 'https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#list-gpg-keys-for-a-user',
		},
	'users/list-issue-fields-for-authenticated-user' => {
		method  => 'GET',
		path    => '/user/issue-fields',
		stub    => true,
		summary => 'List issue fields',
		docs    => 'https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#list-issue-fields',
		},
	'users/list-issue-types-for-authenticated-user' => {
		method  => 'GET',
		path    => '/user/issue-types',
		stub    => true,
		summary => 'List issue types',
		docs    => 'https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#list-issue-types',
		},
	'users/list-public-emails-for-authenticated-user' => {
		method  => 'GET',
		path    => '/user/public_emails',
		stub    => true,
		summary => 'List public email addresses for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#list-public-email-addresses-for-the-authenticated-user',
		},
	'users/list-public-keys-for-user' => {
		method  => 'GET',
		path    => '/users/{username}/keys',
		stub    => true,
		summary => 'List public keys for a user',
		docs    => 'https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#list-public-keys-for-a-user',
		},
	'users/list-public-ssh-keys-for-authenticated-user' => {
		method  => 'GET',
		path    => '/user/keys',
		stub    => true,
		summary => 'List public SSH keys for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#list-public-ssh-keys-for-the-authenticated-user',
		},
	'users/list-social-accounts-for-authenticated-user' => {
		method  => 'GET',
		path    => '/user/social_accounts',
		stub    => true,
		summary => 'List social accounts for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/social-accounts?apiVersion=2026-03-10#list-social-accounts-for-the-authenticated-user',
		},
	'users/list-social-accounts-for-user' => {
		method  => 'GET',
		path    => '/users/{username}/social_accounts',
		stub    => true,
		summary => 'List social accounts for a user',
		docs    => 'https://docs.github.com/rest/users/social-accounts?apiVersion=2026-03-10#list-social-accounts-for-a-user',
		},
	'users/list-ssh-signing-keys-for-authenticated-user' => {
		method  => 'GET',
		path    => '/user/ssh_signing_keys',
		stub    => true,
		summary => 'List SSH signing keys for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#list-ssh-signing-keys-for-the-authenticated-user',
		},
	'users/list-ssh-signing-keys-for-user' => {
		method  => 'GET',
		path    => '/users/{username}/ssh_signing_keys',
		stub    => true,
		summary => 'List SSH signing keys for a user',
		docs    => 'https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#list-ssh-signing-keys-for-a-user',
		},
	'users/set-primary-email-visibility-for-authenticated-user' => {
		method  => 'PATCH',
		path    => '/user/email/visibility',
		stub    => true,
		summary => 'Set primary email visibility for the authenticated user',
		docs    => 'https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#set-primary-email-visibility-for-the-authenticated-user',
		},
	'users/unblock' => {
		method  => 'DELETE',
		path    => '/user/blocks/{username}',
		stub    => true,
		summary => 'Unblock a user',
		docs    => 'https://docs.github.com/rest/users/blocking?apiVersion=2026-03-10#unblock-a-user',
		},
	'users/unfollow' => {
		method  => 'DELETE',
		path    => '/user/following/{username}',
		stub    => true,
		summary => 'Unfollow a user',
		docs    => 'https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#unfollow-a-user',
		},
	'users/update-authenticated' => {
		method  => 'PATCH',
		path    => '/user',
		stub    => true,
		summary => 'Update the authenticated user',
		docs    => 'https://docs.github.com/rest/users/users?apiVersion=2026-03-10#update-the-authenticated-user',
		},
	'users/update-issue-field-for-authenticated-user' => {
		method  => 'PATCH',
		path    => '/user/issue-fields/{issue_field_id}',
		stub    => true,
		summary => 'Update an issue field',
		docs    => 'https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#update-an-issue-field',
		},
	'users/update-issue-type-for-authenticated-user' => {
		method  => 'PUT',
		path    => '/user/issue-types/{issue_type_id}',
		stub    => true,
		summary => 'Update an issue type',
		docs    => 'https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#update-an-issue-type',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Users - the user operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Users;

	my $endpoint = Ghojo::Plumbing::Users->endpoints->{'users/get-by-username'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /users/{username}

=head1 DESCRIPTION

This is the table of operations in GitHub's C<users> category.
The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</users/{username}>.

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

For a paged list that GitHub wraps in an object, the key that holds the
list. Otherwise C<undef>.

=item * media_types

An array reference of the media types the response can have.

=item * returns

The L<Ghojo::Type> class of a successful response.

=item * scopes

An array reference of the classic token scopes the operation needs.

=item * stub

True if Ghojo doesn't implement the operation yet. A stub has only
C<method>, C<path>, C<summary>, and C<docs>, and calling it returns a
failure without sending anything.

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

=item * users/add-email-for-authenticated-user

C<POST /user/emails>. Add an email address for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#add-an-email-address-for-the-authenticated-user>

=item * users/add-social-account-for-authenticated-user

C<POST /user/social_accounts>. Add social accounts for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/social-accounts?apiVersion=2026-03-10#add-social-accounts-for-the-authenticated-user>

=item * users/block

C<PUT /user/blocks/{username}>. Block a user. Not implemented yet.

L<https://docs.github.com/rest/users/blocking?apiVersion=2026-03-10#block-a-user>

=item * users/check-blocked

C<GET /user/blocks/{username}>. Check if a user is blocked by the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/blocking?apiVersion=2026-03-10#check-if-a-user-is-blocked-by-the-authenticated-user>

=item * users/check-following-for-user

C<GET /users/{username}/following/{target_user}>. Check if a user follows another user. Not implemented yet.

L<https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#check-if-a-user-follows-another-user>

=item * users/check-person-is-followed-by-authenticated

C<GET /user/following/{username}>. Check if a person is followed by the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#check-if-a-person-is-followed-by-the-authenticated-user>

=item * users/create-gpg-key-for-authenticated-user

C<POST /user/gpg_keys>. Create a GPG key for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#create-a-gpg-key-for-the-authenticated-user>

=item * users/create-issue-field-for-authenticated-user

C<POST /user/issue-fields>. Create an issue field. Not implemented yet.

L<https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#create-an-issue-field>

=item * users/create-issue-type-for-authenticated-user

C<POST /user/issue-types>. Create an issue type. Not implemented yet.

L<https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#create-an-issue-type>

=item * users/create-public-ssh-key-for-authenticated-user

C<POST /user/keys>. Create a public SSH key for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#create-a-public-ssh-key-for-the-authenticated-user>

=item * users/create-ssh-signing-key-for-authenticated-user

C<POST /user/ssh_signing_keys>. Create a SSH signing key for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#create-a-ssh-signing-key-for-the-authenticated-user>

=item * users/delete-attestations-bulk

C<POST /users/{username}/attestations/delete-request>. Delete attestations in bulk. Not implemented yet.

L<https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#delete-attestations-in-bulk>

=item * users/delete-attestations-by-id

C<DELETE /users/{username}/attestations/{attestation_id}>. Delete attestations by ID. Not implemented yet.

L<https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#delete-attestations-by-id>

=item * users/delete-attestations-by-subject-digest

C<DELETE /users/{username}/attestations/digest/{subject_digest}>. Delete attestations by subject digest. Not implemented yet.

L<https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#delete-attestations-by-subject-digest>

=item * users/delete-email-for-authenticated-user

C<DELETE /user/emails>. Delete an email address for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#delete-an-email-address-for-the-authenticated-user>

=item * users/delete-gpg-key-for-authenticated-user

C<DELETE /user/gpg_keys/{gpg_key_id}>. Delete a GPG key for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#delete-a-gpg-key-for-the-authenticated-user>

=item * users/delete-issue-field-for-authenticated-user

C<DELETE /user/issue-fields/{issue_field_id}>. Delete an issue field. Not implemented yet.

L<https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#delete-an-issue-field>

=item * users/delete-issue-type-for-authenticated-user

C<DELETE /user/issue-types/{issue_type_id}>. Delete an issue type. Not implemented yet.

L<https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#delete-an-issue-type>

=item * users/delete-public-ssh-key-for-authenticated-user

C<DELETE /user/keys/{key_id}>. Delete a public SSH key for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#delete-a-public-ssh-key-for-the-authenticated-user>

=item * users/delete-social-account-for-authenticated-user

C<DELETE /user/social_accounts>. Delete social accounts for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/social-accounts?apiVersion=2026-03-10#delete-social-accounts-for-the-authenticated-user>

=item * users/delete-ssh-signing-key-for-authenticated-user

C<DELETE /user/ssh_signing_keys/{ssh_signing_key_id}>. Delete an SSH signing key for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#delete-an-ssh-signing-key-for-the-authenticated-user>

=item * users/follow

C<PUT /user/following/{username}>. Follow a user. Not implemented yet.

L<https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#follow-a-user>

=item * users/get-authenticated

C<GET /user>. Get the authenticated user. It returns a
L<Ghojo::Type::User>.

L<https://docs.github.com/rest/users/users?apiVersion=2026-03-10#get-the-authenticated-user>

=item * users/get-by-id

C<GET /user/{account_id}>. Get a user using their ID. It returns a
L<Ghojo::Type::User>.

L<https://docs.github.com/rest/users/users?apiVersion=2026-03-10#get-a-user-using-their-id>

=item * users/get-by-username

C<GET /users/{username}>. Get a user. It returns a
L<Ghojo::Type::User>.

L<https://docs.github.com/rest/users/users?apiVersion=2026-03-10#get-a-user>

=item * users/get-context-for-user

C<GET /users/{username}/hovercard>. Get contextual information for a user. Not implemented yet.

L<https://docs.github.com/rest/users/users?apiVersion=2026-03-10#get-contextual-information-for-a-user>

=item * users/get-gpg-key-for-authenticated-user

C<GET /user/gpg_keys/{gpg_key_id}>. Get a GPG key for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#get-a-gpg-key-for-the-authenticated-user>

=item * users/get-public-ssh-key-for-authenticated-user

C<GET /user/keys/{key_id}>. Get a public SSH key for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#get-a-public-ssh-key-for-the-authenticated-user>

=item * users/get-ssh-signing-key-for-authenticated-user

C<GET /user/ssh_signing_keys/{ssh_signing_key_id}>. Get an SSH signing key for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#get-an-ssh-signing-key-for-the-authenticated-user>

=item * users/list

C<GET /users>. List users. Not implemented yet.

L<https://docs.github.com/rest/users/users?apiVersion=2026-03-10#list-users>

=item * users/list-attestations

C<GET /users/{username}/attestations/{subject_digest}>. List attestations. Not implemented yet.

L<https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#list-attestations>

=item * users/list-attestations-bulk

C<POST /users/{username}/attestations/bulk-list>. List attestations by bulk subject digests. Not implemented yet.

L<https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#list-attestations-by-bulk-subject-digests>

=item * users/list-blocked-by-authenticated-user

C<GET /user/blocks>. List users blocked by the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/blocking?apiVersion=2026-03-10#list-users-blocked-by-the-authenticated-user>

=item * users/list-emails-for-authenticated-user

C<GET /user/emails>. List email addresses for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#list-email-addresses-for-the-authenticated-user>

=item * users/list-followed-by-authenticated-user

C<GET /user/following>. List the people the authenticated user follows. Not implemented yet.

L<https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#list-the-people-the-authenticated-user-follows>

=item * users/list-followers-for-authenticated-user

C<GET /user/followers>. List followers of the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#list-followers-of-the-authenticated-user>

=item * users/list-followers-for-user

C<GET /users/{username}/followers>. List followers of a user. Not implemented yet.

L<https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#list-followers-of-a-user>

=item * users/list-following-for-user

C<GET /users/{username}/following>. List the people a user follows. Not implemented yet.

L<https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#list-the-people-a-user-follows>

=item * users/list-gpg-keys-for-authenticated-user

C<GET /user/gpg_keys>. List GPG keys for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#list-gpg-keys-for-the-authenticated-user>

=item * users/list-gpg-keys-for-user

C<GET /users/{username}/gpg_keys>. List GPG keys for a user. Not implemented yet.

L<https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#list-gpg-keys-for-a-user>

=item * users/list-issue-fields-for-authenticated-user

C<GET /user/issue-fields>. List issue fields. Not implemented yet.

L<https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#list-issue-fields>

=item * users/list-issue-types-for-authenticated-user

C<GET /user/issue-types>. List issue types. Not implemented yet.

L<https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#list-issue-types>

=item * users/list-public-emails-for-authenticated-user

C<GET /user/public_emails>. List public email addresses for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#list-public-email-addresses-for-the-authenticated-user>

=item * users/list-public-keys-for-user

C<GET /users/{username}/keys>. List public keys for a user. Not implemented yet.

L<https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#list-public-keys-for-a-user>

=item * users/list-public-ssh-keys-for-authenticated-user

C<GET /user/keys>. List public SSH keys for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#list-public-ssh-keys-for-the-authenticated-user>

=item * users/list-social-accounts-for-authenticated-user

C<GET /user/social_accounts>. List social accounts for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/social-accounts?apiVersion=2026-03-10#list-social-accounts-for-the-authenticated-user>

=item * users/list-social-accounts-for-user

C<GET /users/{username}/social_accounts>. List social accounts for a user. Not implemented yet.

L<https://docs.github.com/rest/users/social-accounts?apiVersion=2026-03-10#list-social-accounts-for-a-user>

=item * users/list-ssh-signing-keys-for-authenticated-user

C<GET /user/ssh_signing_keys>. List SSH signing keys for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#list-ssh-signing-keys-for-the-authenticated-user>

=item * users/list-ssh-signing-keys-for-user

C<GET /users/{username}/ssh_signing_keys>. List SSH signing keys for a user. Not implemented yet.

L<https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#list-ssh-signing-keys-for-a-user>

=item * users/set-primary-email-visibility-for-authenticated-user

C<PATCH /user/email/visibility>. Set primary email visibility for the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#set-primary-email-visibility-for-the-authenticated-user>

=item * users/unblock

C<DELETE /user/blocks/{username}>. Unblock a user. Not implemented yet.

L<https://docs.github.com/rest/users/blocking?apiVersion=2026-03-10#unblock-a-user>

=item * users/unfollow

C<DELETE /user/following/{username}>. Unfollow a user. Not implemented yet.

L<https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#unfollow-a-user>

=item * users/update-authenticated

C<PATCH /user>. Update the authenticated user. Not implemented yet.

L<https://docs.github.com/rest/users/users?apiVersion=2026-03-10#update-the-authenticated-user>

=item * users/update-issue-field-for-authenticated-user

C<PATCH /user/issue-fields/{issue_field_id}>. Update an issue field. Not implemented yet.

L<https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#update-an-issue-field>

=item * users/update-issue-type-for-authenticated-user

C<PUT /user/issue-types/{issue_type_id}>. Update an issue type. Not implemented yet.

L<https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#update-an-issue-type>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<users> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
