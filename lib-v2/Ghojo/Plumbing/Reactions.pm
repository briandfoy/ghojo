package Ghojo::Plumbing::Reactions;
use v5.40;

my %Endpoints = (
	'reactions/create-for-commit-comment' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/comments/{comment_id}/reactions',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true },
			{ name => 'repo',       in => 'path', type => 'string',  required => true },
			{ name => 'comment_id', in => 'path', type => 'integer', required => true },
			{ name => 'content',    in => 'body', type => 'string',  required => true },
			],
		success     => [ 200, 201 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Reaction',
		scopes      => [],
		summary     => 'Create reaction for a commit comment',
		docs        => 'https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#create-reaction-for-a-commit-comment',
		},
	'reactions/create-for-issue' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/reactions',
		stub        => true,
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			{ name => 'content',      in => 'body', type => 'string',  required => true },
			],
		success     => [ 200, 201 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Reaction',
		scopes      => [],
		summary     => 'Create reaction for an issue',
		docs        => 'https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#create-reaction-for-an-issue',
		},
	'reactions/create-for-issue-comment' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/issues/comments/{comment_id}/reactions',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true },
			{ name => 'repo',       in => 'path', type => 'string',  required => true },
			{ name => 'comment_id', in => 'path', type => 'integer', required => true },
			{ name => 'content',    in => 'body', type => 'string',  required => true },
			],
		success     => [ 200, 201 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Reaction',
		scopes      => [],
		summary     => 'Create reaction for an issue comment',
		docs        => 'https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#create-reaction-for-an-issue-comment',
		},
	'reactions/create-for-pull-request-review-comment' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true },
			{ name => 'repo',       in => 'path', type => 'string',  required => true },
			{ name => 'comment_id', in => 'path', type => 'integer', required => true },
			{ name => 'content',    in => 'body', type => 'string',  required => true },
			],
		success     => [ 200, 201 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Reaction',
		scopes      => [],
		summary     => 'Create reaction for a pull request review comment',
		docs        => 'https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#create-reaction-for-a-pull-request-review-comment',
		},
	'reactions/create-for-release' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/releases/{release_id}/reactions',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true },
			{ name => 'repo',       in => 'path', type => 'string',  required => true },
			{ name => 'release_id', in => 'path', type => 'integer', required => true },
			{ name => 'content',    in => 'body', type => 'string',  required => true },
			],
		success     => [ 200, 201 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Reaction',
		scopes      => [],
		summary     => 'Create reaction for a release',
		docs        => 'https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#create-reaction-for-a-release',
		},
	'reactions/delete-for-commit-comment' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/comments/{comment_id}/reactions/{reaction_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'comment_id',  in => 'path', type => 'integer', required => true },
			{ name => 'reaction_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a commit comment reaction',
		docs        => 'https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#delete-a-commit-comment-reaction',
		},
	'reactions/delete-for-issue' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/reactions/{reaction_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			{ name => 'reaction_id',  in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Delete an issue reaction',
		docs        => 'https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#delete-an-issue-reaction',
		},
	'reactions/delete-for-issue-comment' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/issues/comments/{comment_id}/reactions/{reaction_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'comment_id',  in => 'path', type => 'integer', required => true },
			{ name => 'reaction_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Delete an issue comment reaction',
		docs        => 'https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#delete-an-issue-comment-reaction',
		},
	'reactions/delete-for-pull-request-comment' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions/{reaction_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'comment_id',  in => 'path', type => 'integer', required => true },
			{ name => 'reaction_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a pull request comment reaction',
		docs        => 'https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#delete-a-pull-request-comment-reaction',
		},
	'reactions/delete-for-release' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/releases/{release_id}/reactions/{reaction_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'release_id',  in => 'path', type => 'integer', required => true },
			{ name => 'reaction_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a release reaction',
		docs        => 'https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#delete-a-release-reaction',
		},
	'reactions/list-for-commit-comment' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/comments/{comment_id}/reactions',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',       in => 'path',  type => 'string',  required => true  },
			{ name => 'comment_id', in => 'path',  type => 'integer', required => true  },
			{ name => 'content',    in => 'query', type => 'string',  required => false },
			{ name => 'per_page',   in => 'query', type => 'integer', required => false },
			{ name => 'page',       in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Reaction',
		scopes      => [],
		summary     => 'List reactions for a commit comment',
		docs        => 'https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#list-reactions-for-a-commit-comment',
		},
	'reactions/list-for-issue' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/reactions',
		stub        => true,
		parameters  => [
			{ name => 'owner',        in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',         in => 'path',  type => 'string',  required => true  },
			{ name => 'issue_number', in => 'path',  type => 'integer', required => true  },
			{ name => 'content',      in => 'query', type => 'string',  required => false },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Reaction',
		scopes      => [],
		summary     => 'List reactions for an issue',
		docs        => 'https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#list-reactions-for-an-issue',
		},
	'reactions/list-for-issue-comment' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/comments/{comment_id}/reactions',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',       in => 'path',  type => 'string',  required => true  },
			{ name => 'comment_id', in => 'path',  type => 'integer', required => true  },
			{ name => 'content',    in => 'query', type => 'string',  required => false },
			{ name => 'per_page',   in => 'query', type => 'integer', required => false },
			{ name => 'page',       in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Reaction',
		scopes      => [],
		summary     => 'List reactions for an issue comment',
		docs        => 'https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#list-reactions-for-an-issue-comment',
		},
	'reactions/list-for-pull-request-review-comment' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',       in => 'path',  type => 'string',  required => true  },
			{ name => 'comment_id', in => 'path',  type => 'integer', required => true  },
			{ name => 'content',    in => 'query', type => 'string',  required => false },
			{ name => 'per_page',   in => 'query', type => 'integer', required => false },
			{ name => 'page',       in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Reaction',
		scopes      => [],
		summary     => 'List reactions for a pull request review comment',
		docs        => 'https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#list-reactions-for-a-pull-request-review-comment',
		},
	'reactions/list-for-release' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/releases/{release_id}/reactions',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',       in => 'path',  type => 'string',  required => true  },
			{ name => 'release_id', in => 'path',  type => 'integer', required => true  },
			{ name => 'content',    in => 'query', type => 'string',  required => false },
			{ name => 'per_page',   in => 'query', type => 'integer', required => false },
			{ name => 'page',       in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Reaction',
		scopes      => [],
		summary     => 'List reactions for a release',
		docs        => 'https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#list-reactions-for-a-release',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Reactions - the reactions operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Reactions;

	my $endpoint = Ghojo::Plumbing::Reactions->endpoints->{'reactions/list-for-issue'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /repos/{owner}/{repo}/issues/{issue_number}/reactions

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<reactions/>: listing, adding, and deleting the emoji reactions on
commit comments, issues, issue comments, pull request review comments,
and releases. Each kind of thing has its own list, create, and delete
operation.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</repos/{owner}/{repo}/issues/{issue_number}/reactions>.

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

An array reference of the media types the response can have. It is
empty for an operation that sends no body.

=item * returns

The L<Ghojo::Type> class of a successful response, C<boolean> for an
operation that answers yes or no with its status, or C<undef> for an
operation that sends no body.

=item * scopes

An array reference of the classic token scopes the operation needs.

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

=item * reactions/create-for-commit-comment

C<POST /repos/{owner}/{repo}/comments/{comment_id}/reactions>. Create
a reaction for a commit comment. It takes the C<content>, the reaction
to add, and returns a L<Ghojo::Type::Reaction>, which is the existing
one if the token user already added that reaction. Not implemented
yet.

L<https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#create-reaction-for-a-commit-comment>

=item * reactions/create-for-issue

C<POST /repos/{owner}/{repo}/issues/{issue_number}/reactions>. Create
a reaction for an issue. It takes the C<content>, the reaction to add,
and returns a L<Ghojo::Type::Reaction>, which is the existing one if
the token user already added that reaction. Not implemented yet.

L<https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#create-reaction-for-an-issue>

=item * reactions/create-for-issue-comment

C<POST /repos/{owner}/{repo}/issues/comments/{comment_id}/reactions>.
Create a reaction for an issue comment. It takes the C<content>, the
reaction to add, and returns a L<Ghojo::Type::Reaction>, which is the
existing one if the token user already added that reaction. Not
implemented yet.

L<https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#create-reaction-for-an-issue-comment>

=item * reactions/create-for-pull-request-review-comment

C<POST /repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions>.
Create a reaction for a pull request review comment. It takes the
C<content>, the reaction to add, and returns a
L<Ghojo::Type::Reaction>, which is the existing one if the token user
already added that reaction. Not implemented yet.

L<https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#create-reaction-for-a-pull-request-review-comment>

=item * reactions/create-for-release

C<POST /repos/{owner}/{repo}/releases/{release_id}/reactions>. Create
a reaction for a release. It takes the C<content>, one of C<+1>,
C<laugh>, C<heart>, C<hooray>, C<rocket> or C<eyes>, and returns a
L<Ghojo::Type::Reaction>, which is the existing one if the token user
already added that reaction. Not implemented yet.

L<https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#create-reaction-for-a-release>

=item * reactions/delete-for-commit-comment

C<DELETE /repos/{owner}/{repo}/comments/{comment_id}/reactions/{reaction_id}>.
Delete a commit comment reaction. Its response has no body. Not
implemented yet.

L<https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#delete-a-commit-comment-reaction>

=item * reactions/delete-for-issue

C<DELETE /repos/{owner}/{repo}/issues/{issue_number}/reactions/{reaction_id}>.
Delete an issue reaction. Its response has no body. Not implemented
yet.

L<https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#delete-an-issue-reaction>

=item * reactions/delete-for-issue-comment

C<DELETE /repos/{owner}/{repo}/issues/comments/{comment_id}/reactions/{reaction_id}>.
Delete an issue comment reaction. Its response has no body. Not
implemented yet.

L<https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#delete-an-issue-comment-reaction>

=item * reactions/delete-for-pull-request-comment

C<DELETE /repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions/{reaction_id}>.
Delete a reaction to a pull request review comment. Its response has
no body. Not implemented yet.

L<https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#delete-a-pull-request-comment-reaction>

=item * reactions/delete-for-release

C<DELETE /repos/{owner}/{repo}/releases/{release_id}/reactions/{reaction_id}>.
Delete a release reaction. Its response has no body. Not implemented
yet.

L<https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#delete-a-release-reaction>

=item * reactions/list-for-commit-comment

C<GET /repos/{owner}/{repo}/comments/{comment_id}/reactions>. List
reactions for a commit comment, optionally only those of one
C<content>. It returns a paged list of L<Ghojo::Type::Reaction>. Not
implemented yet.

L<https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#list-reactions-for-a-commit-comment>

=item * reactions/list-for-issue

C<GET /repos/{owner}/{repo}/issues/{issue_number}/reactions>. List
reactions for an issue, optionally only those of one C<content>. It
returns a paged list of L<Ghojo::Type::Reaction>. Not implemented yet.

L<https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#list-reactions-for-an-issue>

=item * reactions/list-for-issue-comment

C<GET /repos/{owner}/{repo}/issues/comments/{comment_id}/reactions>.
List reactions for an issue comment, optionally only those of one
C<content>. It returns a paged list of L<Ghojo::Type::Reaction>. Not
implemented yet.

L<https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#list-reactions-for-an-issue-comment>

=item * reactions/list-for-pull-request-review-comment

C<GET /repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions>.
List reactions for a pull request review comment, optionally only
those of one C<content>. It returns a paged list of
L<Ghojo::Type::Reaction>. Not implemented yet.

L<https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#list-reactions-for-a-pull-request-review-comment>

=item * reactions/list-for-release

C<GET /repos/{owner}/{repo}/releases/{release_id}/reactions>. List
reactions for a release, optionally only those of one C<content>. A
release has only six reactions: C<+1>, C<laugh>, C<heart>, C<hooray>,
C<rocket> and C<eyes>. It returns a paged list of
L<Ghojo::Type::Reaction>. Not implemented yet.

L<https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#list-reactions-for-a-release>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<reactions> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
