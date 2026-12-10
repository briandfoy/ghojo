package Ghojo::Plumbing::Gists;
use v5.40;

my %Endpoints = (
	'gists/check-is-starred' => {
		method      => 'GET',
		path        => '/gists/{gist_id}/star',
		parameters  => [
			{ name => 'gist_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => 'boolean',
		scopes      => [],
		summary     => 'Check if a gist is starred',
		docs        => 'https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#check-if-a-gist-is-starred',
		},
	'gists/create' => {
		method      => 'POST',
		path        => '/gists',
		parameters  => [
			{ name => 'description', in => 'body', type => 'string',  required => false },
			{ name => 'files',       in => 'body', type => 'object',  required => true },
			{ name => 'public',      in => 'body', type => 'boolean', required => false },
			],
		success     => [ 201, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Gist',
		scopes      => [],
		summary     => 'Create a gist',
		docs        => 'https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#create-a-gist',
		},
	'gists/create-comment' => {
		method      => 'POST',
		path        => '/gists/{gist_id}/comments',
		parameters  => [
			{ name => 'gist_id', in => 'path', type => 'string', required => true },
			{ name => 'body',    in => 'body', type => 'string', required => true },
			],
		success     => [ 201, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Gist::Comment',
		scopes      => [],
		summary     => 'Create a gist comment',
		docs        => 'https://docs.github.com/rest/gists/comments?apiVersion=2026-03-10#create-a-gist-comment',
		},
	'gists/delete' => {
		method      => 'DELETE',
		path        => '/gists/{gist_id}',
		parameters  => [
			{ name => 'gist_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a gist',
		docs        => 'https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#delete-a-gist',
		},
	'gists/delete-comment' => {
		method      => 'DELETE',
		path        => '/gists/{gist_id}/comments/{comment_id}',
		parameters  => [
			{ name => 'gist_id',    in => 'path', type => 'string',  required => true },
			{ name => 'comment_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a gist comment',
		docs        => 'https://docs.github.com/rest/gists/comments?apiVersion=2026-03-10#delete-a-gist-comment',
		},
	'gists/fork' => {
		method      => 'POST',
		path        => '/gists/{gist_id}/forks',
		parameters  => [
			{ name => 'gist_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 201, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Gist',
		scopes      => [],
		summary     => 'Fork a gist',
		docs        => 'https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#fork-a-gist',
		},
	'gists/get' => {
		method      => 'GET',
		path        => '/gists/{gist_id}',
		parameters  => [
			{ name => 'gist_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Gist',
		scopes      => [],
		summary     => 'Get a gist',
		docs        => 'https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#get-a-gist',
		},
	'gists/get-comment' => {
		method      => 'GET',
		path        => '/gists/{gist_id}/comments/{comment_id}',
		parameters  => [
			{ name => 'gist_id',    in => 'path', type => 'string',  required => true },
			{ name => 'comment_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Gist::Comment',
		scopes      => [],
		summary     => 'Get a gist comment',
		docs        => 'https://docs.github.com/rest/gists/comments?apiVersion=2026-03-10#get-a-gist-comment',
		},
	'gists/get-revision' => {
		method      => 'GET',
		path        => '/gists/{gist_id}/{sha}',
		parameters  => [
			{ name => 'gist_id', in => 'path', type => 'string', required => true },
			{ name => 'sha',     in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Gist',
		scopes      => [],
		summary     => 'Get a gist revision',
		docs        => 'https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#get-a-gist-revision',
		},
	'gists/list' => {
		method      => 'GET',
		path        => '/gists',
		parameters  => [
			{ name => 'since',    in => 'query', type => 'string',  required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Gist',
		scopes      => [],
		summary     => 'List gists for the authenticated user',
		docs        => 'https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#list-gists-for-the-authenticated-user',
		},
	'gists/list-comments' => {
		method      => 'GET',
		path        => '/gists/{gist_id}/comments',
		parameters  => [
			{ name => 'gist_id',  in => 'path',  type => 'string',  required => true },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Gist::Comment',
		scopes      => [],
		summary     => 'List gist comments',
		docs        => 'https://docs.github.com/rest/gists/comments?apiVersion=2026-03-10#list-gist-comments',
		},
	'gists/list-commits' => {
		method      => 'GET',
		path        => '/gists/{gist_id}/commits',
		parameters  => [
			{ name => 'gist_id',  in => 'path',  type => 'string',  required => true },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Gist::Commit',
		scopes      => [],
		summary     => 'List gist commits',
		docs        => 'https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#list-gist-commits',
		},
	'gists/list-for-user' => {
		method      => 'GET',
		path        => '/users/{username}/gists',
		parameters  => [
			{ name => 'username', in => 'path',  type => 'string',  required => true },
			{ name => 'since',    in => 'query', type => 'string',  required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Gist',
		scopes      => [],
		summary     => 'List gists for a user',
		docs        => 'https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#list-gists-for-a-user',
		},
	'gists/list-forks' => {
		method      => 'GET',
		path        => '/gists/{gist_id}/forks',
		parameters  => [
			{ name => 'gist_id',  in => 'path',  type => 'string',  required => true },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Gist',
		scopes      => [],
		summary     => 'List gist forks',
		docs        => 'https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#list-gist-forks',
		},
	'gists/list-public' => {
		method      => 'GET',
		path        => '/gists/public',
		parameters  => [
			{ name => 'since',    in => 'query', type => 'string',  required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Gist',
		scopes      => [],
		summary     => 'List public gists',
		docs        => 'https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#list-public-gists',
		},
	'gists/list-starred' => {
		method      => 'GET',
		path        => '/gists/starred',
		parameters  => [
			{ name => 'since',    in => 'query', type => 'string',  required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Gist',
		scopes      => [],
		summary     => 'List starred gists',
		docs        => 'https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#list-starred-gists',
		},
	'gists/star' => {
		method      => 'PUT',
		path        => '/gists/{gist_id}/star',
		parameters  => [
			{ name => 'gist_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Star a gist',
		docs        => 'https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#star-a-gist',
		},
	'gists/unstar' => {
		method      => 'DELETE',
		path        => '/gists/{gist_id}/star',
		parameters  => [
			{ name => 'gist_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 204, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 304 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Unstar a gist',
		docs        => 'https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#unstar-a-gist',
		},
	'gists/update' => {
		method      => 'PATCH',
		path        => '/gists/{gist_id}',
		parameters  => [
			{ name => 'gist_id',     in => 'path', type => 'string', required => true },
			{ name => 'description', in => 'body', type => 'string', required => false },
			{ name => 'files',       in => 'body', type => 'object', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Gist',
		scopes      => [],
		summary     => 'Update a gist',
		docs        => 'https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#update-a-gist',
		},
	'gists/update-comment' => {
		method      => 'PATCH',
		path        => '/gists/{gist_id}/comments/{comment_id}',
		parameters  => [
			{ name => 'gist_id',    in => 'path', type => 'string',  required => true },
			{ name => 'comment_id', in => 'path', type => 'integer', required => true },
			{ name => 'body',       in => 'body', type => 'string',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Gist::Comment',
		scopes      => [],
		summary     => 'Update a gist comment',
		docs        => 'https://docs.github.com/rest/gists/comments?apiVersion=2026-03-10#update-a-gist-comment',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Gists - the gist operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Gists;

	my $endpoint = Ghojo::Plumbing::Gists->endpoints->{'gists/get'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /gists/{gist_id}

=head1 DESCRIPTION

This is the table of operations in GitHub's C<gists> category.
The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</gists/{gist_id}>.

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

A hash reference whose keys are the HTTP statuses of a successful
response and whose values are array references of the media types a
response with that status can have. A status whose response has no
body has an empty array reference.

=item * returns

The L<Ghojo::Type> class of a successful response, C<boolean> for an
operation that answers yes or no, or C<undef> for an operation whose
response has no body.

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

=item * gists/check-is-starred

C<GET /gists/{gist_id}/star>. Check if a gist is starred. It returns
true if the authenticated user starred the gist.

L<https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#check-if-a-gist-is-starred>

=item * gists/create

C<POST /gists>. Create a gist. It returns a L<Ghojo::Type::Gist>.

L<https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#create-a-gist>

=item * gists/create-comment

C<POST /gists/{gist_id}/comments>. Create a gist comment. It returns a
L<Ghojo::Type::Gist::Comment>.

L<https://docs.github.com/rest/gists/comments?apiVersion=2026-03-10#create-a-gist-comment>

=item * gists/delete

C<DELETE /gists/{gist_id}>. Delete a gist. This response returns no
message body.

L<https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#delete-a-gist>

=item * gists/delete-comment

C<DELETE /gists/{gist_id}/comments/{comment_id}>. Delete a gist
comment. This response returns no message body.

L<https://docs.github.com/rest/gists/comments?apiVersion=2026-03-10#delete-a-gist-comment>

=item * gists/fork

C<POST /gists/{gist_id}/forks>. Fork a gist. It returns a
L<Ghojo::Type::Gist>.

L<https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#fork-a-gist>

=item * gists/get

C<GET /gists/{gist_id}>. Get a gist. It returns a
L<Ghojo::Type::Gist>.

L<https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#get-a-gist>

=item * gists/get-comment

C<GET /gists/{gist_id}/comments/{comment_id}>. Get a gist comment. It
returns a L<Ghojo::Type::Gist::Comment>.

L<https://docs.github.com/rest/gists/comments?apiVersion=2026-03-10#get-a-gist-comment>

=item * gists/get-revision

C<GET /gists/{gist_id}/{sha}>. Get a gist revision. It returns a
L<Ghojo::Type::Gist>.

L<https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#get-a-gist-revision>

=item * gists/list

C<GET /gists>. List gists for the authenticated user. It returns a list
of L<Ghojo::Type::Gist>, in pages.

L<https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#list-gists-for-the-authenticated-user>

=item * gists/list-comments

C<GET /gists/{gist_id}/comments>. List gist comments. It returns a list
of L<Ghojo::Type::Gist::Comment>, in pages.

L<https://docs.github.com/rest/gists/comments?apiVersion=2026-03-10#list-gist-comments>

=item * gists/list-commits

C<GET /gists/{gist_id}/commits>. List gist commits. It returns a list
of L<Ghojo::Type::Gist::Commit>, in pages.

L<https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#list-gist-commits>

=item * gists/list-for-user

C<GET /users/{username}/gists>. List gists for a user. It returns a
list of L<Ghojo::Type::Gist>, in pages.

L<https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#list-gists-for-a-user>

=item * gists/list-forks

C<GET /gists/{gist_id}/forks>. List gist forks. It returns a list of
L<Ghojo::Type::Gist>, in pages.

L<https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#list-gist-forks>

=item * gists/list-public

C<GET /gists/public>. List public gists. It returns a list of
L<Ghojo::Type::Gist>, in pages.

L<https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#list-public-gists>

=item * gists/list-starred

C<GET /gists/starred>. List starred gists. It returns a list of
L<Ghojo::Type::Gist>, in pages.

L<https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#list-starred-gists>

=item * gists/star

C<PUT /gists/{gist_id}/star>. Star a gist. This response returns no
message body.

L<https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#star-a-gist>

=item * gists/unstar

C<DELETE /gists/{gist_id}/star>. Unstar a gist. This response returns
no message body.

L<https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#unstar-a-gist>

=item * gists/update

C<PATCH /gists/{gist_id}>. Update a gist. It returns a
L<Ghojo::Type::Gist>.

L<https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#update-a-gist>

=item * gists/update-comment

C<PATCH /gists/{gist_id}/comments/{comment_id}>. Update a gist comment.
It returns a L<Ghojo::Type::Gist::Comment>.

L<https://docs.github.com/rest/gists/comments?apiVersion=2026-03-10#update-a-gist-comment>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<gists> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
