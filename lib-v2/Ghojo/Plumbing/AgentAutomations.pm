package Ghojo::Plumbing::AgentAutomations;
use v5.40;

my %Endpoints = (
	'agent-automations/attach-automation-tag' => {
		method      => 'PUT',
		path        => '/agents/repos/{owner}/{repo}/automations/{automation_id}/tags/{tag_id}',
		parameters  => [
			{ name => 'owner',                           in => 'path', type => 'string', required => true },
			{ name => 'repo',                            in => 'path', type => 'string', required => true },
			{ name => 'automation_id',                   in => 'path', type => 'string', required => true },
			{ name => 'tag_id',                          in => 'path', type => 'string', required => true },
			{ name => 'expected_tag_membership_version', in => 'body', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Automation::TagMembership',
		scopes      => [],
		summary     => 'Attach an automation tag',
		docs        => 'https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#attach-an-automation-tag',
		},
	'agent-automations/create-repo-automation' => {
		method      => 'POST',
		path        => '/agents/repos/{owner}/{repo}/automations',
		parameters  => [
			{ name => 'owner',                          in => 'path', type => 'string',  required => true  },
			{ name => 'repo',                           in => 'path', type => 'string',  required => true  },
			{ name => 'name',                           in => 'body', type => 'string',  required => true  },
			{ name => 'triggers',                       in => 'body', type => 'object',  required => false },
			{ name => 'prompt',                         in => 'body', type => 'string',  required => true  },
			{ name => 'model',                          in => 'body', type => 'string',  required => false },
			{ name => 'reasoning_effort',               in => 'body', type => 'string',  required => false },
			{ name => 'tools',                          in => 'body', type => 'array',   required => false },
			{ name => 'enabled',                        in => 'body', type => 'boolean', required => false },
			{ name => 'type',                           in => 'body', type => 'string',  required => false },
			{ name => 'require_actor_write_permission', in => 'body', type => 'boolean', required => false },
			{ name => 'continuous_history',             in => 'body', type => 'boolean', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Automation',
		scopes      => [ 'repo' ],
		summary     => 'Create an automation for a repository',
		docs        => 'https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#create-an-automation-for-a-repository',
		},
	'agent-automations/create-repo-automation-tag' => {
		method      => 'POST',
		path        => '/agents/repos/{owner}/{repo}/automation-tags',
		parameters  => [
			{ name => 'owner',           in => 'path', type => 'string', required => true  },
			{ name => 'repo',            in => 'path', type => 'string', required => true  },
			{ name => 'name',            in => 'body', type => 'string', required => true  },
			{ name => 'description',     in => 'body', type => 'string', required => false },
			{ name => 'idempotency_key', in => 'body', type => 'string', required => true  },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Automation::Tag',
		scopes      => [],
		summary     => 'Create an automation tag in a repository',
		docs        => 'https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#create-an-automation-tag-in-a-repository',
		},
	'agent-automations/create-repo-automation-task' => {
		method      => 'POST',
		path        => '/agents/repos/{owner}/{repo}/automations/{automation_id}/tasks',
		parameters  => [
			{ name => 'owner',         in => 'path', type => 'string', required => true  },
			{ name => 'repo',          in => 'path', type => 'string', required => true  },
			{ name => 'automation_id', in => 'path', type => 'string', required => true  },
			{ name => 'event',         in => 'body', type => 'string', required => true  },
			{ name => 'context',       in => 'body', type => 'string', required => false },
			],
		success     => [ 202 ],
		pages       => false,
		list_key    => undef,
		media_types => { 202 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Automation::RunResult',
		scopes      => [ 'repo' ],
		summary     => 'Run an automation',
		docs        => 'https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#run-an-automation',
		},
	'agent-automations/delete-repo-automation' => {
		method      => 'DELETE',
		path        => '/agents/repos/{owner}/{repo}/automations/{automation_id}',
		parameters  => [
			{ name => 'owner',         in => 'path', type => 'string', required => true },
			{ name => 'repo',          in => 'path', type => 'string', required => true },
			{ name => 'automation_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Delete an automation',
		docs        => 'https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#delete-an-automation',
		},
	'agent-automations/delete-repo-automation-tag' => {
		method      => 'DELETE',
		path        => '/agents/repos/{owner}/{repo}/automation-tags/{tag_id}',
		parameters  => [
			{ name => 'owner',                in => 'path',  type => 'string', required => true },
			{ name => 'repo',                 in => 'path',  type => 'string', required => true },
			{ name => 'tag_id',               in => 'path',  type => 'string', required => true },
			{ name => 'expected_tag_version', in => 'query', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete an automation tag in a repository',
		docs        => 'https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#delete-an-automation-tag-in-a-repository',
		},
	'agent-automations/detach-automation-tag' => {
		method      => 'DELETE',
		path        => '/agents/repos/{owner}/{repo}/automations/{automation_id}/tags/{tag_id}',
		parameters  => [
			{ name => 'owner',                           in => 'path',  type => 'string', required => true },
			{ name => 'repo',                            in => 'path',  type => 'string', required => true },
			{ name => 'automation_id',                   in => 'path',  type => 'string', required => true },
			{ name => 'tag_id',                          in => 'path',  type => 'string', required => true },
			{ name => 'expected_tag_membership_version', in => 'query', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Automation::TagMembership',
		scopes      => [],
		summary     => 'Detach an automation tag',
		docs        => 'https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#detach-an-automation-tag',
		},
	'agent-automations/edit-repo-automation' => {
		method      => 'PATCH',
		path        => '/agents/repos/{owner}/{repo}/automations/{automation_id}',
		parameters  => [
			{ name => 'owner',                          in => 'path', type => 'string',  required => true  },
			{ name => 'repo',                           in => 'path', type => 'string',  required => true  },
			{ name => 'automation_id',                  in => 'path', type => 'string',  required => true  },
			{ name => 'name',                           in => 'body', type => 'string',  required => false },
			{ name => 'enabled',                        in => 'body', type => 'boolean', required => false },
			{ name => 'require_actor_write_permission', in => 'body', type => 'boolean', required => false },
			{ name => 'continuous_history',             in => 'body', type => 'boolean', required => false },
			{ name => 'model',                          in => 'body', type => 'string',  required => false },
			{ name => 'reasoning_effort',               in => 'body', type => 'string',  required => false },
			{ name => 'triggers',                       in => 'body', type => 'object',  required => false },
			{ name => 'prompt',                         in => 'body', type => 'string',  required => false },
			{ name => 'tools',                          in => 'body', type => 'array',   required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Automation',
		scopes      => [ 'repo' ],
		summary     => 'Update an automation',
		docs        => 'https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#update-an-automation',
		},
	'agent-automations/get-automation-revision' => {
		method      => 'GET',
		path        => '/agents/repos/{owner}/{repo}/automations/{automation_id}/revisions/{revision_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',         in => 'path', type => 'string', required => true },
			{ name => 'repo',          in => 'path', type => 'string', required => true },
			{ name => 'automation_id', in => 'path', type => 'string', required => true },
			{ name => 'revision_id',   in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Automation::Revision',
		scopes      => [],
		summary     => 'Get an automation revision',
		docs        => 'https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#get-an-automation-revision',
		},
	'agent-automations/get-repo-automation' => {
		method      => 'GET',
		path        => '/agents/repos/{owner}/{repo}/automations/{automation_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',                      in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',                       in => 'path',  type => 'string',  required => true  },
			{ name => 'automation_id',              in => 'path',  type => 'string',  required => true  },
			{ name => 'is_tag_membership_included', in => 'query', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Automation',
		scopes      => [ 'repo' ],
		summary     => 'Get an automation',
		docs        => 'https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#get-an-automation',
		},
	'agent-automations/get-repo-automation-tag' => {
		method      => 'GET',
		path        => '/agents/repos/{owner}/{repo}/automation-tags/{tag_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true },
			{ name => 'repo',   in => 'path', type => 'string', required => true },
			{ name => 'tag_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Automation::Tag',
		scopes      => [],
		summary     => 'Get an automation tag in a repository',
		docs        => 'https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#get-an-automation-tag-in-a-repository',
		},
	'agent-automations/list-automation-revisions' => {
		method      => 'GET',
		path        => '/agents/repos/{owner}/{repo}/automations/{automation_id}/revisions',
		stub        => true,
		parameters  => [
			{ name => 'owner',         in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',          in => 'path',  type => 'string',  required => true  },
			{ name => 'automation_id', in => 'path',  type => 'string',  required => true  },
			{ name => 'cursor',        in => 'query', type => 'string',  required => false },
			{ name => 'per_page',      in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'revisions',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Automation::Revision',
		scopes      => [],
		summary     => 'List revisions for an automation',
		docs        => 'https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-revisions-for-an-automation',
		},
	'agent-automations/list-automations' => {
		method      => 'GET',
		path        => '/agents/automations',
		stub        => true,
		parameters  => [
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'type',     in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Automation',
		scopes      => [ 'repo' ],
		summary     => 'List automations for user',
		docs        => 'https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-automations-for-user',
		},
	'agent-automations/list-available-repo-automation-tools' => {
		method      => 'GET',
		path        => '/agents/repos/{owner}/{repo}/automations/available-tools',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Automation::ToolCatalog',
		scopes      => [ 'repo' ],
		summary     => 'List available automation tools for a repository',
		docs        => 'https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-available-automation-tools-for-a-repository',
		},
	'agent-automations/list-available-repo-automation-triggers' => {
		method      => 'GET',
		path        => '/agents/repos/{owner}/{repo}/automations/available-triggers',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Automation::Trigger',
		scopes      => [ 'repo' ],
		summary     => 'List available automation triggers for a repository',
		docs        => 'https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-available-automation-triggers-for-a-repository',
		},
	'agent-automations/list-repo-automation-tags' => {
		method      => 'GET',
		path        => '/agents/repos/{owner}/{repo}/automation-tags',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'tags',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Automation::Tag',
		scopes      => [],
		summary     => 'List automation tags in a repository',
		docs        => 'https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-automation-tags-in-a-repository',
		},
	'agent-automations/list-repo-automation-tasks' => {
		method      => 'GET',
		path        => '/agents/repos/{owner}/{repo}/automations/{automation_id}/tasks',
		stub        => true,
		parameters  => [
			{ name => 'owner',         in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',          in => 'path',  type => 'string',  required => true  },
			{ name => 'automation_id', in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',      in => 'query', type => 'integer', required => false },
			{ name => 'page',          in => 'query', type => 'integer', required => false },
			{ name => 'sort',          in => 'query', type => 'string',  required => false },
			{ name => 'direction',     in => 'query', type => 'string',  required => false },
			{ name => 'state',         in => 'query', type => 'string',  required => false },
			{ name => 'is_archived',   in => 'query', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'tasks',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::AgentTask',
		scopes      => [],
		summary     => 'List tasks for an automation in a repository',
		docs        => 'https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-tasks-for-an-automation-in-a-repository',
		},
	'agent-automations/list-repo-automations' => {
		method      => 'GET',
		path        => '/agents/repos/{owner}/{repo}/automations',
		stub        => true,
		parameters  => [
			{ name => 'owner',                      in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',                       in => 'path',  type => 'string',  required => true  },
			{ name => 'page',                       in => 'query', type => 'integer', required => false },
			{ name => 'per_page',                   in => 'query', type => 'integer', required => false },
			{ name => 'type',                       in => 'query', type => 'string',  required => false },
			{ name => 'tag_id',                     in => 'query', type => 'string',  required => false },
			{ name => 'is_tag_membership_included', in => 'query', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'automations',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Automation',
		scopes      => [ 'repo' ],
		summary     => 'List automations for a repository',
		docs        => 'https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-automations-for-a-repository',
		},
	'agent-automations/update-repo-automation-tag' => {
		method      => 'PATCH',
		path        => '/agents/repos/{owner}/{repo}/automation-tags/{tag_id}',
		parameters  => [
			{ name => 'owner',                in => 'path', type => 'string', required => true  },
			{ name => 'repo',                 in => 'path', type => 'string', required => true  },
			{ name => 'tag_id',               in => 'path', type => 'string', required => true  },
			{ name => 'name',                 in => 'body', type => 'string', required => false },
			{ name => 'description',          in => 'body', type => 'string', required => false },
			{ name => 'expected_tag_version', in => 'body', type => 'string', required => true  },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Automation::Tag',
		scopes      => [],
		summary     => 'Update an automation tag in a repository',
		docs        => 'https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#update-an-automation-tag-in-a-repository',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::AgentAutomations - the Copilot agent automation operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::AgentAutomations;

	my $endpoint = Ghojo::Plumbing::AgentAutomations->endpoints->{'agent-automations/list-repo-automations'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /agents/repos/{owner}/{repo}/automations

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<agent-automations/>: Copilot agent automations in a repository, the
tags that group them, the revisions of their configuration, and the
tasks they run. GitHub says these operations are in public preview and
may change.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</agents/repos/{owner}/{repo}/automations>.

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
operation that answers yes or no with its status, or C<undef> for an
operation that sends no body.

=item * scopes

An array reference of the classic token scopes that every call of the
operation needs. The token needs every listed scope, not just one of
them. It is empty when GitHub names none.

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

=item * agent-automations/attach-automation-tag

C<PUT /agents/repos/{owner}/{repo}/automations/{automation_id}/tags/{tag_id}>.
Add an automation to a tag. It requires the C<owner>, C<repo>,
C<automation_id>, and C<tag_id>, and the
C<expected_tag_membership_version> from the automation as last read.
A success holds the automation's tags as a
L<Ghojo::Type::Repository::Automation::TagMembership>.

L<https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#attach-an-automation-tag>

=item * agent-automations/create-repo-automation

C<POST /agents/repos/{owner}/{repo}/automations>. Create an automation
for a repository. It requires a C<name> and a C<prompt>, and can also
take C<triggers>, C<tools>, C<model>, C<reasoning_effort>, C<enabled>,
C<type> (C<personal> or C<shared>, which can't change later),
C<require_actor_write_permission>, and C<continuous_history>. A
success holds the new L<Ghojo::Type::Repository::Automation>.

L<https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#create-an-automation-for-a-repository>

=item * agent-automations/create-repo-automation-tag

C<POST /agents/repos/{owner}/{repo}/automation-tags>. Create an
automation tag in a repository. It requires a C<name> and an
C<idempotency_key>, and can also take a C<description>; repeating the
request with the same key returns the tag the first request made. A
success holds the L<Ghojo::Type::Repository::Automation::Tag>.

L<https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#create-an-automation-tag-in-a-repository>

=item * agent-automations/create-repo-automation-task

C<POST /agents/repos/{owner}/{repo}/automations/{automation_id}/tasks>.
Run an automation. It requires an C<event>, which must be C<manual>,
and can also take a C<context> to add to the automation's prompt.
GitHub accepts the request and runs the task later, so a success means
only that the run was accepted, not that it ran. A success holds a
L<Ghojo::Type::Repository::Automation::RunResult> with the ID of the
task GitHub will create; the task may not exist yet, and may never
exist if the run is skipped or fails.

L<https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#run-an-automation>

=item * agent-automations/delete-repo-automation

C<DELETE /agents/repos/{owner}/{repo}/automations/{automation_id}>.
Delete an automation. It requires the C<owner>, C<repo>, and
C<automation_id>. This response returns no message body.

L<https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#delete-an-automation>

=item * agent-automations/delete-repo-automation-tag

C<DELETE /agents/repos/{owner}/{repo}/automation-tags/{tag_id}>.
Delete an automation tag, without deleting its automations. It
requires the C<owner>, C<repo>, and C<tag_id>, and the
C<expected_tag_version> from the tag as last read. This response
returns no message body.

L<https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#delete-an-automation-tag-in-a-repository>

=item * agent-automations/detach-automation-tag

C<DELETE /agents/repos/{owner}/{repo}/automations/{automation_id}/tags/{tag_id}>.
Remove an automation from a tag, without deleting the automation. It
requires the C<owner>, C<repo>, C<automation_id>, and C<tag_id>, and
the C<expected_tag_membership_version> from the automation as last
read. A success holds the automation's remaining tags as a
L<Ghojo::Type::Repository::Automation::TagMembership>.

L<https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#detach-an-automation-tag>

=item * agent-automations/edit-repo-automation

C<PATCH /agents/repos/{owner}/{repo}/automations/{automation_id}>.
Update any of an automation's C<name>, C<prompt>, C<triggers>,
C<tools>, C<model>, C<reasoning_effort>, C<enabled>,
C<require_actor_write_permission>, and C<continuous_history>, leaving
the rest unchanged. It requires the C<owner>, C<repo>, and
C<automation_id>; none of the other values is required, and a call
with none of them sends an empty body. An empty string for C<model> or
C<reasoning_effort> clears it, and an empty array reference for
C<tools> clears the tools. A success holds the updated
L<Ghojo::Type::Repository::Automation>.

L<https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#update-an-automation>

=item * agent-automations/get-automation-revision

C<GET /agents/repos/{owner}/{repo}/automations/{automation_id}/revisions/{revision_id}>.
Get one revision of an automation, with its configuration after that
change. It returns a L<Ghojo::Type::Repository::Automation::Revision>.
Not implemented yet.

L<https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#get-an-automation-revision>

=item * agent-automations/get-repo-automation

C<GET /agents/repos/{owner}/{repo}/automations/{automation_id}>. Get
an automation. It can take C<is_tag_membership_included> to add the
automation's tags. It returns a L<Ghojo::Type::Repository::Automation>.
Not implemented yet.

L<https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#get-an-automation>

=item * agent-automations/get-repo-automation-tag

C<GET /agents/repos/{owner}/{repo}/automation-tags/{tag_id}>. Get an
automation tag in a repository. It returns a
L<Ghojo::Type::Repository::Automation::Tag>. Not implemented yet.

L<https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#get-an-automation-tag-in-a-repository>

=item * agent-automations/list-automation-revisions

C<GET /agents/repos/{owner}/{repo}/automations/{automation_id}/revisions>.
List the revisions of an automation, newest first, even after the
automation is deleted. It can take a C<cursor> from a previous page.
It returns a paged list of
L<Ghojo::Type::Repository::Automation::Revision>. Not implemented yet.

L<https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-revisions-for-an-automation>

=item * agent-automations/list-automations

C<GET /agents/automations>. List automations for user: the personal
and shared automations the token user created, in every repository
the token user can read. It can take C<type> (C<personal> or
C<shared>) to list only one kind. It returns a paged list of
L<Ghojo::Type::Repository::Automation>. Not implemented yet.

L<https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-automations-for-user>

=item * agent-automations/list-available-repo-automation-tools

C<GET /agents/repos/{owner}/{repo}/automations/available-tools>. List
the tools an automation in the repository can use, both GitHub's and
those of the repository's MCP servers. It returns a
L<Ghojo::Type::Repository::Automation::ToolCatalog>. Not implemented
yet.

L<https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-available-automation-tools-for-a-repository>

=item * agent-automations/list-available-repo-automation-triggers

C<GET /agents/repos/{owner}/{repo}/automations/available-triggers>.
List the triggers an automation in the repository can use, with the
fields each one takes. It returns a list of
L<Ghojo::Type::Repository::Automation::Trigger>. Not implemented yet.

L<https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-available-automation-triggers-for-a-repository>

=item * agent-automations/list-repo-automation-tags

C<GET /agents/repos/{owner}/{repo}/automation-tags>. List the
automation tags in a repository that the token user can see. It
returns a paged list of L<Ghojo::Type::Repository::Automation::Tag>.
Not implemented yet.

L<https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-automation-tags-in-a-repository>

=item * agent-automations/list-repo-automation-tasks

C<GET /agents/repos/{owner}/{repo}/automations/{automation_id}/tasks>.
List the tasks an automation has run in a repository. It can take
C<sort> (C<updated_at> or C<created_at>), C<direction>, C<state> (a
comma-separated list of task states), and C<is_archived>. It returns a
paged list of L<Ghojo::Type::Repository::AgentTask>. Not implemented
yet.

L<https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-tasks-for-an-automation-in-a-repository>

=item * agent-automations/list-repo-automations

C<GET /agents/repos/{owner}/{repo}/automations>. List automations for
a repository: its shared automations and the token user's personal
ones. It can take C<type> (C<personal> or C<shared>), C<tag_id> to list
only one tag's automations, and C<is_tag_membership_included> to add
each automation's tags. It returns a paged list of
L<Ghojo::Type::Repository::Automation>. Not implemented yet.

L<https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-automations-for-a-repository>

=item * agent-automations/update-repo-automation-tag

C<PATCH /agents/repos/{owner}/{repo}/automation-tags/{tag_id}>. Update
an automation tag's C<name> or C<description>, leaving the other
unchanged; an empty C<description> clears it. It requires the
C<owner>, C<repo>, and C<tag_id>, and the C<expected_tag_version> from
the tag as last read. A success holds the updated
L<Ghojo::Type::Repository::Automation::Tag>.

L<https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#update-an-automation-tag-in-a-repository>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<agent-automations> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
