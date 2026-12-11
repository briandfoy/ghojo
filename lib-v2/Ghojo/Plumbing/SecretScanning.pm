package Ghojo::Plumbing::SecretScanning;
use v5.40;

my %Endpoints = (
	'secret-scanning/bulk-create-org-custom-patterns' => {
		method      => 'POST',
		path        => '/orgs/{org}/secret-scanning/custom-patterns',
		parameters  => [
			{ name => 'org',      in => 'path', type => 'string', required => true },
			{ name => 'patterns', in => 'body', type => 'array',  required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => 'created_patterns',
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::SecretScanning::CustomPattern',
		scopes      => [ 'write:org' ],
		summary     => 'Bulk create organization custom patterns',
		docs        => 'https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#bulk-create-organization-custom-patterns',
		},
	'secret-scanning/bulk-create-repo-custom-patterns' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/secret-scanning/custom-patterns',
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string', required => true },
			{ name => 'repo',     in => 'path', type => 'string', required => true },
			{ name => 'patterns', in => 'body', type => 'array',  required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => 'created_patterns',
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::SecretScanning::CustomPattern',
		scopes      => [ 'repo' ],
		summary     => 'Bulk create repository custom patterns',
		docs        => 'https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#bulk-create-repository-custom-patterns',
		},
	'secret-scanning/bulk-delete-org-custom-patterns' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/secret-scanning/custom-patterns',
		parameters  => [
			{ name => 'org',                in => 'path', type => 'string', required => true  },
			{ name => 'patterns',           in => 'body', type => 'array',  required => true  },
			{ name => 'post_delete_action', in => 'body', type => 'string', required => false },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'write:org' ],
		summary     => 'Bulk delete organization custom patterns',
		docs        => 'https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#bulk-delete-organization-custom-patterns',
		},
	'secret-scanning/bulk-delete-repo-custom-patterns' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/secret-scanning/custom-patterns',
		parameters  => [
			{ name => 'owner',              in => 'path', type => 'string', required => true  },
			{ name => 'repo',               in => 'path', type => 'string', required => true  },
			{ name => 'patterns',           in => 'body', type => 'array',  required => true  },
			{ name => 'post_delete_action', in => 'body', type => 'string', required => false },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Bulk delete repository custom patterns',
		docs        => 'https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#bulk-delete-repository-custom-patterns',
		},
	'secret-scanning/create-push-protection-bypass' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/secret-scanning/push-protection-bypasses',
		parameters  => [
			{ name => 'owner',          in => 'path', type => 'string', required => true },
			{ name => 'repo',           in => 'path', type => 'string', required => true },
			{ name => 'reason',         in => 'body', type => 'string', required => true },
			{ name => 'placeholder_id', in => 'body', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::SecretScanningPushProtectionBypass',
		scopes      => [ 'repo' ],
		summary     => 'Create a push protection bypass',
		docs        => 'https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#create-a-push-protection-bypass',
		},
	'secret-scanning/get-alert' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}',
		stub        => true,
		parameters  => [
			{ name => 'owner',        in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',         in => 'path',  type => 'string',  required => true  },
			{ name => 'alert_number', in => 'path',  type => 'integer', required => true  },
			{ name => 'hide_secret',  in => 'query', type => 'boolean', required => false },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Repository::SecretScanningAlert',
		scopes      => [ 'repo', 'security_events' ],
		summary     => 'Get a secret scanning alert',
		docs        => 'https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#get-a-secret-scanning-alert',
		},
	'secret-scanning/get-scan-history' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/secret-scanning/scan-history',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::SecretScanningScanHistory',
		scopes      => [ 'repo', 'security_events' ],
		summary     => 'Get secret scanning scan history for a repository',
		docs        => 'https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#get-secret-scanning-scan-history-for-a-repository',
		},
	'secret-scanning/list-alerts-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/secret-scanning/alerts',
		stub        => true,
		parameters  => [
			{ name => 'org',                  in => 'path',  type => 'string',  required => true  },
			{ name => 'state',                in => 'query', type => 'string',  required => false },
			{ name => 'secret_type',          in => 'query', type => 'string',  required => false },
			{ name => 'exclude_secret_types', in => 'query', type => 'string',  required => false },
			{ name => 'exclude_providers',    in => 'query', type => 'string',  required => false },
			{ name => 'providers',            in => 'query', type => 'string',  required => false },
			{ name => 'resolution',           in => 'query', type => 'string',  required => false },
			{ name => 'assignee',             in => 'query', type => 'string',  required => false },
			{ name => 'sort',                 in => 'query', type => 'string',  required => false },
			{ name => 'direction',            in => 'query', type => 'string',  required => false },
			{ name => 'page',                 in => 'query', type => 'integer', required => false },
			{ name => 'per_page',             in => 'query', type => 'integer', required => false },
			{ name => 'before',               in => 'query', type => 'string',  required => false },
			{ name => 'after',                in => 'query', type => 'string',  required => false },
			{ name => 'validity',             in => 'query', type => 'string',  required => false },
			{ name => 'is_publicly_leaked',   in => 'query', type => 'boolean', required => false },
			{ name => 'is_multi_repo',        in => 'query', type => 'boolean', required => false },
			{ name => 'hide_secret',          in => 'query', type => 'boolean', required => false },
			{ name => 'is_bypassed',          in => 'query', type => 'boolean', required => false },
			{ name => 'included_metadata',    in => 'query', type => 'string',  required => false },
			{ name => 'owner_email_hash',     in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::SecretScanningAlert',
		scopes      => [ 'repo', 'security_events' ],
		summary     => 'List secret scanning alerts for an organization',
		docs        => 'https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#list-secret-scanning-alerts-for-an-organization',
		},
	'secret-scanning/list-alerts-for-repo' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/secret-scanning/alerts',
		stub        => true,
		parameters  => [
			{ name => 'owner',                in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',                 in => 'path',  type => 'string',  required => true  },
			{ name => 'state',                in => 'query', type => 'string',  required => false },
			{ name => 'secret_type',          in => 'query', type => 'string',  required => false },
			{ name => 'exclude_secret_types', in => 'query', type => 'string',  required => false },
			{ name => 'exclude_providers',    in => 'query', type => 'string',  required => false },
			{ name => 'providers',            in => 'query', type => 'string',  required => false },
			{ name => 'resolution',           in => 'query', type => 'string',  required => false },
			{ name => 'assignee',             in => 'query', type => 'string',  required => false },
			{ name => 'sort',                 in => 'query', type => 'string',  required => false },
			{ name => 'direction',            in => 'query', type => 'string',  required => false },
			{ name => 'page',                 in => 'query', type => 'integer', required => false },
			{ name => 'per_page',             in => 'query', type => 'integer', required => false },
			{ name => 'before',               in => 'query', type => 'string',  required => false },
			{ name => 'after',                in => 'query', type => 'string',  required => false },
			{ name => 'validity',             in => 'query', type => 'string',  required => false },
			{ name => 'is_publicly_leaked',   in => 'query', type => 'boolean', required => false },
			{ name => 'is_multi_repo',        in => 'query', type => 'boolean', required => false },
			{ name => 'hide_secret',          in => 'query', type => 'boolean', required => false },
			{ name => 'is_bypassed',          in => 'query', type => 'boolean', required => false },
			{ name => 'included_metadata',    in => 'query', type => 'string',  required => false },
			{ name => 'owner_email_hash',     in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::SecretScanningAlert',
		scopes      => [ 'repo', 'security_events' ],
		summary     => 'List secret scanning alerts for a repository',
		docs        => 'https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#list-secret-scanning-alerts-for-a-repository',
		},
	'secret-scanning/list-locations-for-alert' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}/locations',
		stub        => true,
		parameters  => [
			{ name => 'owner',        in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',         in => 'path',  type => 'string',  required => true  },
			{ name => 'alert_number', in => 'path',  type => 'integer', required => true  },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::SecretScanningAlert::Location',
		scopes      => [ 'repo', 'security_events' ],
		summary     => 'List locations for a secret scanning alert',
		docs        => 'https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#list-locations-for-a-secret-scanning-alert',
		},
	'secret-scanning/list-org-custom-patterns' => {
		method      => 'GET',
		path        => '/orgs/{org}/secret-scanning/custom-patterns',
		stub        => true,
		parameters  => [
			{ name => 'org',             in => 'path',  type => 'string', required => true  },
			{ name => 'state',           in => 'query', type => 'string', required => false },
			{ name => 'push_protection', in => 'query', type => 'string', required => false },
			{ name => 'sort',            in => 'query', type => 'string', required => false },
			{ name => 'direction',       in => 'query', type => 'string', required => false },
			{ name => 'before',          in => 'query', type => 'string', required => false },
			{ name => 'after',           in => 'query', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::SecretScanning::CustomPattern',
		scopes      => [ 'read:org' ],
		summary     => 'List organization custom patterns',
		docs        => 'https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#list-organization-custom-patterns',
		},
	'secret-scanning/list-org-pattern-configs' => {
		method      => 'GET',
		path        => '/orgs/{org}/secret-scanning/pattern-configurations',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::SecretScanningPatternConfiguration',
		scopes      => [ 'read:org' ],
		summary     => 'List organization pattern configurations',
		docs        => 'https://docs.github.com/rest/secret-scanning/push-protection?apiVersion=2026-03-10#list-organization-pattern-configurations',
		},
	'secret-scanning/list-repo-custom-patterns' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/secret-scanning/custom-patterns',
		stub        => true,
		parameters  => [
			{ name => 'owner',           in => 'path',  type => 'string', required => true  },
			{ name => 'repo',            in => 'path',  type => 'string', required => true  },
			{ name => 'state',           in => 'query', type => 'string', required => false },
			{ name => 'push_protection', in => 'query', type => 'string', required => false },
			{ name => 'sort',            in => 'query', type => 'string', required => false },
			{ name => 'direction',       in => 'query', type => 'string', required => false },
			{ name => 'before',          in => 'query', type => 'string', required => false },
			{ name => 'after',           in => 'query', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::SecretScanning::CustomPattern',
		scopes      => [ 'repo' ],
		summary     => 'List repository custom patterns',
		docs        => 'https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#list-repository-custom-patterns',
		},
	'secret-scanning/update-alert' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}',
		parameters  => [
			{ name => 'owner',              in => 'path', type => 'string',  required => true  },
			{ name => 'repo',               in => 'path', type => 'string',  required => true  },
			{ name => 'alert_number',       in => 'path', type => 'integer', required => true  },
			{ name => 'state',              in => 'body', type => 'string',  required => false },
			{ name => 'resolution',         in => 'body', type => 'string',  required => false },
			{ name => 'resolution_comment', in => 'body', type => 'string',  required => false },
			{ name => 'assignee',           in => 'body', type => 'string',  required => false },
			{ name => 'validity',           in => 'body', type => 'string',  required => false },
			],
		any_of      => [ [ 'state' ], [ 'assignee' ], [ 'validity' ] ],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::SecretScanningAlert',
		scopes      => [ 'repo', 'security_events' ],
		summary     => 'Update a secret scanning alert',
		docs        => 'https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#update-a-secret-scanning-alert',
		},
	'secret-scanning/update-org-custom-pattern' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/secret-scanning/custom-patterns/{pattern_id}',
		parameters  => [
			{ name => 'org',                    in => 'path', type => 'string',  required => true  },
			{ name => 'pattern_id',             in => 'path', type => 'integer', required => true  },
			{ name => 'pattern',                in => 'body', type => 'string',  required => false },
			{ name => 'start_delimiter',        in => 'body', type => 'string',  required => false },
			{ name => 'end_delimiter',          in => 'body', type => 'string',  required => false },
			{ name => 'must_match',             in => 'body', type => 'array',   required => false },
			{ name => 'must_not_match',         in => 'body', type => 'array',   required => false },
			{ name => 'custom_pattern_version', in => 'body', type => 'string',  required => true  },
			],
		any_of      => [ [ 'pattern' ], [ 'start_delimiter' ], [ 'end_delimiter' ], [ 'must_match' ], [ 'must_not_match' ] ],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::SecretScanning::CustomPattern',
		scopes      => [ 'write:org' ],
		summary     => 'Update an organization custom pattern',
		docs        => 'https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#update-an-organization-custom-pattern',
		},
	'secret-scanning/update-org-pattern-configs' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/secret-scanning/pattern-configurations',
		parameters  => [
			{ name => 'org',                       in => 'path', type => 'string', required => true  },
			{ name => 'pattern_config_version',    in => 'body', type => 'string', required => false },
			{ name => 'provider_pattern_settings', in => 'body', type => 'array',  required => false },
			{ name => 'custom_pattern_settings',   in => 'body', type => 'array',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::SecretScanningPatternConfiguration',
		scopes      => [ 'write:org' ],
		summary     => 'Update organization pattern configurations',
		docs        => 'https://docs.github.com/rest/secret-scanning/push-protection?apiVersion=2026-03-10#update-organization-pattern-configurations',
		},
	'secret-scanning/update-repo-custom-pattern' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/secret-scanning/custom-patterns/{pattern_id}',
		parameters  => [
			{ name => 'owner',                  in => 'path', type => 'string',  required => true  },
			{ name => 'repo',                   in => 'path', type => 'string',  required => true  },
			{ name => 'pattern_id',             in => 'path', type => 'integer', required => true  },
			{ name => 'pattern',                in => 'body', type => 'string',  required => false },
			{ name => 'start_delimiter',        in => 'body', type => 'string',  required => false },
			{ name => 'end_delimiter',          in => 'body', type => 'string',  required => false },
			{ name => 'must_match',             in => 'body', type => 'array',   required => false },
			{ name => 'must_not_match',         in => 'body', type => 'array',   required => false },
			{ name => 'custom_pattern_version', in => 'body', type => 'string',  required => true  },
			],
		any_of      => [ [ 'pattern' ], [ 'start_delimiter' ], [ 'end_delimiter' ], [ 'must_match' ], [ 'must_not_match' ] ],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::SecretScanning::CustomPattern',
		scopes      => [ 'repo' ],
		summary     => 'Update a repository custom pattern',
		docs        => 'https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#update-a-repository-custom-pattern',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::SecretScanning - the secret scanning operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::SecretScanning;

	my $endpoint = Ghojo::Plumbing::SecretScanning->endpoints->{'secret-scanning/list-alerts-for-repo'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /repos/{owner}/{repo}/secret-scanning/alerts

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<secret-scanning/>: the secret scanning alerts in a repository or an
organization and where each secret was found, the custom patterns an
organization or repository defines, the push protection settings for
an organization's patterns, push protection bypasses, and a
repository's scan history.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</repos/{owner}/{repo}/secret-scanning/alerts>.

=item * parameters

An array reference of the operation's parameters. Each is a hash
reference with the parameter's C<name>, where it goes (C<in>), its
C<type>, and whether it is C<required>.

=item * any_of

An array reference of field sets. Each set is an array reference of
the body parameters that go together. The call must give every
parameter of at least one set, such as at least one of C<state>,
C<assignee> or C<validity>. Only an entry whose body needs at least
one of several sets has this key.

=item * success

An array reference of the HTTP statuses that mean the operation
worked.

=item * pages

True if the response is a list that comes in pages.

=item * list_key

For a list that GitHub wraps in an object, the key that holds the
list. Otherwise C<undef>.

=item * media_types

A hash reference whose keys are the HTTP statuses of a successful
response and whose values are array references of the media types a
response with that status can have. A status whose response has no
body has an empty array reference.

=item * returns

The L<Ghojo::Type> class of a successful response, C<boolean> for an
operation that answers yes or no with its status, or C<undef> for an
operation that sends no body.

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

=item * secret-scanning/bulk-create-org-custom-patterns

C<POST /orgs/{org}/secret-scanning/custom-patterns>. Create up to 100
custom patterns for an organization at once. It requires C<org> and
C<patterns>, an array reference of hash references, each with a
C<name> and a C<pattern> and optionally C<start_delimiter>,
C<end_delimiter>, C<must_match> and C<must_not_match>. A success holds
a list of the created L<Ghojo::Type::SecretScanning::CustomPattern>.

L<https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#bulk-create-organization-custom-patterns>

=item * secret-scanning/bulk-create-repo-custom-patterns

C<POST /repos/{owner}/{repo}/secret-scanning/custom-patterns>. Create
up to 100 custom patterns for a repository at once. It requires
C<owner>, C<repo> and C<patterns>, like
C<secret-scanning/bulk-create-org-custom-patterns>. A success holds a
list of the created L<Ghojo::Type::SecretScanning::CustomPattern>.

L<https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#bulk-create-repository-custom-patterns>

=item * secret-scanning/bulk-delete-org-custom-patterns

C<DELETE /orgs/{org}/secret-scanning/custom-patterns>. Delete up to
500 of an organization's custom patterns at once. It requires C<org>
and C<patterns>, an array reference of hash references, each with a
C<pattern_id> and optionally its C<custom_pattern_version>, and takes
an optional C<post_delete_action>: C<delete_alerts> (the default) to
remove the patterns' alerts, or C<resolve_alerts> to resolve them.
This response returns no message body.

L<https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#bulk-delete-organization-custom-patterns>

=item * secret-scanning/bulk-delete-repo-custom-patterns

C<DELETE /repos/{owner}/{repo}/secret-scanning/custom-patterns>.
Delete up to 500 of a repository's custom patterns at once. It
requires C<owner>, C<repo> and C<patterns>, and takes an optional
C<post_delete_action>, like
C<secret-scanning/bulk-delete-org-custom-patterns>.
This response returns no message body.

L<https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#bulk-delete-repository-custom-patterns>

=item * secret-scanning/create-push-protection-bypass

C<POST /repos/{owner}/{repo}/secret-scanning/push-protection-bypasses>.
Let a secret that push protection blocked be pushed. It requires
C<owner>, C<repo>, the C<placeholder_id> GitHub gave when it blocked
the push, and a C<reason> (C<false_positive>, C<used_in_tests> or
C<will_fix_later>). The token user must be the one who committed the
secret. A success holds one
L<Ghojo::Type::Repository::SecretScanningPushProtectionBypass>.

L<https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#create-a-push-protection-bypass>

=item * secret-scanning/get-alert

C<GET /repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}>.
Get a secret scanning alert, with the literal secret left out if
C<hide_secret> is true. It returns a
L<Ghojo::Type::Repository::SecretScanningAlert> that includes the
alert's metadata. Not implemented yet.

L<https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#get-a-secret-scanning-alert>

=item * secret-scanning/get-scan-history

C<GET /repos/{owner}/{repo}/secret-scanning/scan-history>. Get the
latest secret scanning scans of a repository, by type. It returns a
L<Ghojo::Type::Repository::SecretScanningScanHistory>. Not
implemented yet.

L<https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#get-secret-scanning-scan-history-for-a-repository>

=item * secret-scanning/list-alerts-for-org

C<GET /orgs/{org}/secret-scanning/alerts>. List secret scanning alerts
for an organization's eligible repositories, newest first. It takes
optional filters: C<state> (C<open> or C<resolved>); comma-separated
lists for C<secret_type> or C<exclude_secret_types>, C<providers> or
C<exclude_providers>, C<resolution>, C<validity> and
C<included_metadata>; C<assignee> (a login, C<*> for any or C<none>);
C<owner_email_hash>; and the booleans C<is_publicly_leaked>,
C<is_multi_repo>, C<is_bypassed> and C<hide_secret>. It sorts by
C<sort> and C<direction>, and pages with C<page> and C<per_page> or
with the C<before> and C<after> cursors. It returns a paged list of
L<Ghojo::Type::Repository::SecretScanningAlert>. The token user must
be an administrator or security manager for the organization. Not
implemented yet.

L<https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#list-secret-scanning-alerts-for-an-organization>

=item * secret-scanning/list-alerts-for-repo

C<GET /repos/{owner}/{repo}/secret-scanning/alerts>. List a
repository's secret scanning alerts, newest first. It takes the same
optional filters, sorting and paging as
C<secret-scanning/list-alerts-for-org>. It returns a paged list of
L<Ghojo::Type::Repository::SecretScanningAlert>. The token user must be
an administrator for the repository or its organization. Not
implemented yet.

L<https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#list-secret-scanning-alerts-for-a-repository>

=item * secret-scanning/list-locations-for-alert

C<GET /repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}/locations>.
List the places a secret scanning alert's secret was found, such as
commits, issues, pull requests, discussions and Actions logs. It
returns a paged list of
L<Ghojo::Type::Repository::SecretScanningAlert::Location>. Not
implemented yet.

L<https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#list-locations-for-a-secret-scanning-alert>

=item * secret-scanning/list-org-custom-patterns

C<GET /orgs/{org}/secret-scanning/custom-patterns>. List an
organization's secret scanning custom patterns, optionally only those
in one C<state> (C<published> or C<unpublished>) or with
C<push_protection> C<enabled> or C<disabled>. It sorts by C<sort>
(C<created>, C<updated> or C<name>) and C<direction>, and pages with
the C<before> and C<after> cursors. It returns a paged list of
L<Ghojo::Type::SecretScanning::CustomPattern>. Not implemented yet.

L<https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#list-organization-custom-patterns>

=item * secret-scanning/list-org-pattern-configs

C<GET /orgs/{org}/secret-scanning/pattern-configurations>. Get an
organization's push protection settings for its provider and custom
patterns. It returns a
L<Ghojo::Type::Organization::SecretScanningPatternConfiguration>.
Not implemented yet.

L<https://docs.github.com/rest/secret-scanning/push-protection?apiVersion=2026-03-10#list-organization-pattern-configurations>

=item * secret-scanning/list-repo-custom-patterns

C<GET /repos/{owner}/{repo}/secret-scanning/custom-patterns>. List a
repository's secret scanning custom patterns. It takes the same
optional filters, sorting and paging as
C<secret-scanning/list-org-custom-patterns>. It returns a paged list of
L<Ghojo::Type::SecretScanning::CustomPattern>. Not implemented yet.

L<https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#list-repository-custom-patterns>

=item * secret-scanning/update-alert

C<PATCH /repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}>.
Update a secret scanning alert. It requires C<owner>, C<repo> and
C<alert_number>, and at least one of C<state>, C<assignee> and
C<validity>: C<state> is C<open> or C<resolved>, and resolving needs a
C<resolution> (C<false_positive>, C<wont_fix>, C<revoked> or
C<used_in_tests>) and takes an optional C<resolution_comment>;
C<assignee> is a login, or C<undef> to unassign the alert; C<validity>
is C<active>, C<inactive>, or C<undef> to clear the override. The
token user must be an administrator for the repository or its
organization. A success holds the updated
L<Ghojo::Type::Repository::SecretScanningAlert>.

L<https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#update-a-secret-scanning-alert>

=item * secret-scanning/update-org-custom-pattern

C<PATCH /orgs/{org}/secret-scanning/custom-patterns/{pattern_id}>.
Update an organization's custom pattern. It requires C<org>,
C<pattern_id>, the pattern's current C<custom_pattern_version>, and at
least one of C<pattern>, C<start_delimiter>, C<end_delimiter>,
C<must_match> and C<must_not_match>; the last two are array
references of regular expressions. A success holds the updated
L<Ghojo::Type::SecretScanning::CustomPattern>.

L<https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#update-an-organization-custom-pattern>

=item * secret-scanning/update-org-pattern-configs

C<PATCH /orgs/{org}/secret-scanning/pattern-configurations>. Update an
organization's push protection settings for its patterns. It requires
C<org>, and takes these optional arguments: C<pattern_config_version>,
the version being updated; C<provider_pattern_settings>, an array
reference of hash references with a C<token_type> and a
C<push_protection_setting> (C<not-set>, C<disabled> or C<enabled>);
and C<custom_pattern_settings>, the same for custom patterns
(C<disabled> or C<enabled>), each with its C<custom_pattern_version>.
A call with none of them sends an empty object. A success holds a
L<Ghojo::Type::Organization::SecretScanningPatternConfiguration>
that holds only the new C<pattern_config_version>.

L<https://docs.github.com/rest/secret-scanning/push-protection?apiVersion=2026-03-10#update-organization-pattern-configurations>

=item * secret-scanning/update-repo-custom-pattern

C<PATCH /repos/{owner}/{repo}/secret-scanning/custom-patterns/{pattern_id}>.
Update a repository's custom pattern. It requires C<owner>, C<repo>,
C<pattern_id>, the pattern's current C<custom_pattern_version>, and at
least one of C<pattern>, C<start_delimiter>, C<end_delimiter>,
C<must_match> and C<must_not_match>, like
C<secret-scanning/update-org-custom-pattern>. A success holds the
updated L<Ghojo::Type::SecretScanning::CustomPattern>.

L<https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#update-a-repository-custom-pattern>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<secret-scanning> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
