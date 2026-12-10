package Ghojo::Plumbing::PullRequestStacks;
use v5.40;

my %Endpoints = (
	'pull-request-stacks/add' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/stacks/{stack_number}/add',
		parameters  => [
			{ name => 'owner',         in => 'path', type => 'string',  required => true },
			{ name => 'repo',          in => 'path', type => 'string',  required => true },
			{ name => 'stack_number',  in => 'path', type => 'integer', required => true },
			{ name => 'pull_requests', in => 'body', type => 'array',   required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::Stack',
		scopes      => [],
		summary     => 'Add pull requests to a pull request stack',
		docs        => 'https://docs.github.com/rest/pulls/stacks?apiVersion=2026-03-10#add-pull-requests-to-a-pull-request-stack',
		},
	'pull-request-stacks/create' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/stacks',
		parameters  => [
			{ name => 'owner',         in => 'path', type => 'string', required => true },
			{ name => 'repo',          in => 'path', type => 'string', required => true },
			{ name => 'pull_requests', in => 'body', type => 'array',  required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::Stack',
		scopes      => [],
		summary     => 'Create a pull request stack',
		docs        => 'https://docs.github.com/rest/pulls/stacks?apiVersion=2026-03-10#create-a-pull-request-stack',
		},
	'pull-request-stacks/get' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/stacks/{stack_number}',
		stub        => true,
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'stack_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::Stack',
		scopes      => [],
		summary     => 'Get a pull request stack',
		docs        => 'https://docs.github.com/rest/pulls/stacks?apiVersion=2026-03-10#get-a-pull-request-stack',
		},
	'pull-request-stacks/list' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/stacks',
		stub        => true,
		parameters  => [
			{ name => 'owner',        in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',         in => 'path',  type => 'string',  required => true  },
			{ name => 'pull_request', in => 'query', type => 'integer', required => false },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::Stack',
		scopes      => [],
		summary     => 'List pull request stacks',
		docs        => 'https://docs.github.com/rest/pulls/stacks?apiVersion=2026-03-10#list-pull-request-stacks',
		},
	'pull-request-stacks/unstack' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/stacks/{stack_number}/unstack',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'stack_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 204 => [] },
		returns     => 'Ghojo::Type::Repository::PullRequest::Stack',
		scopes      => [],
		summary     => 'Remove pull requests from a pull request stack',
		docs        => 'https://docs.github.com/rest/pulls/stacks?apiVersion=2026-03-10#remove-pull-requests-from-a-pull-request-stack',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::PullRequestStacks - the pull request stack operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::PullRequestStacks;

	my $endpoint = Ghojo::Plumbing::PullRequestStacks->endpoints->{'pull-request-stacks/list'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /repos/{owner}/{repo}/stacks

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<pull-request-stacks/>: stacks of pull requests in a repository,
where each pull request's base branch is the head branch of the one
below it. The operations list, create and get stacks, add pull
requests to the top of a stack, and take the unmerged pull requests
out of one.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</repos/{owner}/{repo}/stacks>.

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

=item * pull-request-stacks/add

C<POST /repos/{owner}/{repo}/stacks/{stack_number}/add>. Add pull
requests to the top of a pull request stack. It requires C<owner>,
C<repo>, C<stack_number>, and C<pull_requests>, an array reference of
one to 100 pull request numbers from the current top upward; the first
one's base branch must be the head branch of the stack's top pull
request. A success (200) returns the updated
L<Ghojo::Type::Repository::PullRequest::Stack>.

L<https://docs.github.com/rest/pulls/stacks?apiVersion=2026-03-10#add-pull-requests-to-a-pull-request-stack>

=item * pull-request-stacks/create

C<POST /repos/{owner}/{repo}/stacks>. Create a pull request stack. It
requires C<owner>, C<repo>, and C<pull_requests>, an array reference
of two to 100 pull request numbers from the bottom of the stack to the
top, where each pull request's base branch is the head branch of the
one before it. A success (201) returns the new
L<Ghojo::Type::Repository::PullRequest::Stack>.

L<https://docs.github.com/rest/pulls/stacks?apiVersion=2026-03-10#create-a-pull-request-stack>

=item * pull-request-stacks/get

C<GET /repos/{owner}/{repo}/stacks/{stack_number}>. Get a pull request
stack by its C<stack_number>. It returns a
L<Ghojo::Type::Repository::PullRequest::Stack>. Not implemented yet.

L<https://docs.github.com/rest/pulls/stacks?apiVersion=2026-03-10#get-a-pull-request-stack>

=item * pull-request-stacks/list

C<GET /repos/{owner}/{repo}/stacks>. List pull request stacks in a
repository, or, with C<pull_request>, only the stack that holds that
pull request number. It returns a paged list of
L<Ghojo::Type::Repository::PullRequest::Stack>. Not implemented yet.

L<https://docs.github.com/rest/pulls/stacks?apiVersion=2026-03-10#list-pull-request-stacks>

=item * pull-request-stacks/unstack

C<POST /repos/{owner}/{repo}/stacks/{stack_number}/unstack>. Remove the
unmerged pull requests from a pull request stack. It requires
C<owner>, C<repo>, and C<stack_number>. Pull requests that can't be
removed, such as those queued for merge, stay.

A success has one of two statuses. A 200 means some pull requests
remain in the stack, and it returns the updated
L<Ghojo::Type::Repository::PullRequest::Stack>. A 204 means none
remain and the stack no longer exists. This response returns no
message body, so the result has no objects.

L<https://docs.github.com/rest/pulls/stacks?apiVersion=2026-03-10#remove-pull-requests-from-a-pull-request-stack>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<pull-request-stacks> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
