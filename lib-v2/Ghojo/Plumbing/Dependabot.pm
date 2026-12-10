package Ghojo::Plumbing::Dependabot;
use v5.40;

my %Endpoints = (
	'dependabot/add-selected-repo-to-org-secret' => {
		method      => 'PUT',
		path        => '/orgs/{org}/dependabot/secrets/{secret_name}/repositories/{repository_id}',
		parameters  => [
			{ name => 'org',           in => 'path', type => 'string',  required => true },
			{ name => 'secret_name',   in => 'path', type => 'string',  required => true },
			{ name => 'repository_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Add selected repository to an organization secret',
		docs        => 'https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#add-selected-repository-to-an-organization-secret',
		},
	'dependabot/create-or-update-org-secret' => {
		method      => 'PUT',
		path        => '/orgs/{org}/dependabot/secrets/{secret_name}',
		parameters  => [
			{ name => 'org',                     in => 'path', type => 'string', required => true  },
			{ name => 'secret_name',             in => 'path', type => 'string', required => true  },
			{ name => 'encrypted_value',         in => 'body', type => 'string', required => false },
			{ name => 'key_id',                  in => 'body', type => 'string', required => false },
			{ name => 'visibility',              in => 'body', type => 'string', required => true  },
			{ name => 'selected_repository_ids', in => 'body', type => 'array',  required => false },
			],
		success     => [ 201, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Create or update an organization secret',
		docs        => 'https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#create-or-update-an-organization-secret',
		},
	'dependabot/create-or-update-repo-secret' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/dependabot/secrets/{secret_name}',
		parameters  => [
			{ name => 'owner',           in => 'path', type => 'string', required => true  },
			{ name => 'repo',            in => 'path', type => 'string', required => true  },
			{ name => 'secret_name',     in => 'path', type => 'string', required => true  },
			{ name => 'encrypted_value', in => 'body', type => 'string', required => false },
			{ name => 'key_id',          in => 'body', type => 'string', required => false },
			],
		success     => [ 201, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Create or update a repository secret',
		docs        => 'https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#create-or-update-a-repository-secret',
		},
	'dependabot/delete-org-secret' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/dependabot/secrets/{secret_name}',
		parameters  => [
			{ name => 'org',         in => 'path', type => 'string', required => true },
			{ name => 'secret_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Delete an organization secret',
		docs        => 'https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#delete-an-organization-secret',
		},
	'dependabot/delete-repo-secret' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/dependabot/secrets/{secret_name}',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string', required => true },
			{ name => 'repo',        in => 'path', type => 'string', required => true },
			{ name => 'secret_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Delete a repository secret',
		docs        => 'https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#delete-a-repository-secret',
		},
	'dependabot/get-alert' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/dependabot/alerts/{alert_number}',
		stub    => true,
		summary => 'Get a Dependabot alert',
		docs    => 'https://docs.github.com/rest/dependabot/alerts?apiVersion=2026-03-10#get-a-dependabot-alert',
		},
	'dependabot/get-org-public-key' => {
		method      => 'GET',
		path        => '/orgs/{org}/dependabot/secrets/public-key',
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Secret::PublicKey',
		scopes      => [ 'admin:org' ],
		summary     => 'Get an organization public key',
		docs        => 'https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#get-an-organization-public-key',
		},
	'dependabot/get-org-secret' => {
		method      => 'GET',
		path        => '/orgs/{org}/dependabot/secrets/{secret_name}',
		parameters  => [
			{ name => 'org',         in => 'path', type => 'string', required => true },
			{ name => 'secret_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Secret',
		scopes      => [ 'admin:org' ],
		summary     => 'Get an organization secret',
		docs        => 'https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#get-an-organization-secret',
		},
	'dependabot/get-repo-public-key' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/dependabot/secrets/public-key',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Secret::PublicKey',
		scopes      => [ 'repo' ],
		summary     => 'Get a repository public key',
		docs        => 'https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#get-a-repository-public-key',
		},
	'dependabot/get-repo-secret' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/dependabot/secrets/{secret_name}',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string', required => true },
			{ name => 'repo',        in => 'path', type => 'string', required => true },
			{ name => 'secret_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Secret',
		scopes      => [ 'repo' ],
		summary     => 'Get a repository secret',
		docs        => 'https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#get-a-repository-secret',
		},
	'dependabot/get-repository-runner-settings' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/dependabot/runner-settings',
		stub    => true,
		summary => 'Get repository Dependabot runner settings',
		docs    => 'https://docs.github.com/rest/dependabot/runner-settings?apiVersion=2026-03-10#get-repository-dependabot-runner-settings',
		},
	'dependabot/list-alerts-for-enterprise' => {
		method  => 'GET',
		path    => '/enterprises/{enterprise}/dependabot/alerts',
		stub    => true,
		summary => 'List Dependabot alerts for an enterprise',
		docs    => 'https://docs.github.com/rest/dependabot/alerts?apiVersion=2026-03-10#list-dependabot-alerts-for-an-enterprise',
		},
	'dependabot/list-alerts-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/dependabot/alerts',
		stub    => true,
		summary => 'List Dependabot alerts for an organization',
		docs    => 'https://docs.github.com/rest/dependabot/alerts?apiVersion=2026-03-10#list-dependabot-alerts-for-an-organization',
		},
	'dependabot/list-alerts-for-repo' => {
		method  => 'GET',
		path    => '/repos/{owner}/{repo}/dependabot/alerts',
		stub    => true,
		summary => 'List Dependabot alerts for a repository',
		docs    => 'https://docs.github.com/rest/dependabot/alerts?apiVersion=2026-03-10#list-dependabot-alerts-for-a-repository',
		},
	'dependabot/list-org-secrets' => {
		method      => 'GET',
		path        => '/orgs/{org}/dependabot/secrets',
		parameters  => [
			{ name => 'org',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'secrets',
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Secret',
		scopes      => [ 'admin:org' ],
		summary     => 'List organization secrets',
		docs        => 'https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#list-organization-secrets',
		},
	'dependabot/list-repo-secrets' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/dependabot/secrets',
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'secrets',
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Secret',
		scopes      => [ 'repo' ],
		summary     => 'List repository secrets',
		docs        => 'https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#list-repository-secrets',
		},
	'dependabot/list-selected-repos-for-org-secret' => {
		method  => 'GET',
		path    => '/orgs/{org}/dependabot/secrets/{secret_name}/repositories',
		stub    => true,
		summary => 'List selected repositories for an organization secret',
		docs    => 'https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#list-selected-repositories-for-an-organization-secret',
		},
	'dependabot/remove-selected-repo-from-org-secret' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/dependabot/secrets/{secret_name}/repositories/{repository_id}',
		parameters  => [
			{ name => 'org',           in => 'path', type => 'string',  required => true },
			{ name => 'secret_name',   in => 'path', type => 'string',  required => true },
			{ name => 'repository_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Remove selected repository from an organization secret',
		docs        => 'https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#remove-selected-repository-from-an-organization-secret',
		},
	'dependabot/repository-access-for-enterprise' => {
		method  => 'GET',
		path    => '/enterprises/{enterprise}/dependabot/repository-access',
		stub    => true,
		summary => 'Lists the repositories Dependabot can access in an enterprise',
		docs    => 'https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#lists-the-repositories-dependabot-can-access-in-an-enterprise',
		},
	'dependabot/repository-access-for-org' => {
		method  => 'GET',
		path    => '/orgs/{org}/dependabot/repository-access',
		stub    => true,
		summary => 'Lists the repositories Dependabot can access in an organization',
		docs    => 'https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#lists-the-repositories-dependabot-can-access-in-an-organization',
		},
	'dependabot/set-repository-access-default-level' => {
		method  => 'PUT',
		path    => '/orgs/{org}/dependabot/repository-access/default-level',
		stub    => true,
		summary => 'Set the default repository access level for Dependabot',
		docs    => 'https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#set-the-default-repository-access-level-for-dependabot',
		},
	'dependabot/set-repository-access-default-level-for-enterprise' => {
		method  => 'PUT',
		path    => '/enterprises/{enterprise}/dependabot/repository-access/default-level',
		stub    => true,
		summary => 'Set the default repository access level for Dependabot in an enterprise',
		docs    => 'https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#set-the-default-repository-access-level-for-dependabot-in-an-enterprise',
		},
	'dependabot/set-repository-runner-settings' => {
		method  => 'PUT',
		path    => '/repos/{owner}/{repo}/dependabot/runner-settings',
		stub    => true,
		summary => 'Set repository Dependabot runner settings',
		docs    => 'https://docs.github.com/rest/dependabot/runner-settings?apiVersion=2026-03-10#set-repository-dependabot-runner-settings',
		},
	'dependabot/set-selected-repos-for-org-secret' => {
		method      => 'PUT',
		path        => '/orgs/{org}/dependabot/secrets/{secret_name}/repositories',
		parameters  => [
			{ name => 'org',                     in => 'path', type => 'string', required => true },
			{ name => 'secret_name',             in => 'path', type => 'string', required => true },
			{ name => 'selected_repository_ids', in => 'body', type => 'array',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Set selected repositories for an organization secret',
		docs        => 'https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#set-selected-repositories-for-an-organization-secret',
		},
	'dependabot/update-alert' => {
		method  => 'PATCH',
		path    => '/repos/{owner}/{repo}/dependabot/alerts/{alert_number}',
		stub    => true,
		summary => 'Update a Dependabot alert',
		docs    => 'https://docs.github.com/rest/dependabot/alerts?apiVersion=2026-03-10#update-a-dependabot-alert',
		},
	'dependabot/update-repository-access-for-enterprise' => {
		method  => 'PATCH',
		path    => '/enterprises/{enterprise}/dependabot/repository-access',
		stub    => true,
		summary => q(Updates Dependabot's repository access list for an enterprise),
		docs    => 'https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#updates-dependabots-repository-access-list-for-an-enterprise',
		},
	'dependabot/update-repository-access-for-org' => {
		method  => 'PATCH',
		path    => '/orgs/{org}/dependabot/repository-access',
		stub    => true,
		summary => q(Updates Dependabot's repository access list for an organization),
		docs    => 'https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#updates-dependabots-repository-access-list-for-an-organization',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Dependabot - the Dependabot operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Dependabot;

	my $endpoint = Ghojo::Plumbing::Dependabot->endpoints->{'dependabot/get-repo-secret'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /repos/{owner}/{repo}/dependabot/secrets/{secret_name}

=head1 DESCRIPTION

This is the table of operations in GitHub's C<dependabot> category.
The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</repos/{owner}/{repo}/dependabot/secrets>.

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

The L<Ghojo::Type> class of a successful response, or C<undef> if a
successful response has nothing in it.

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

To create or update a secret, encrypt its value with the public key
from the matching C<get-*-public-key> operation, then pass the
encrypted value, Base64 encoded, as C<encrypted_value> and the key's
C<key_id> as C<key_id>. Ghojo does not encrypt the value for you.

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

=item * dependabot/add-selected-repo-to-org-secret

C<PUT /orgs/{org}/dependabot/secrets/{secret_name}/repositories/{repository_id}>.
Add selected repository to an organization secret. It returns nothing.

L<https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#add-selected-repository-to-an-organization-secret>

=item * dependabot/create-or-update-org-secret

C<PUT /orgs/{org}/dependabot/secrets/{secret_name}>. Create or update an
organization secret. It returns nothing.

L<https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#create-or-update-an-organization-secret>

=item * dependabot/create-or-update-repo-secret

C<PUT /repos/{owner}/{repo}/dependabot/secrets/{secret_name}>. Create or
update a repository secret. It returns nothing.

L<https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#create-or-update-a-repository-secret>

=item * dependabot/delete-org-secret

C<DELETE /orgs/{org}/dependabot/secrets/{secret_name}>. Delete an
organization secret. It returns nothing.

L<https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#delete-an-organization-secret>

=item * dependabot/delete-repo-secret

C<DELETE /repos/{owner}/{repo}/dependabot/secrets/{secret_name}>. Delete a
repository secret. It returns nothing.

L<https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#delete-a-repository-secret>

=item * dependabot/get-alert

C<GET /repos/{owner}/{repo}/dependabot/alerts/{alert_number}>. Get a Dependabot alert. Not implemented yet.

L<https://docs.github.com/rest/dependabot/alerts?apiVersion=2026-03-10#get-a-dependabot-alert>

=item * dependabot/get-org-public-key

C<GET /orgs/{org}/dependabot/secrets/public-key>. Get an organization
public key. It returns a L<Ghojo::Type::Secret::PublicKey>.

L<https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#get-an-organization-public-key>

=item * dependabot/get-org-secret

C<GET /orgs/{org}/dependabot/secrets/{secret_name}>. Get an organization
secret. It returns a L<Ghojo::Type::Secret>.

L<https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#get-an-organization-secret>

=item * dependabot/get-repo-public-key

C<GET /repos/{owner}/{repo}/dependabot/secrets/public-key>. Get a
repository public key. It returns a L<Ghojo::Type::Secret::PublicKey>.

L<https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#get-a-repository-public-key>

=item * dependabot/get-repo-secret

C<GET /repos/{owner}/{repo}/dependabot/secrets/{secret_name}>. Get a
repository secret. It returns a L<Ghojo::Type::Secret>.

L<https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#get-a-repository-secret>

=item * dependabot/get-repository-runner-settings

C<GET /repos/{owner}/{repo}/dependabot/runner-settings>. Get repository Dependabot runner settings. Not implemented yet.

L<https://docs.github.com/rest/dependabot/runner-settings?apiVersion=2026-03-10#get-repository-dependabot-runner-settings>

=item * dependabot/list-alerts-for-enterprise

C<GET /enterprises/{enterprise}/dependabot/alerts>. List Dependabot alerts for an enterprise. Not implemented yet.

L<https://docs.github.com/rest/dependabot/alerts?apiVersion=2026-03-10#list-dependabot-alerts-for-an-enterprise>

=item * dependabot/list-alerts-for-org

C<GET /orgs/{org}/dependabot/alerts>. List Dependabot alerts for an organization. Not implemented yet.

L<https://docs.github.com/rest/dependabot/alerts?apiVersion=2026-03-10#list-dependabot-alerts-for-an-organization>

=item * dependabot/list-alerts-for-repo

C<GET /repos/{owner}/{repo}/dependabot/alerts>. List Dependabot alerts for a repository. Not implemented yet.

L<https://docs.github.com/rest/dependabot/alerts?apiVersion=2026-03-10#list-dependabot-alerts-for-a-repository>

=item * dependabot/list-org-secrets

C<GET /orgs/{org}/dependabot/secrets>. List organization secrets. It
returns a paged list of L<Ghojo::Type::Secret>.

L<https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#list-organization-secrets>

=item * dependabot/list-repo-secrets

C<GET /repos/{owner}/{repo}/dependabot/secrets>. List repository secrets.
It returns a paged list of L<Ghojo::Type::Secret>.

L<https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#list-repository-secrets>

=item * dependabot/list-selected-repos-for-org-secret

C<GET /orgs/{org}/dependabot/secrets/{secret_name}/repositories>. List selected repositories for an organization secret. Not implemented yet.

L<https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#list-selected-repositories-for-an-organization-secret>

=item * dependabot/remove-selected-repo-from-org-secret

C<DELETE /orgs/{org}/dependabot/secrets/{secret_name}/repositories/{repository_id}>.
Remove selected repository from an organization secret. It returns
nothing.

L<https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#remove-selected-repository-from-an-organization-secret>

=item * dependabot/repository-access-for-enterprise

C<GET /enterprises/{enterprise}/dependabot/repository-access>. Lists the repositories Dependabot can access in an enterprise. Not implemented yet.

L<https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#lists-the-repositories-dependabot-can-access-in-an-enterprise>

=item * dependabot/repository-access-for-org

C<GET /orgs/{org}/dependabot/repository-access>. Lists the repositories Dependabot can access in an organization. Not implemented yet.

L<https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#lists-the-repositories-dependabot-can-access-in-an-organization>

=item * dependabot/set-repository-access-default-level

C<PUT /orgs/{org}/dependabot/repository-access/default-level>. Set the default repository access level for Dependabot. Not implemented yet.

L<https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#set-the-default-repository-access-level-for-dependabot>

=item * dependabot/set-repository-access-default-level-for-enterprise

C<PUT /enterprises/{enterprise}/dependabot/repository-access/default-level>. Set the default repository access level for Dependabot in an enterprise. Not implemented yet.

L<https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#set-the-default-repository-access-level-for-dependabot-in-an-enterprise>

=item * dependabot/set-repository-runner-settings

C<PUT /repos/{owner}/{repo}/dependabot/runner-settings>. Set repository Dependabot runner settings. Not implemented yet.

L<https://docs.github.com/rest/dependabot/runner-settings?apiVersion=2026-03-10#set-repository-dependabot-runner-settings>

=item * dependabot/set-selected-repos-for-org-secret

C<PUT /orgs/{org}/dependabot/secrets/{secret_name}/repositories>. Set
selected repositories for an organization secret. It returns nothing.

L<https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#set-selected-repositories-for-an-organization-secret>

=item * dependabot/update-alert

C<PATCH /repos/{owner}/{repo}/dependabot/alerts/{alert_number}>. Update a Dependabot alert. Not implemented yet.

L<https://docs.github.com/rest/dependabot/alerts?apiVersion=2026-03-10#update-a-dependabot-alert>

=item * dependabot/update-repository-access-for-enterprise

C<PATCH /enterprises/{enterprise}/dependabot/repository-access>. Updates Dependabot's repository access list for an enterprise. Not implemented yet.

L<https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#updates-dependabots-repository-access-list-for-an-enterprise>

=item * dependabot/update-repository-access-for-org

C<PATCH /orgs/{org}/dependabot/repository-access>. Updates Dependabot's repository access list for an organization. Not implemented yet.

L<https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#updates-dependabots-repository-access-list-for-an-organization>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<dependabot> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
