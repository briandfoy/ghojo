package Ghojo::Plumbing::Users;
use v5.40;

my %Endpoints = (
	'users/add-email-for-authenticated-user' => {
		method      => 'POST',
		path        => '/user/emails',
		parameters  => [
			{ name => 'emails', in => 'body', type => 'array', required => true },
			],
		success     => [ 201, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User::Email',
		scopes      => [ 'user' ],
		summary     => 'Add an email address for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#add-an-email-address-for-the-authenticated-user',
		},
	'users/add-social-account-for-authenticated-user' => {
		method      => 'POST',
		path        => '/user/social_accounts',
		parameters  => [
			{ name => 'account_urls', in => 'body', type => 'array', required => true },
			],
		success     => [ 201, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User::SocialAccount',
		scopes      => [ 'user' ],
		summary     => 'Add social accounts for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/social-accounts?apiVersion=2026-03-10#add-social-accounts-for-the-authenticated-user',
		},
	'users/block' => {
		method      => 'PUT',
		path        => '/user/blocks/{username}',
		parameters  => [
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Block a user',
		docs        => 'https://docs.github.com/rest/users/blocking?apiVersion=2026-03-10#block-a-user',
		},
	'users/check-blocked' => {
		method      => 'GET',
		path        => '/user/blocks/{username}',
		parameters  => [
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 204, 304, 404 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [], 404 => [ 'application/json' ] },
		returns     => 'boolean',
		scopes      => [],
		summary     => 'Check if a user is blocked by the authenticated user',
		docs        => 'https://docs.github.com/rest/users/blocking?apiVersion=2026-03-10#check-if-a-user-is-blocked-by-the-authenticated-user',
		},
	'users/check-following-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/following/{target_user}',
		parameters  => [
			{ name => 'username',    in => 'path', type => 'string', required => true },
			{ name => 'target_user', in => 'path', type => 'string', required => true },
			],
		success     => [ 204, 404 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 404 => [] },
		returns     => 'boolean',
		scopes      => [],
		summary     => 'Check if a user follows another user',
		docs        => 'https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#check-if-a-user-follows-another-user',
		},
	'users/check-person-is-followed-by-authenticated' => {
		method      => 'GET',
		path        => '/user/following/{username}',
		parameters  => [
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 204, 304, 404 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [], 404 => [ 'application/json' ] },
		returns     => 'boolean',
		scopes      => [],
		summary     => 'Check if a person is followed by the authenticated user',
		docs        => 'https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#check-if-a-person-is-followed-by-the-authenticated-user',
		},
	'users/create-gpg-key-for-authenticated-user' => {
		method      => 'POST',
		path        => '/user/gpg_keys',
		parameters  => [
			{ name => 'armored_public_key', in => 'body', type => 'string', required => true },
			{ name => 'name',               in => 'body', type => 'string', required => false },
			],
		success     => [ 201, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User::GPGKey',
		scopes      => [ 'write:gpg_key' ],
		summary     => 'Create a GPG key for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#create-a-gpg-key-for-the-authenticated-user',
		},
	'users/create-issue-field-for-authenticated-user' => {
		method      => 'POST',
		path        => '/user/issue-fields',
		parameters  => [
			{ name => 'name',        in => 'body', type => 'string', required => true },
			{ name => 'description', in => 'body', type => 'string', required => false },
			{ name => 'data_type',   in => 'body', type => 'string', required => true },
			{ name => 'visibility',  in => 'body', type => 'string', required => false },
			{ name => 'options',     in => 'body', type => 'array',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User::IssueField',
		scopes      => [ 'user' ],
		summary     => 'Create an issue field',
		docs        => 'https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#create-an-issue-field',
		},
	'users/create-issue-type-for-authenticated-user' => {
		method      => 'POST',
		path        => '/user/issue-types',
		parameters  => [
			{ name => 'name',        in => 'body', type => 'string',  required => true },
			{ name => 'is_enabled',  in => 'body', type => 'boolean', required => true },
			{ name => 'description', in => 'body', type => 'string',  required => false },
			{ name => 'color',       in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::IssueType',
		scopes      => [ 'user' ],
		summary     => 'Create an issue type',
		docs        => 'https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#create-an-issue-type',
		},
	'users/create-public-ssh-key-for-authenticated-user' => {
		method      => 'POST',
		path        => '/user/keys',
		parameters  => [
			{ name => 'key',   in => 'body', type => 'string', required => true },
			{ name => 'title', in => 'body', type => 'string', required => false },
			],
		success     => [ 201, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User::SSHKey',
		scopes      => [ 'write:public_key' ],
		summary     => 'Create a public SSH key for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#create-a-public-ssh-key-for-the-authenticated-user',
		},
	'users/create-ssh-signing-key-for-authenticated-user' => {
		method      => 'POST',
		path        => '/user/ssh_signing_keys',
		parameters  => [
			{ name => 'key',   in => 'body', type => 'string', required => true },
			{ name => 'title', in => 'body', type => 'string', required => false },
			],
		success     => [ 201, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User::SSHSigningKey',
		scopes      => [ 'write:ssh_signing_key' ],
		summary     => 'Create a SSH signing key for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#create-a-ssh-signing-key-for-the-authenticated-user',
		},
	'users/delete-attestations-bulk' => {
		method      => 'POST',
		path        => '/users/{username}/attestations/delete-request',
		parameters  => [
			{ name => 'username',        in => 'path', type => 'string', required => true },
			{ name => 'subject_digests', in => 'body', type => 'array',  required => false },
			{ name => 'attestation_ids', in => 'body', type => 'array',  required => false },
			],
		one_of      => [ [ 'subject_digests' ], [ 'attestation_ids' ] ],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete attestations in bulk',
		docs        => 'https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#delete-attestations-in-bulk',
		},
	'users/delete-attestations-by-id' => {
		method      => 'DELETE',
		path        => '/users/{username}/attestations/{attestation_id}',
		parameters  => [
			{ name => 'username',       in => 'path', type => 'string',  required => true },
			{ name => 'attestation_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [], 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete attestations by ID',
		docs        => 'https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#delete-attestations-by-id',
		},
	'users/delete-attestations-by-subject-digest' => {
		method      => 'DELETE',
		path        => '/users/{username}/attestations/digest/{subject_digest}',
		parameters  => [
			{ name => 'username',       in => 'path', type => 'string', required => true },
			{ name => 'subject_digest', in => 'path', type => 'string', required => true },
			],
		success     => [ 200, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [], 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete attestations by subject digest',
		docs        => 'https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#delete-attestations-by-subject-digest',
		},
	'users/delete-email-for-authenticated-user' => {
		method      => 'DELETE',
		path        => '/user/emails',
		parameters  => [
			{ name => 'emails', in => 'body', type => 'array', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [ 'user' ],
		summary     => 'Delete an email address for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#delete-an-email-address-for-the-authenticated-user',
		},
	'users/delete-gpg-key-for-authenticated-user' => {
		method      => 'DELETE',
		path        => '/user/gpg_keys/{gpg_key_id}',
		parameters  => [
			{ name => 'gpg_key_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [ 'admin:gpg_key' ],
		summary     => 'Delete a GPG key for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#delete-a-gpg-key-for-the-authenticated-user',
		},
	'users/delete-issue-field-for-authenticated-user' => {
		method      => 'DELETE',
		path        => '/user/issue-fields/{issue_field_id}',
		parameters  => [
			{ name => 'issue_field_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'user' ],
		summary     => 'Delete an issue field',
		docs        => 'https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#delete-an-issue-field',
		},
	'users/delete-issue-type-for-authenticated-user' => {
		method      => 'DELETE',
		path        => '/user/issue-types/{issue_type_id}',
		parameters  => [
			{ name => 'issue_type_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'user' ],
		summary     => 'Delete an issue type',
		docs        => 'https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#delete-an-issue-type',
		},
	'users/delete-public-ssh-key-for-authenticated-user' => {
		method      => 'DELETE',
		path        => '/user/keys/{key_id}',
		parameters  => [
			{ name => 'key_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [ 'admin:public_key' ],
		summary     => 'Delete a public SSH key for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#delete-a-public-ssh-key-for-the-authenticated-user',
		},
	'users/delete-social-account-for-authenticated-user' => {
		method      => 'DELETE',
		path        => '/user/social_accounts',
		parameters  => [
			{ name => 'account_urls', in => 'body', type => 'array', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [ 'user' ],
		summary     => 'Delete social accounts for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/social-accounts?apiVersion=2026-03-10#delete-social-accounts-for-the-authenticated-user',
		},
	'users/delete-ssh-signing-key-for-authenticated-user' => {
		method      => 'DELETE',
		path        => '/user/ssh_signing_keys/{ssh_signing_key_id}',
		parameters  => [
			{ name => 'ssh_signing_key_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [ 'admin:ssh_signing_key' ],
		summary     => 'Delete an SSH signing key for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#delete-an-ssh-signing-key-for-the-authenticated-user',
		},
	'users/follow' => {
		method      => 'PUT',
		path        => '/user/following/{username}',
		parameters  => [
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [ 'user:follow' ],
		summary     => 'Follow a user',
		docs        => 'https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#follow-a-user',
		},
	'users/get-authenticated' => {
		method      => 'GET',
		path        => '/user',
		parameters  => [],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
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
		media_types => { 200 => [ 'application/json' ] },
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
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'Get a user',
		docs        => 'https://docs.github.com/rest/users/users?apiVersion=2026-03-10#get-a-user',
		},
	'users/get-context-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/hovercard',
		parameters  => [
			{ name => 'username',     in => 'path',  type => 'string', required => true  },
			{ name => 'subject_type', in => 'query', type => 'string', required => false },
			{ name => 'subject_id',   in => 'query', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User::Hovercard',
		scopes      => [ 'repo' ],
		summary     => 'Get contextual information for a user',
		docs        => 'https://docs.github.com/rest/users/users?apiVersion=2026-03-10#get-contextual-information-for-a-user',
		},
	'users/get-gpg-key-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/gpg_keys/{gpg_key_id}',
		parameters  => [
			{ name => 'gpg_key_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User::GPGKey',
		scopes      => [ 'read:gpg_key' ],
		summary     => 'Get a GPG key for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#get-a-gpg-key-for-the-authenticated-user',
		},
	'users/get-public-ssh-key-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/keys/{key_id}',
		parameters  => [
			{ name => 'key_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User::SSHKey',
		scopes      => [ 'read:public_key' ],
		summary     => 'Get a public SSH key for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#get-a-public-ssh-key-for-the-authenticated-user',
		},
	'users/get-ssh-signing-key-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/ssh_signing_keys/{ssh_signing_key_id}',
		parameters  => [
			{ name => 'ssh_signing_key_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User::SSHSigningKey',
		scopes      => [ 'read:ssh_signing_key' ],
		summary     => 'Get an SSH signing key for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#get-an-ssh-signing-key-for-the-authenticated-user',
		},
	'users/list' => {
		method      => 'GET',
		path        => '/users',
		stub        => true,
		parameters  => [
			{ name => 'since',    in => 'query', type => 'integer', required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'List users',
		docs        => 'https://docs.github.com/rest/users/users?apiVersion=2026-03-10#list-users',
		},
	'users/list-attestations' => {
		method      => 'GET',
		path        => '/users/{username}/attestations/{subject_digest}',
		stub        => true,
		parameters  => [
			{ name => 'per_page',       in => 'query', type => 'integer', required => false },
			{ name => 'before',         in => 'query', type => 'string',  required => false },
			{ name => 'after',          in => 'query', type => 'string',  required => false },
			{ name => 'username',       in => 'path',  type => 'string',  required => true  },
			{ name => 'subject_digest', in => 'path',  type => 'string',  required => true  },
			{ name => 'predicate_type', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200, 201, 204 ],
		pages       => true,
		list_key    => 'attestations',
		media_types => { 200 => [ 'application/json' ], 201 => [ 'application/json' ], 204 => [] },
		returns     => 'Ghojo::Type::Attestation',
		scopes      => [],
		summary     => 'List attestations',
		docs        => 'https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#list-attestations',
		},
	'users/list-attestations-bulk' => {
		method      => 'POST',
		path        => '/users/{username}/attestations/bulk-list',
		parameters  => [
			{ name => 'per_page',        in => 'query', type => 'integer', required => false },
			{ name => 'before',          in => 'query', type => 'string',  required => false },
			{ name => 'after',           in => 'query', type => 'string',  required => false },
			{ name => 'username',        in => 'path',  type => 'string',  required => true  },
			{ name => 'subject_digests', in => 'body',  type => 'array',   required => true  },
			{ name => 'predicate_type',  in => 'body',  type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Attestation::BulkList',
		scopes      => [],
		summary     => 'List attestations by bulk subject digests',
		docs        => 'https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#list-attestations-by-bulk-subject-digests',
		},
	'users/list-blocked-by-authenticated-user' => {
		method      => 'GET',
		path        => '/user/blocks',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'List users blocked by the authenticated user',
		docs        => 'https://docs.github.com/rest/users/blocking?apiVersion=2026-03-10#list-users-blocked-by-the-authenticated-user',
		},
	'users/list-emails-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/emails',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User::Email',
		scopes      => [ 'user:email' ],
		summary     => 'List email addresses for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#list-email-addresses-for-the-authenticated-user',
		},
	'users/list-followed-by-authenticated-user' => {
		method      => 'GET',
		path        => '/user/following',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'List the people the authenticated user follows',
		docs        => 'https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#list-the-people-the-authenticated-user-follows',
		},
	'users/list-followers-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/followers',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'List followers of the authenticated user',
		docs        => 'https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#list-followers-of-the-authenticated-user',
		},
	'users/list-followers-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/followers',
		stub        => true,
		parameters  => [
			{ name => 'username', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'List followers of a user',
		docs        => 'https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#list-followers-of-a-user',
		},
	'users/list-following-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/following',
		stub        => true,
		parameters  => [
			{ name => 'username', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'List the people a user follows',
		docs        => 'https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#list-the-people-a-user-follows',
		},
	'users/list-gpg-keys-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/gpg_keys',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User::GPGKey',
		scopes      => [ 'read:gpg_key' ],
		summary     => 'List GPG keys for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#list-gpg-keys-for-the-authenticated-user',
		},
	'users/list-gpg-keys-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/gpg_keys',
		stub        => true,
		parameters  => [
			{ name => 'username', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User::GPGKey',
		scopes      => [],
		summary     => 'List GPG keys for a user',
		docs        => 'https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#list-gpg-keys-for-a-user',
		},
	'users/list-issue-fields-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/issue-fields',
		parameters  => [],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User::IssueField',
		scopes      => [ 'read:user' ],
		summary     => 'List issue fields',
		docs        => 'https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#list-issue-fields',
		},
	'users/list-issue-types-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/issue-types',
		parameters  => [],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::IssueType',
		scopes      => [ 'read:user' ],
		summary     => 'List issue types',
		docs        => 'https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#list-issue-types',
		},
	'users/list-public-emails-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/public_emails',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User::Email',
		scopes      => [ 'user:email' ],
		summary     => 'List public email addresses for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#list-public-email-addresses-for-the-authenticated-user',
		},
	'users/list-public-keys-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/keys',
		stub        => true,
		parameters  => [
			{ name => 'username', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User::SSHKey',
		scopes      => [],
		summary     => 'List public keys for a user',
		docs        => 'https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#list-public-keys-for-a-user',
		},
	'users/list-public-ssh-keys-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/keys',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User::SSHKey',
		scopes      => [ 'read:public_key' ],
		summary     => 'List public SSH keys for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#list-public-ssh-keys-for-the-authenticated-user',
		},
	'users/list-social-accounts-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/social_accounts',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User::SocialAccount',
		scopes      => [],
		summary     => 'List social accounts for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/social-accounts?apiVersion=2026-03-10#list-social-accounts-for-the-authenticated-user',
		},
	'users/list-social-accounts-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/social_accounts',
		stub        => true,
		parameters  => [
			{ name => 'username', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User::SocialAccount',
		scopes      => [],
		summary     => 'List social accounts for a user',
		docs        => 'https://docs.github.com/rest/users/social-accounts?apiVersion=2026-03-10#list-social-accounts-for-a-user',
		},
	'users/list-ssh-signing-keys-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/ssh_signing_keys',
		stub        => true,
		parameters  => [
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User::SSHSigningKey',
		scopes      => [ 'read:ssh_signing_key' ],
		summary     => 'List SSH signing keys for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#list-ssh-signing-keys-for-the-authenticated-user',
		},
	'users/list-ssh-signing-keys-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/ssh_signing_keys',
		stub        => true,
		parameters  => [
			{ name => 'username', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User::SSHSigningKey',
		scopes      => [],
		summary     => 'List SSH signing keys for a user',
		docs        => 'https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#list-ssh-signing-keys-for-a-user',
		},
	'users/set-primary-email-visibility-for-authenticated-user' => {
		method      => 'PATCH',
		path        => '/user/email/visibility',
		parameters  => [
			{ name => 'visibility', in => 'body', type => 'string', required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User::Email',
		scopes      => [],
		summary     => 'Set primary email visibility for the authenticated user',
		docs        => 'https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#set-primary-email-visibility-for-the-authenticated-user',
		},
	'users/unblock' => {
		method      => 'DELETE',
		path        => '/user/blocks/{username}',
		parameters  => [
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Unblock a user',
		docs        => 'https://docs.github.com/rest/users/blocking?apiVersion=2026-03-10#unblock-a-user',
		},
	'users/unfollow' => {
		method      => 'DELETE',
		path        => '/user/following/{username}',
		parameters  => [
			{ name => 'username', in => 'path', type => 'string', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [ 'user:follow' ],
		summary     => 'Unfollow a user',
		docs        => 'https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#unfollow-a-user',
		},
	'users/update-authenticated' => {
		method      => 'PATCH',
		path        => '/user',
		parameters  => [
			{ name => 'name',             in => 'body', type => 'string',  required => false },
			{ name => 'email',            in => 'body', type => 'string',  required => false },
			{ name => 'blog',             in => 'body', type => 'string',  required => false },
			{ name => 'twitter_username', in => 'body', type => 'string',  required => false },
			{ name => 'company',          in => 'body', type => 'string',  required => false },
			{ name => 'location',         in => 'body', type => 'string',  required => false },
			{ name => 'hireable',         in => 'body', type => 'boolean', required => false },
			{ name => 'bio',              in => 'body', type => 'string',  required => false },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'Update the authenticated user',
		docs        => 'https://docs.github.com/rest/users/users?apiVersion=2026-03-10#update-the-authenticated-user',
		},
	'users/update-issue-field-for-authenticated-user' => {
		method      => 'PATCH',
		path        => '/user/issue-fields/{issue_field_id}',
		parameters  => [
			{ name => 'issue_field_id', in => 'path', type => 'integer', required => true  },
			{ name => 'name',           in => 'body', type => 'string',  required => false },
			{ name => 'description',    in => 'body', type => 'string',  required => false },
			{ name => 'visibility',     in => 'body', type => 'string',  required => false },
			{ name => 'options',        in => 'body', type => 'array',   required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User::IssueField',
		scopes      => [ 'user' ],
		summary     => 'Update an issue field',
		docs        => 'https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#update-an-issue-field',
		},
	'users/update-issue-type-for-authenticated-user' => {
		method      => 'PUT',
		path        => '/user/issue-types/{issue_type_id}',
		parameters  => [
			{ name => 'issue_type_id', in => 'path', type => 'integer', required => true },
			{ name => 'name',          in => 'body', type => 'string',  required => true },
			{ name => 'is_enabled',    in => 'body', type => 'boolean', required => true },
			{ name => 'description',   in => 'body', type => 'string',  required => false },
			{ name => 'color',         in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::IssueType',
		scopes      => [ 'user' ],
		summary     => 'Update an issue type',
		docs        => 'https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#update-an-issue-type',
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
reference with the parameter's C<name>, where it goes (C<in>: C<path>
for a value in the path, C<body> for a key in the JSON body), its
C<type>, and whether it is C<required>.

=item * one_of

An array reference of field sets. Each set is an array reference of
the body parameters that go together. The call must give every
parameter of exactly one set, such as C<subject_digests> or
C<attestation_ids> but not both. Only an entry whose body takes one of
several sets has this key.

=item * success

An array reference of the HTTP statuses that mean the operation
worked.

=item * pages

True if the response is a list that comes in pages.

=item * list_key

For a paged list that GitHub wraps in an object, the key that holds the
list. Otherwise C<undef>.

=item * media_types

A hash reference whose keys are the HTTP statuses of a successful
response and whose values are array references of the media types a
response with that status can have. A status whose response has no
body has an empty array reference.

=item * returns

The L<Ghojo::Type> class of a successful response, or C<undef> when a
successful response has no body. It is C<boolean> when the operation
answers yes or no: a success then holds true, or false when GitHub
answered 404.

=item * scopes

An array reference of the classic token scopes that every call of the
operation needs. The call needs all of them, not just one.

=item * stub

True if Ghojo doesn't implement the operation yet. A stub has every
key a full entry has, and calling it returns a failure without sending
anything.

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

C<POST /user/emails>. Add an email address for the token user. It
needs C<emails>, an array reference of one or more addresses. A
success holds a L<Ghojo::Type::User::Email> for each address added. A
classic token needs the C<user> scope.

L<https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#add-an-email-address-for-the-authenticated-user>

=item * users/add-social-account-for-authenticated-user

C<POST /user/social_accounts>. Add social accounts for the token user.
It needs C<account_urls>, an array reference of the full profile URLs.
A success holds a L<Ghojo::Type::User::SocialAccount> for each
account added. A classic token needs the C<user> scope.

L<https://docs.github.com/rest/users/social-accounts?apiVersion=2026-03-10#add-social-accounts-for-the-authenticated-user>

=item * users/block

C<PUT /user/blocks/{username}>. Block a user.
This response returns no message body.

L<https://docs.github.com/rest/users/blocking?apiVersion=2026-03-10#block-a-user>

=item * users/check-blocked

C<GET /user/blocks/{username}>. Check if a user is blocked by the
token user. A success holds true if the user is blocked, and false if
not. GitHub also says no for an account it has marked as spam.
This response returns no message body.

L<https://docs.github.com/rest/users/blocking?apiVersion=2026-03-10#check-if-a-user-is-blocked-by-the-authenticated-user>

=item * users/check-following-for-user

C<GET /users/{username}/following/{target_user}>. Check if a user
follows another user. A success holds true if the user follows the
target user, and false if not.
This response returns no message body.

L<https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#check-if-a-user-follows-another-user>

=item * users/check-person-is-followed-by-authenticated

C<GET /user/following/{username}>. Check if a person is followed by
the token user. A success holds true if the token user follows the
person, and false if not.
This response returns no message body.

L<https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#check-if-a-person-is-followed-by-the-authenticated-user>

=item * users/create-gpg-key-for-authenticated-user

C<POST /user/gpg_keys>. Create a GPG key for the token user. It takes
C<armored_public_key> and an optional C<name>, and returns a
L<Ghojo::Type::User::GPGKey>. A classic token needs the
C<write:gpg_key> scope.

L<https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#create-a-gpg-key-for-the-authenticated-user>

=item * users/create-issue-field-for-authenticated-user

C<POST /user/issue-fields>. Create an issue field for the token user.
It needs C<name> and C<data_type>, and takes an optional
C<description>, C<visibility>, and C<options>. A C<single_select> or
C<multi_select> field needs C<options>. A success holds the new
L<Ghojo::Type::User::IssueField>. A classic token needs the C<user>
scope.

L<https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#create-an-issue-field>

=item * users/create-issue-type-for-authenticated-user

C<POST /user/issue-types>. Create an issue type. It takes C<name>,
C<is_enabled>, and an optional C<description> and C<color>, and
returns a
L<Ghojo::Type::Organization::IssueType>. A classic token needs the
C<user> scope.

L<https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#create-an-issue-type>

=item * users/create-public-ssh-key-for-authenticated-user

C<POST /user/keys>. Create a public SSH key for the token user. It
takes C<key> and an optional C<title>, and returns a
L<Ghojo::Type::User::SSHKey>. A classic token needs the
C<write:public_key> scope.

L<https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#create-a-public-ssh-key-for-the-authenticated-user>

=item * users/create-ssh-signing-key-for-authenticated-user

C<POST /user/ssh_signing_keys>. Create a SSH signing key for the
token user. It takes C<key> and an optional C<title>, and returns a
L<Ghojo::Type::User::SSHSigningKey>. A classic token needs the
C<write:ssh_signing_key> scope.

L<https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#create-a-ssh-signing-key-for-the-authenticated-user>

=item * users/delete-attestations-bulk

C<POST /users/{username}/attestations/delete-request>. Delete
attestations in bulk. It takes either C<subject_digests> or
C<attestation_ids>, an array reference of up to 1024, but not both.
This response returns no message body.

L<https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#delete-attestations-in-bulk>

=item * users/delete-attestations-by-id

C<DELETE /users/{username}/attestations/{attestation_id}>. Delete
attestations by ID.
This response returns no message body.

L<https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#delete-attestations-by-id>

=item * users/delete-attestations-by-subject-digest

C<DELETE /users/{username}/attestations/digest/{subject_digest}>.
Delete attestations by subject digest.
This response returns no message body.

L<https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#delete-attestations-by-subject-digest>

=item * users/delete-email-for-authenticated-user

C<DELETE /user/emails>. Delete an email address for the token user.
It takes C<emails>, an array reference of the addresses.
This response returns no message body. A classic token needs the
C<user> scope.

L<https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#delete-an-email-address-for-the-authenticated-user>

=item * users/delete-gpg-key-for-authenticated-user

C<DELETE /user/gpg_keys/{gpg_key_id}>. Delete a GPG key for the token
user. This response returns no message body. A classic token needs the
C<admin:gpg_key> scope.

L<https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#delete-a-gpg-key-for-the-authenticated-user>

=item * users/delete-issue-field-for-authenticated-user

C<DELETE /user/issue-fields/{issue_field_id}>. Delete an issue field.
This response returns no message body. A classic token needs the
C<user> scope.

L<https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#delete-an-issue-field>

=item * users/delete-issue-type-for-authenticated-user

C<DELETE /user/issue-types/{issue_type_id}>. Delete an issue type.
This response returns no message body. A classic token needs the
C<user> scope.

L<https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#delete-an-issue-type>

=item * users/delete-public-ssh-key-for-authenticated-user

C<DELETE /user/keys/{key_id}>. Delete a public SSH key for the token
user. This response returns no message body. A classic token needs the
C<admin:public_key> scope.

L<https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#delete-a-public-ssh-key-for-the-authenticated-user>

=item * users/delete-social-account-for-authenticated-user

C<DELETE /user/social_accounts>. Delete social accounts for the token
user. It takes C<account_urls>, an array reference of the profile
URLs. This response returns no message body. A classic token needs
the C<user> scope.

L<https://docs.github.com/rest/users/social-accounts?apiVersion=2026-03-10#delete-social-accounts-for-the-authenticated-user>

=item * users/delete-ssh-signing-key-for-authenticated-user

C<DELETE /user/ssh_signing_keys/{ssh_signing_key_id}>. Delete an SSH
signing key for the token user.
This response returns no message body. A classic token needs the
C<admin:ssh_signing_key> scope.

L<https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#delete-an-ssh-signing-key-for-the-authenticated-user>

=item * users/follow

C<PUT /user/following/{username}>. Follow a user.
This response returns no message body. A classic token needs the
C<user:follow> scope.

L<https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#follow-a-user>

=item * users/get-authenticated

C<GET /user>. Get the token user. It returns a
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

C<GET /users/{username}/hovercard>. Get contextual information for a
user. It requires the C<username>. It also takes C<subject_type>
(C<organization>, C<repository>, C<issue> or C<pull_request>) and
C<subject_id>, the ID of that thing, to add what the user has to do
with it. Those two go together: give both or neither. Ghojo doesn't
check that, and GitHub answers a lone one with a 422, a
L<Ghojo::Error::Validation>. It returns one
L<Ghojo::Type::User::Hovercard>. A classic token needs the C<repo>
scope, and a GitHub App can't use it.

L<https://docs.github.com/rest/users/users?apiVersion=2026-03-10#get-contextual-information-for-a-user>

=item * users/get-gpg-key-for-authenticated-user

C<GET /user/gpg_keys/{gpg_key_id}>. Get a GPG key for the token user.
It returns a L<Ghojo::Type::User::GPGKey>. A classic token needs the
C<read:gpg_key> scope.

L<https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#get-a-gpg-key-for-the-authenticated-user>

=item * users/get-public-ssh-key-for-authenticated-user

C<GET /user/keys/{key_id}>. Get a public SSH key for the token user. It
returns a L<Ghojo::Type::User::SSHKey>. A classic token needs the
C<read:public_key> scope.

L<https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#get-a-public-ssh-key-for-the-authenticated-user>

=item * users/get-ssh-signing-key-for-authenticated-user

C<GET /user/ssh_signing_keys/{ssh_signing_key_id}>. Get an SSH signing
key for the token user. It returns a
L<Ghojo::Type::User::SSHSigningKey>. A classic token needs the
C<read:ssh_signing_key> scope.

L<https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#get-an-ssh-signing-key-for-the-authenticated-user>

=item * users/list

C<GET /users>. List users. It takes an optional C<since>, a user ID to
start after, and returns a list of L<Ghojo::Type::User>, in the order
they signed up. The list includes organizations. Not implemented yet.

L<https://docs.github.com/rest/users/users?apiVersion=2026-03-10#list-users>

=item * users/list-attestations

C<GET /users/{username}/attestations/{subject_digest}>. List
attestations. It takes an optional C<predicate_type>, and returns a
list of L<Ghojo::Type::Attestation>. It leaves out attestations from
repositories the token user can't read. Not implemented yet.

L<https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#list-attestations>

=item * users/list-attestations-bulk

C<POST /users/{username}/attestations/bulk-list>. List attestations
by bulk subject digests. It takes C<subject_digests>, an array
reference of up to 1024, and the optional C<predicate_type>,
C<per_page>, C<before> and C<after>. A success holds one
L<Ghojo::Type::Attestation::BulkList> for one page, which maps each
subject digest to its attestations; its C<page_info> has the cursors
to pass as C<before> and C<after> for the others. It leaves out
attestations from repositories the token user can't read, and leaves
out each digest that has no attestations. When none of the digests has
an attestation, GitHub answers 404 and the result is a
L<Ghojo::Error::NotFound>.

L<https://docs.github.com/rest/users/attestations?apiVersion=2026-03-10#list-attestations-by-bulk-subject-digests>

=item * users/list-blocked-by-authenticated-user

C<GET /user/blocks>. List users blocked by the token user. It returns
a list of L<Ghojo::Type::User>. Not implemented yet.

L<https://docs.github.com/rest/users/blocking?apiVersion=2026-03-10#list-users-blocked-by-the-authenticated-user>

=item * users/list-emails-for-authenticated-user

C<GET /user/emails>. List email addresses for the token user. It
returns a list of L<Ghojo::Type::User::Email>. A classic token needs
the C<user:email> scope. Not implemented yet.

L<https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#list-email-addresses-for-the-authenticated-user>

=item * users/list-followed-by-authenticated-user

C<GET /user/following>. List the people the token user follows. It
returns a list of L<Ghojo::Type::User>. Not implemented yet.

L<https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#list-the-people-the-authenticated-user-follows>

=item * users/list-followers-for-authenticated-user

C<GET /user/followers>. List followers of the token user. It returns
a list of L<Ghojo::Type::User>. Not implemented yet.

L<https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#list-followers-of-the-authenticated-user>

=item * users/list-followers-for-user

C<GET /users/{username}/followers>. List followers of a user. It
returns a list of L<Ghojo::Type::User>. For a user with a private
profile, the list is empty unless the token user is that user. Not
implemented yet.

L<https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#list-followers-of-a-user>

=item * users/list-following-for-user

C<GET /users/{username}/following>. List the people a user follows.
It returns a list of L<Ghojo::Type::User>. For a user with a private
profile, the list is empty unless the token user is that user. Not
implemented yet.

L<https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#list-the-people-a-user-follows>

=item * users/list-gpg-keys-for-authenticated-user

C<GET /user/gpg_keys>. List GPG keys for the token user. It returns a
list of L<Ghojo::Type::User::GPGKey>. A classic token needs the
C<read:gpg_key> scope. Not implemented yet.

L<https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#list-gpg-keys-for-the-authenticated-user>

=item * users/list-gpg-keys-for-user

C<GET /users/{username}/gpg_keys>. List GPG keys for a user. It
returns a list of L<Ghojo::Type::User::GPGKey>. Not implemented yet.

L<https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#list-gpg-keys-for-a-user>

=item * users/list-issue-fields-for-authenticated-user

C<GET /user/issue-fields>. List the token user's issue fields. It takes
no arguments, and returns one L<Ghojo::Type::User::IssueField> for each
field. A classic token needs the C<read:user> scope, and a GitHub App
can't use it.

L<https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#list-issue-fields>

=item * users/list-issue-types-for-authenticated-user

C<GET /user/issue-types>. List the token user's issue types. It takes
no arguments, and returns one L<Ghojo::Type::Organization::IssueType>
for each type. A classic token needs the C<read:user> scope, and a
GitHub App can't use it.

L<https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#list-issue-types>

=item * users/list-public-emails-for-authenticated-user

C<GET /user/public_emails>. List public email addresses for the token
user. It returns a list of L<Ghojo::Type::User::Email>. A classic
token needs the C<user:email> scope. Not implemented yet.

L<https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#list-public-email-addresses-for-the-authenticated-user>

=item * users/list-public-keys-for-user

C<GET /users/{username}/keys>. List public keys for a user. It returns
a list of the user's verified keys as L<Ghojo::Type::User::SSHKey>.
Not implemented yet.

L<https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#list-public-keys-for-a-user>

=item * users/list-public-ssh-keys-for-authenticated-user

C<GET /user/keys>. List public SSH keys for the token user. It returns
a list of L<Ghojo::Type::User::SSHKey>. A classic token needs the
C<read:public_key> scope. Not implemented yet.

L<https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#list-public-ssh-keys-for-the-authenticated-user>

=item * users/list-social-accounts-for-authenticated-user

C<GET /user/social_accounts>. List social accounts for the token user.
It returns a list of L<Ghojo::Type::User::SocialAccount>. Not
implemented yet.

L<https://docs.github.com/rest/users/social-accounts?apiVersion=2026-03-10#list-social-accounts-for-the-authenticated-user>

=item * users/list-social-accounts-for-user

C<GET /users/{username}/social_accounts>. List social accounts for a
user. It returns a list of L<Ghojo::Type::User::SocialAccount>. Not
implemented yet.

L<https://docs.github.com/rest/users/social-accounts?apiVersion=2026-03-10#list-social-accounts-for-a-user>

=item * users/list-ssh-signing-keys-for-authenticated-user

C<GET /user/ssh_signing_keys>. List SSH signing keys for the token
user. It returns a list of L<Ghojo::Type::User::SSHSigningKey>. A
classic token needs the C<read:ssh_signing_key> scope. Not implemented
yet.

L<https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#list-ssh-signing-keys-for-the-authenticated-user>

=item * users/list-ssh-signing-keys-for-user

C<GET /users/{username}/ssh_signing_keys>. List SSH signing keys for
a user. It returns a list of L<Ghojo::Type::User::SSHSigningKey>. Not
implemented yet.

L<https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#list-ssh-signing-keys-for-a-user>

=item * users/set-primary-email-visibility-for-authenticated-user

C<PATCH /user/email/visibility>. Set primary email visibility for the
token user. It needs C<visibility>, either C<public> or C<private>.
A success holds a list of the token user's
L<Ghojo::Type::User::Email> addresses.

L<https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#set-primary-email-visibility-for-the-authenticated-user>

=item * users/unblock

C<DELETE /user/blocks/{username}>. Unblock a user.
This response returns no message body.

L<https://docs.github.com/rest/users/blocking?apiVersion=2026-03-10#unblock-a-user>

=item * users/unfollow

C<DELETE /user/following/{username}>. Unfollow a user.
This response returns no message body. A classic token needs the
C<user:follow> scope.

L<https://docs.github.com/rest/users/followers?apiVersion=2026-03-10#unfollow-a-user>

=item * users/update-authenticated

C<PATCH /user>. Update the token user. It takes any of C<name>,
C<email>, C<blog>, C<twitter_username>, C<company>, C<location>,
C<hireable>, and C<bio>, and returns the updated L<Ghojo::Type::User>.

L<https://docs.github.com/rest/users/users?apiVersion=2026-03-10#update-the-authenticated-user>

=item * users/update-issue-field-for-authenticated-user

C<PATCH /user/issue-fields/{issue_field_id}>. Update an issue field.
It needs C<issue_field_id>, and takes any of C<name>,
C<description>, C<visibility>, and C<options>; with none of them, it
sends an empty update. A new C<options> replaces all of the field's
options; include an option's C<id> to keep it. A success holds the
updated L<Ghojo::Type::User::IssueField>. A classic token needs the
C<user> scope.

L<https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#update-an-issue-field>

=item * users/update-issue-type-for-authenticated-user

C<PUT /user/issue-types/{issue_type_id}>. Update an issue type. It
takes C<name>, C<is_enabled>, and an optional C<description> and
C<color>, and returns the updated
L<Ghojo::Type::Organization::IssueType>. A classic token
needs the C<user> scope.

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
