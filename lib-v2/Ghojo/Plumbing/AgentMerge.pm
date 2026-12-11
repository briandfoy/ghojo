package Ghojo::Plumbing::AgentMerge;
use v5.40;

my %Endpoints = (
	'agent-merge/delete-agent-merge-enrollment' => {
		method      => 'DELETE',
		path        => '/agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'pull_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'public_repo' ],
		private_scopes => [ 'repo' ],
		summary     => 'Disable Agent Merge for a pull request',
		docs        => 'https://docs.github.com/rest/pulls/agent-merge?apiVersion=2026-03-10#disable-agent-merge-for-a-pull-request',
		},
	'agent-merge/get-agent-merge-enrollment' => {
		method      => 'GET',
		path        => '/agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge',
		stub        => true,
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'pull_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::AgentMerge',
		scopes      => [ 'public_repo' ],
		private_scopes => [ 'repo' ],
		summary     => 'Get Agent Merge configuration for a pull request',
		docs        => 'https://docs.github.com/rest/pulls/agent-merge?apiVersion=2026-03-10#get-agent-merge-configuration-for-a-pull-request',
		},
	'agent-merge/put-agent-merge-enrollment' => {
		method      => 'PUT',
		path        => '/agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge',
		parameters  => [
			{ name => 'owner',           in => 'path', type => 'string',  required => true },
			{ name => 'repo',            in => 'path', type => 'string',  required => true },
			{ name => 'pull_number',     in => 'path', type => 'integer', required => true },
			{ name => 'allowed_actions', in => 'body', type => 'array',   required => true },
			],
		success     => [ 200, 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::AgentMerge',
		scopes      => [ 'public_repo' ],
		private_scopes => [ 'repo' ],
		summary     => 'Update Agent Merge configuration for a pull request',
		docs        => 'https://docs.github.com/rest/pulls/agent-merge?apiVersion=2026-03-10#update-agent-merge-configuration-for-a-pull-request',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::AgentMerge - the Copilot Agent Merge operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::AgentMerge;

	my $endpoint = Ghojo::Plumbing::AgentMerge->endpoints->{'agent-merge/get-agent-merge-enrollment'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<agent-merge/>: Agent Merge, which lets Copilot fix failing checks and
resolve merge conflicts on a pull request so that it can merge. These
operations get, change and turn off a pull request's Agent Merge
configuration.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge>.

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

=item * private_scopes

An array reference of the classic token scopes a call needs as well
when the repository is private. Only an entry with such scopes has
this key.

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

=item * agent-merge/delete-agent-merge-enrollment

C<DELETE /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge>.
Disable Agent Merge for a pull request. It requires the C<owner>,
C<repo> and C<pull_number>. The token user needs write access to the
repository, but doesn't need a Copilot subscription, and the pull
request's state doesn't matter. This response returns no message body.

L<https://docs.github.com/rest/pulls/agent-merge?apiVersion=2026-03-10#disable-agent-merge-for-a-pull-request>

=item * agent-merge/get-agent-merge-enrollment

C<GET /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge>.
Get the Agent Merge configuration for a pull request: the actions
Copilot may take on it, when it was enrolled and last updated, and the
user who most recently turned it on. The token user needs write access
to the repository. It returns a
L<Ghojo::Type::Repository::PullRequest::AgentMerge>, and a 404 failure
if the pull request isn't enrolled. Not implemented yet.

L<https://docs.github.com/rest/pulls/agent-merge?apiVersion=2026-03-10#get-agent-merge-configuration-for-a-pull-request>

=item * agent-merge/put-agent-merge-enrollment

C<PUT /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge>.
Turn on Agent Merge for a pull request, or change what Copilot may do
on it. It requires the C<owner>, C<repo> and C<pull_number>, and
C<allowed_actions>, an array reference of one or more of C<fix_ci> and
C<resolve_merge_conflicts>. If Agent Merge is already on, only the
user who turned it on may change it. The token user needs a paid
Copilot subscription and write access to the repository; the pull
request can't come from a fork or be part of a stack, and the
repository must allow automations. A success, a 201 when it turns
Agent Merge on or a 200 when it changes it, holds the
L<Ghojo::Type::Repository::PullRequest::AgentMerge>.

L<https://docs.github.com/rest/pulls/agent-merge?apiVersion=2026-03-10#update-agent-merge-configuration-for-a-pull-request>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<agent-merge> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
