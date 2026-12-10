package Ghojo::Plumbing::AgentTasks;
use v5.40;

my %Endpoints = (
	'agent-tasks/create-task-in-repo' => {
		method      => 'POST',
		path        => '/agents/repos/{owner}/{repo}/tasks',
		parameters  => [
			{ name => 'owner',               in => 'path', type => 'string',  required => true  },
			{ name => 'repo',                in => 'path', type => 'string',  required => true  },
			{ name => 'prompt',              in => 'body', type => 'string',  required => true  },
			{ name => 'model',               in => 'body', type => 'string',  required => false },
			{ name => 'custom_agent',        in => 'body', type => 'string',  required => false },
			{ name => 'create_pull_request', in => 'body', type => 'boolean', required => false },
			{ name => 'base_ref',            in => 'body', type => 'string',  required => false },
			{ name => 'head_ref',            in => 'body', type => 'string',  required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::AgentTask',
		scopes      => [],
		summary     => 'Start a task',
		docs        => 'https://docs.github.com/rest/agent-tasks/agent-tasks?apiVersion=2026-03-10#start-a-task',
		},
	'agent-tasks/get-task-by-id' => {
		method      => 'GET',
		path        => '/agents/tasks/{task_id}',
		stub        => true,
		parameters  => [
			{ name => 'task_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::AgentTask',
		scopes      => [],
		summary     => 'Get a task by ID',
		docs        => 'https://docs.github.com/rest/agent-tasks/agent-tasks?apiVersion=2026-03-10#get-a-task-by-id',
		},
	'agent-tasks/get-task-by-repo-and-id' => {
		method      => 'GET',
		path        => '/agents/repos/{owner}/{repo}/tasks/{task_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',   in => 'path', type => 'string', required => true },
			{ name => 'repo',    in => 'path', type => 'string', required => true },
			{ name => 'task_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::AgentTask',
		scopes      => [],
		summary     => 'Get a task by repo',
		docs        => 'https://docs.github.com/rest/agent-tasks/agent-tasks?apiVersion=2026-03-10#get-a-task-by-repo',
		},
	'agent-tasks/list-tasks' => {
		method      => 'GET',
		path        => '/agents/tasks',
		stub        => true,
		parameters  => [
			{ name => 'per_page',    in => 'query', type => 'integer', required => false },
			{ name => 'page',        in => 'query', type => 'integer', required => false },
			{ name => 'sort',        in => 'query', type => 'string',  required => false },
			{ name => 'direction',   in => 'query', type => 'string',  required => false },
			{ name => 'state',       in => 'query', type => 'string',  required => false },
			{ name => 'is_archived', in => 'query', type => 'boolean', required => false },
			{ name => 'since',       in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'tasks',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::AgentTask',
		scopes      => [],
		summary     => 'List tasks',
		docs        => 'https://docs.github.com/rest/agent-tasks/agent-tasks?apiVersion=2026-03-10#list-tasks',
		},
	'agent-tasks/list-tasks-for-repo' => {
		method      => 'GET',
		path        => '/agents/repos/{owner}/{repo}/tasks',
		stub        => true,
		parameters  => [
			{ name => 'owner',       in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',        in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',    in => 'query', type => 'integer', required => false },
			{ name => 'page',        in => 'query', type => 'integer', required => false },
			{ name => 'sort',        in => 'query', type => 'string',  required => false },
			{ name => 'direction',   in => 'query', type => 'string',  required => false },
			{ name => 'state',       in => 'query', type => 'string',  required => false },
			{ name => 'is_archived', in => 'query', type => 'boolean', required => false },
			{ name => 'since',       in => 'query', type => 'string',  required => false },
			{ name => 'creator_id',  in => 'query', type => 'array',   required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'tasks',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::AgentTask',
		scopes      => [],
		summary     => 'List tasks for repository',
		docs        => 'https://docs.github.com/rest/agent-tasks/agent-tasks?apiVersion=2026-03-10#list-tasks-for-repository',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::AgentTasks - the Copilot cloud agent task operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::AgentTasks;

	my $endpoint = Ghojo::Plumbing::AgentTasks->endpoints->{'agent-tasks/list-tasks-for-repo'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /agents/repos/{owner}/{repo}/tasks

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<agent-tasks/>: Copilot cloud agent tasks. The token user can start a
task in a repository, list tasks in one repository or across all of
theirs, and get one task with its sessions. GitHub says these
operations are in public preview and may change.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</agents/repos/{owner}/{repo}/tasks>.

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

=item * agent-tasks/create-task-in-repo

C<POST /agents/repos/{owner}/{repo}/tasks>. Start a Copilot cloud
agent task in a repository. It requires the C<owner>, C<repo> and
C<prompt>, and takes the optional C<model>, C<custom_agent>,
C<create_pull_request>, C<base_ref> and C<head_ref>. A success holds
the new L<Ghojo::Type::Repository::AgentTask>. Only users with a
Copilot Business or Copilot Enterprise subscription can start a task.

L<https://docs.github.com/rest/agent-tasks/agent-tasks?apiVersion=2026-03-10#start-a-task>

=item * agent-tasks/get-task-by-id

C<GET /agents/tasks/{task_id}>. Get a task by its C<task_id>. It
returns a L<Ghojo::Type::Repository::AgentTask> with its sessions. Not
implemented yet.

L<https://docs.github.com/rest/agent-tasks/agent-tasks?apiVersion=2026-03-10#get-a-task-by-id>

=item * agent-tasks/get-task-by-repo-and-id

C<GET /agents/repos/{owner}/{repo}/tasks/{task_id}>. Get a task in a
repository by its C<task_id>. It returns a
L<Ghojo::Type::Repository::AgentTask> with its sessions. Not implemented
yet.

L<https://docs.github.com/rest/agent-tasks/agent-tasks?apiVersion=2026-03-10#get-a-task-by-repo>

=item * agent-tasks/list-tasks

C<GET /agents/tasks>. List the token user's Copilot cloud agent tasks.
It takes the optional C<sort> (C<updated_at> or C<created_at>),
C<direction> (C<asc> or C<desc>), C<state> (a comma-separated list of
task states), C<is_archived>, C<since> (a timestamp), C<per_page> and
C<page>, and returns a list of L<Ghojo::Type::Repository::AgentTask>, in
pages. Not implemented yet.

L<https://docs.github.com/rest/agent-tasks/agent-tasks?apiVersion=2026-03-10#list-tasks>

=item * agent-tasks/list-tasks-for-repo

C<GET /agents/repos/{owner}/{repo}/tasks>. List the Copilot cloud
agent tasks for a repository. It takes the optional C<sort>
(C<updated_at> or C<created_at>), C<direction> (C<asc> or C<desc>),
C<state> (a comma-separated list of task states), C<is_archived>,
C<since> (a timestamp), C<creator_id> (an array of user IDs),
C<per_page> and C<page>, and returns a list of
L<Ghojo::Type::Repository::AgentTask>, in pages. Not implemented yet.

L<https://docs.github.com/rest/agent-tasks/agent-tasks?apiVersion=2026-03-10#list-tasks-for-repository>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<agent-tasks> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
