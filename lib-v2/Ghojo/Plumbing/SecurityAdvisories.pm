package Ghojo::Plumbing::SecurityAdvisories;
use v5.40;

my %Endpoints = (
	'security-advisories/create-fork' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/security-advisories/{ghsa_id}/forks',
		parameters  => [
			{ name => 'owner',   in => 'path', type => 'string', required => true },
			{ name => 'repo',    in => 'path', type => 'string', required => true },
			{ name => 'ghsa_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 202 ],
		pages       => false,
		list_key    => undef,
		media_types => { 202 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository',
		scopes      => [],
		summary     => 'Create a temporary private fork',
		docs        => 'https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#create-a-temporary-private-fork',
		},
	'security-advisories/create-private-vulnerability-report' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/security-advisories/reports',
		parameters  => [
			{ name => 'owner',              in => 'path', type => 'string',  required => true  },
			{ name => 'repo',               in => 'path', type => 'string',  required => true  },
			{ name => 'summary',            in => 'body', type => 'string',  required => true  },
			{ name => 'description',        in => 'body', type => 'string',  required => true  },
			{ name => 'vulnerabilities',    in => 'body', type => 'array',   required => false },
			{ name => 'cwe_ids',            in => 'body', type => 'array',   required => false },
			{ name => 'severity',           in => 'body', type => 'string',  required => false },
			{ name => 'cvss_vector_string', in => 'body', type => 'string',  required => false },
			{ name => 'start_private_fork', in => 'body', type => 'boolean', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Advisory',
		scopes      => [],
		summary     => 'Privately report a security vulnerability',
		docs        => 'https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#privately-report-a-security-vulnerability',
		},
	'security-advisories/create-repository-advisory' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/security-advisories',
		parameters  => [
			{ name => 'owner',              in => 'path', type => 'string',  required => true  },
			{ name => 'repo',               in => 'path', type => 'string',  required => true  },
			{ name => 'summary',            in => 'body', type => 'string',  required => true  },
			{ name => 'description',        in => 'body', type => 'string',  required => true  },
			{ name => 'cve_id',             in => 'body', type => 'string',  required => false },
			{ name => 'vulnerabilities',    in => 'body', type => 'array',   required => true  },
			{ name => 'cwe_ids',            in => 'body', type => 'array',   required => false },
			{ name => 'credits',            in => 'body', type => 'array',   required => false },
			{ name => 'severity',           in => 'body', type => 'string',  required => false },
			{ name => 'cvss_vector_string', in => 'body', type => 'string',  required => false },
			{ name => 'start_private_fork', in => 'body', type => 'boolean', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Advisory',
		scopes      => [ 'repo', 'repository_advisories:write' ],
		summary     => 'Create a repository security advisory',
		docs        => 'https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#create-a-repository-security-advisory',
		},
	'security-advisories/create-repository-advisory-comment' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments',
		parameters  => [
			{ name => 'owner',   in => 'path', type => 'string', required => true },
			{ name => 'repo',    in => 'path', type => 'string', required => true },
			{ name => 'ghsa_id', in => 'path', type => 'string', required => true },
			{ name => 'body',    in => 'body', type => 'string', required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Advisory::Comment',
		scopes      => [],
		summary     => 'Create a repository advisory comment',
		docs        => 'https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#create-a-repository-advisory-comment',
		},
	'security-advisories/create-repository-advisory-cve-request' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/security-advisories/{ghsa_id}/cve',
		parameters  => [
			{ name => 'owner',   in => 'path', type => 'string', required => true },
			{ name => 'repo',    in => 'path', type => 'string', required => true },
			{ name => 'ghsa_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 202 ],
		pages       => false,
		list_key    => undef,
		media_types => { 202 => [ 'application/json' ] },
		returns     => 'empty_object',
		scopes      => [ 'repo', 'repository_advisories:write' ],
		summary     => 'Request a CVE for a repository security advisory',
		docs        => 'https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#request-a-cve-for-a-repository-security-advisory',
		},
	'security-advisories/get-global-advisory' => {
		method      => 'GET',
		path        => '/advisories/{ghsa_id}',
		stub        => true,
		parameters  => [
			{ name => 'ghsa_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Advisory',
		scopes      => [],
		summary     => 'Get a global security advisory',
		docs        => 'https://docs.github.com/rest/security-advisories/global-advisories?apiVersion=2026-03-10#get-a-global-security-advisory',
		},
	'security-advisories/get-repository-advisory' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/security-advisories/{ghsa_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',   in => 'path', type => 'string', required => true },
			{ name => 'repo',    in => 'path', type => 'string', required => true },
			{ name => 'ghsa_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Advisory',
		scopes      => [],
		private_scopes => [ 'repo', 'repository_advisories:read' ],
		summary     => 'Get a repository security advisory',
		docs        => 'https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#get-a-repository-security-advisory',
		},
	'security-advisories/get-repository-advisory-comment' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true },
			{ name => 'repo',       in => 'path', type => 'string',  required => true },
			{ name => 'ghsa_id',    in => 'path', type => 'string',  required => true },
			{ name => 'comment_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Advisory::Comment',
		scopes      => [],
		private_scopes => [ 'repo', 'repository_advisories:read' ],
		summary     => 'Get a repository advisory comment',
		docs        => 'https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#get-a-repository-advisory-comment',
		},
	'security-advisories/list-global-advisories' => {
		method      => 'GET',
		path        => '/advisories',
		stub        => true,
		parameters  => [
			{ name => 'ghsa_id',         in => 'query', type => 'string',  required => false },
			{ name => 'type',            in => 'query', type => 'string',  required => false },
			{ name => 'cve_id',          in => 'query', type => 'string',  required => false },
			{ name => 'ecosystem',       in => 'query', type => 'string',  required => false },
			{ name => 'severity',        in => 'query', type => 'string',  required => false },
			{ name => 'cwes',            in => 'query', type => 'string',  required => false },
			{ name => 'is_withdrawn',    in => 'query', type => 'boolean', required => false },
			{ name => 'affects',         in => 'query', type => 'string',  required => false },
			{ name => 'published',       in => 'query', type => 'string',  required => false },
			{ name => 'updated',         in => 'query', type => 'string',  required => false },
			{ name => 'modified',        in => 'query', type => 'string',  required => false },
			{ name => 'epss_percentage', in => 'query', type => 'string',  required => false },
			{ name => 'epss_percentile', in => 'query', type => 'string',  required => false },
			{ name => 'before',          in => 'query', type => 'string',  required => false },
			{ name => 'after',           in => 'query', type => 'string',  required => false },
			{ name => 'direction',       in => 'query', type => 'string',  required => false },
			{ name => 'per_page',        in => 'query', type => 'integer', required => false },
			{ name => 'sort',            in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Advisory',
		scopes      => [],
		summary     => 'List global security advisories',
		docs        => 'https://docs.github.com/rest/security-advisories/global-advisories?apiVersion=2026-03-10#list-global-security-advisories',
		},
	'security-advisories/list-org-repository-advisories' => {
		method      => 'GET',
		path        => '/orgs/{org}/security-advisories',
		stub        => true,
		parameters  => [
			{ name => 'org',       in => 'path',  type => 'string',  required => true  },
			{ name => 'direction', in => 'query', type => 'string',  required => false },
			{ name => 'sort',      in => 'query', type => 'string',  required => false },
			{ name => 'before',    in => 'query', type => 'string',  required => false },
			{ name => 'after',     in => 'query', type => 'string',  required => false },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'state',     in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Advisory',
		scopes      => [ 'repo', 'repository_advisories:write' ],
		summary     => 'List repository security advisories for an organization',
		docs        => 'https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#list-repository-security-advisories-for-an-organization',
		},
	'security-advisories/list-repository-advisories' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/security-advisories',
		stub        => true,
		parameters  => [
			{ name => 'owner',     in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',      in => 'path',  type => 'string',  required => true  },
			{ name => 'direction', in => 'query', type => 'string',  required => false },
			{ name => 'sort',      in => 'query', type => 'string',  required => false },
			{ name => 'before',    in => 'query', type => 'string',  required => false },
			{ name => 'after',     in => 'query', type => 'string',  required => false },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'state',     in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Advisory',
		scopes      => [],
		private_scopes => [ 'repo', 'repository_advisories:read' ],
		summary     => 'List repository security advisories',
		docs        => 'https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#list-repository-security-advisories',
		},
	'security-advisories/list-repository-advisory-comments' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'ghsa_id',  in => 'path',  type => 'string',  required => true  },
			{ name => 'since',    in => 'query', type => 'string',  required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Advisory::Comment',
		scopes      => [],
		summary     => 'List repository security advisory comments',
		docs        => 'https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#list-repository-security-advisory-comments',
		},
	'security-advisories/update-repository-advisory' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/security-advisories/{ghsa_id}',
		parameters  => [
			{ name => 'owner',               in => 'path', type => 'string', required => true  },
			{ name => 'repo',                in => 'path', type => 'string', required => true  },
			{ name => 'ghsa_id',             in => 'path', type => 'string', required => true  },
			{ name => 'summary',             in => 'body', type => 'string', required => false },
			{ name => 'description',         in => 'body', type => 'string', required => false },
			{ name => 'cve_id',              in => 'body', type => 'string', required => false },
			{ name => 'vulnerabilities',     in => 'body', type => 'array',  required => false },
			{ name => 'cwe_ids',             in => 'body', type => 'array',  required => false },
			{ name => 'credits',             in => 'body', type => 'array',  required => false },
			{ name => 'severity',            in => 'body', type => 'string', required => false },
			{ name => 'cvss_vector_string',  in => 'body', type => 'string', required => false },
			{ name => 'state',               in => 'body', type => 'string', required => false },
			{ name => 'collaborating_users', in => 'body', type => 'array',  required => false },
			{ name => 'collaborating_teams', in => 'body', type => 'array',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Advisory',
		scopes      => [ 'repo', 'repository_advisories:write' ],
		summary     => 'Update a repository security advisory',
		docs        => 'https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#update-a-repository-security-advisory',
		},
	'security-advisories/update-repository-advisory-comment' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id}',
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true },
			{ name => 'repo',       in => 'path', type => 'string',  required => true },
			{ name => 'ghsa_id',    in => 'path', type => 'string',  required => true },
			{ name => 'comment_id', in => 'path', type => 'integer', required => true },
			{ name => 'body',       in => 'body', type => 'string',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Advisory::Comment',
		scopes      => [ 'repo', 'repository_advisories:write' ],
		summary     => 'Update a repository advisory comment',
		docs        => 'https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#update-a-repository-advisory-comment',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::SecurityAdvisories - the security advisory operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::SecurityAdvisories;

	my $endpoint = Ghojo::Plumbing::SecurityAdvisories->endpoints->{'security-advisories/list-repository-advisories'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /repos/{owner}/{repo}/security-advisories

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<security-advisories/>: the global advisories in the GitHub Advisory
Database, and the security advisories of a repository or of every
repository in an organization, with their comments, private
vulnerability reports, CVE requests, and temporary private forks.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</repos/{owner}/{repo}/security-advisories>.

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

For a list that GitHub wraps in an object, the key that holds the
list. Otherwise C<undef>.

=item * media_types

A hash reference whose keys are the HTTP statuses of a successful
response and whose values are array references of the media types a
response with that status can have. A status whose response has no
body has an empty array reference.

=item * returns

The L<Ghojo::Type> class of a successful response, C<boolean> for an
operation that answers yes or no with its status, C<empty_object> for
an operation whose response is an empty JSON object, C<{}>, or
C<undef> for an operation that sends no body. A success for
C<empty_object> or C<undef> holds nothing.

=item * scopes

An array reference of the classic token scopes that every call of the
operation needs. The call needs all of them, not just one.

=item * private_scopes

An array reference of the classic token scopes a call needs as well
when the repository is private. Only the entries that need more for a
private repository have it.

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

=item * security-advisories/create-fork

C<POST /repos/{owner}/{repo}/security-advisories/{ghsa_id}/forks>.
Create a temporary private fork to work on a fix for a repository
security advisory. It needs C<owner>, C<repo> and C<ghsa_id>. GitHub
answers with a 202 before it has made the fork: it makes the fork
later, in the background, and the fork can take up to five minutes to
be ready. A success holds the new fork as a
L<Ghojo::Type::Repository>.

L<https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#create-a-temporary-private-fork>

=item * security-advisories/create-private-vulnerability-report

C<POST /repos/{owner}/{repo}/security-advisories/reports>. Privately
report a security vulnerability to a repository's maintainers. It
needs C<owner>, C<repo>, a C<summary> and a C<description>, and
optionally takes the affected C<vulnerabilities>, C<cwe_ids>, either a
C<severity> or a C<cvss_vector_string>, and C<start_private_fork>. A
success holds the new L<Ghojo::Type::Repository::Advisory>.

L<https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#privately-report-a-security-vulnerability>

=item * security-advisories/create-repository-advisory

C<POST /repos/{owner}/{repo}/security-advisories>. Create a draft
security advisory for a repository. It needs C<owner>, C<repo>, a
C<summary>, a C<description> and the affected C<vulnerabilities>, and
optionally takes C<cve_id>, C<cwe_ids>, C<credits>, and either a
C<severity> or a C<cvss_vector_string>; C<start_private_fork> also
makes a temporary private fork to work on a fix. A success holds the
new L<Ghojo::Type::Repository::Advisory>.

L<https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#create-a-repository-security-advisory>

=item * security-advisories/create-repository-advisory-comment

C<POST /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments>.
Comment on a repository security advisory. It needs C<owner>, C<repo>,
C<ghsa_id> and the comment's C<body>. A success holds the new
L<Ghojo::Type::Repository::Advisory::Comment>.

L<https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#create-a-repository-advisory-comment>

=item * security-advisories/create-repository-advisory-cve-request

C<POST /repos/{owner}/{repo}/security-advisories/{ghsa_id}/cve>.
Request a CVE identification number from GitHub for a repository
security advisory in a public repository. It needs C<owner>, C<repo>
and C<ghsa_id>. GitHub answers with a 202 before it has done the
work: it handles the request later. A success holds no objects.

L<https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#request-a-cve-for-a-repository-security-advisory>

=item * security-advisories/get-global-advisory

C<GET /advisories/{ghsa_id}>. Get a global security advisory by its
GHSA identifier. It returns a L<Ghojo::Type::Advisory>. Not
implemented yet.

L<https://docs.github.com/rest/security-advisories/global-advisories?apiVersion=2026-03-10#get-a-global-security-advisory>

=item * security-advisories/get-repository-advisory

C<GET /repos/{owner}/{repo}/security-advisories/{ghsa_id}>. Get a
repository security advisory by its GHSA identifier. It returns a
L<Ghojo::Type::Repository::Advisory>. Not implemented yet.

L<https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#get-a-repository-security-advisory>

=item * security-advisories/get-repository-advisory-comment

C<GET /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id}>.
Get a comment on a repository security advisory. It returns a
L<Ghojo::Type::Repository::Advisory::Comment>. Not implemented yet.

L<https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#get-a-repository-advisory-comment>

=item * security-advisories/list-global-advisories

C<GET /advisories>. List global security advisories from the GitHub
Advisory Database. With no filters, it lists only the reviewed
advisories that aren't malware; pass C<type> (C<reviewed>, C<malware>
or C<unreviewed>) to get others. The optional filters are C<ghsa_id>,
C<cve_id>, C<ecosystem>, C<severity>, C<cwes>, C<is_withdrawn>,
C<affects>, C<published>, C<updated>, C<modified>, C<epss_percentage>
and C<epss_percentile>, and it sorts by C<sort> in C<direction>. It
returns a paged list of L<Ghojo::Type::Advisory>, paged with the
C<before> and C<after> cursors. Not implemented yet.

L<https://docs.github.com/rest/security-advisories/global-advisories?apiVersion=2026-03-10#list-global-security-advisories>

=item * security-advisories/list-org-repository-advisories

C<GET /orgs/{org}/security-advisories>. List the security advisories
of the repositories in an organization, optionally only those in one
C<state> (C<triage>, C<draft>, C<published> or C<closed>). The token
user must be an owner or security manager of the organization. It
returns a paged list of L<Ghojo::Type::Repository::Advisory>, paged
with the C<before> and C<after> cursors. Not implemented yet.

L<https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#list-repository-security-advisories-for-an-organization>

=item * security-advisories/list-repository-advisories

C<GET /repos/{owner}/{repo}/security-advisories>. List a repository's
security advisories, optionally only those in one C<state> (C<triage>,
C<draft>, C<published> or C<closed>). Unpublished advisories appear
only if the token user can see them. It returns a paged list of
L<Ghojo::Type::Repository::Advisory>, paged with the C<before> and
C<after> cursors. Not implemented yet.

L<https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#list-repository-security-advisories>

=item * security-advisories/list-repository-advisory-comments

C<GET /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments>.
List the comments on a repository security advisory, optionally only
those updated after C<since>. Someone without write access to the
advisory sees only the comments eligible after publication, and none
on an unpublished advisory. It returns a paged list of
L<Ghojo::Type::Repository::Advisory::Comment>. Not implemented yet.

L<https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#list-repository-security-advisory-comments>

=item * security-advisories/update-repository-advisory

C<PATCH /repos/{owner}/{repo}/security-advisories/{ghsa_id}>. Update a
repository security advisory. It needs C<owner>, C<repo> and
C<ghsa_id>, and optionally takes C<summary>, C<description>,
C<cve_id>, C<vulnerabilities>, C<cwe_ids>, C<credits>, either a
C<severity> or a C<cvss_vector_string>, C<state>,
C<collaborating_users> and C<collaborating_teams>; with none of them,
it sends an empty body. An array such as C<vulnerabilities> or
C<credits> replaces the whole list. Changing C<state> to C<published>,
C<closed> or C<draft> needs more permission than changing the other
fields. A success holds the updated
L<Ghojo::Type::Repository::Advisory>.

L<https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#update-a-repository-security-advisory>

=item * security-advisories/update-repository-advisory-comment

C<PATCH /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id}>.
Replace the C<body> of a comment on a repository security advisory. It
needs C<owner>, C<repo>, C<ghsa_id>, C<comment_id> and the new
C<body>. A success holds the updated
L<Ghojo::Type::Repository::Advisory::Comment>.

L<https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#update-a-repository-advisory-comment>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<security-advisories> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
