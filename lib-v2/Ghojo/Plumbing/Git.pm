package Ghojo::Plumbing::Git;
use v5.40;

my %Endpoints = (
	'git/create-blob' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/git/blobs',
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string', required => true  },
			{ name => 'repo',     in => 'path', type => 'string', required => true  },
			{ name => 'content',  in => 'body', type => 'string', required => true  },
			{ name => 'encoding', in => 'body', type => 'string', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Blob',
		scopes      => [],
		summary     => 'Create a blob',
		docs        => 'https://docs.github.com/rest/git/blobs?apiVersion=2026-03-10#create-a-blob',
		},
	'git/create-commit' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/git/commits',
		parameters  => [
			{ name => 'owner',     in => 'path', type => 'string', required => true  },
			{ name => 'repo',      in => 'path', type => 'string', required => true  },
			{ name => 'message',   in => 'body', type => 'string', required => true  },
			{ name => 'tree',      in => 'body', type => 'string', required => true  },
			{ name => 'parents',   in => 'body', type => 'array',  required => false },
			{ name => 'author',    in => 'body', type => 'object', required => false },
			{ name => 'committer', in => 'body', type => 'object', required => false },
			{ name => 'signature', in => 'body', type => 'string', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Commit',
		scopes      => [],
		summary     => 'Create a commit',
		docs        => 'https://docs.github.com/rest/git/commits?apiVersion=2026-03-10#create-a-commit',
		},
	'git/create-ref' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/git/refs',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			{ name => 'ref',   in => 'body', type => 'string', required => true },
			{ name => 'sha',   in => 'body', type => 'string', required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::GitRef',
		scopes      => [],
		summary     => 'Create a reference',
		docs        => 'https://docs.github.com/rest/git/refs?apiVersion=2026-03-10#create-a-reference',
		},
	'git/create-tag' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/git/tags',
		parameters  => [
			{ name => 'owner',   in => 'path', type => 'string', required => true  },
			{ name => 'repo',    in => 'path', type => 'string', required => true  },
			{ name => 'tag',     in => 'body', type => 'string', required => true  },
			{ name => 'message', in => 'body', type => 'string', required => true  },
			{ name => 'object',  in => 'body', type => 'string', required => true  },
			{ name => 'type',    in => 'body', type => 'string', required => true  },
			{ name => 'tagger',  in => 'body', type => 'object', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::GitTag',
		scopes      => [],
		summary     => 'Create a tag object',
		docs        => 'https://docs.github.com/rest/git/tags?apiVersion=2026-03-10#create-a-tag-object',
		},
	'git/create-tree' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/git/trees',
		parameters  => [
			{ name => 'owner',     in => 'path', type => 'string', required => true  },
			{ name => 'repo',      in => 'path', type => 'string', required => true  },
			{ name => 'tree',      in => 'body', type => 'array',  required => true  },
			{ name => 'base_tree', in => 'body', type => 'string', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Tree',
		scopes      => [],
		summary     => 'Create a tree',
		docs        => 'https://docs.github.com/rest/git/trees?apiVersion=2026-03-10#create-a-tree',
		},
	'git/delete-ref' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/git/refs/{ref}',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			{ name => 'ref',   in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a reference',
		docs        => 'https://docs.github.com/rest/git/refs?apiVersion=2026-03-10#delete-a-reference',
		},
	'git/get-blob' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/git/blobs/{file_sha}',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string', required => true },
			{ name => 'repo',     in => 'path', type => 'string', required => true },
			{ name => 'file_sha', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Blob',
		scopes      => [],
		summary     => 'Get a blob',
		docs        => 'https://docs.github.com/rest/git/blobs?apiVersion=2026-03-10#get-a-blob',
		},
	'git/get-commit' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/git/commits/{commit_sha}',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string', required => true },
			{ name => 'repo',       in => 'path', type => 'string', required => true },
			{ name => 'commit_sha', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Commit',
		scopes      => [],
		summary     => 'Get a commit object',
		docs        => 'https://docs.github.com/rest/git/commits?apiVersion=2026-03-10#get-a-commit-object',
		},
	'git/get-ref' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/git/ref/{ref}',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			{ name => 'ref',   in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::GitRef',
		scopes      => [],
		summary     => 'Get a reference',
		docs        => 'https://docs.github.com/rest/git/refs?apiVersion=2026-03-10#get-a-reference',
		},
	'git/get-tag' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/git/tags/{tag_sha}',
		stub        => true,
		parameters  => [
			{ name => 'owner',   in => 'path', type => 'string', required => true },
			{ name => 'repo',    in => 'path', type => 'string', required => true },
			{ name => 'tag_sha', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::GitTag',
		scopes      => [],
		summary     => 'Get a tag',
		docs        => 'https://docs.github.com/rest/git/tags?apiVersion=2026-03-10#get-a-tag',
		},
	'git/get-tree' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/git/trees/{tree_sha}',
		stub        => true,
		parameters  => [
			{ name => 'owner',     in => 'path',  type => 'string', required => true  },
			{ name => 'repo',      in => 'path',  type => 'string', required => true  },
			{ name => 'tree_sha',  in => 'path',  type => 'string', required => true  },
			{ name => 'recursive', in => 'query', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Tree',
		scopes      => [],
		summary     => 'Get a tree',
		docs        => 'https://docs.github.com/rest/git/trees?apiVersion=2026-03-10#get-a-tree',
		},
	'git/list-matching-refs' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/git/matching-refs/{ref}',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			{ name => 'ref',   in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::GitRef',
		scopes      => [],
		summary     => 'List matching references',
		docs        => 'https://docs.github.com/rest/git/refs?apiVersion=2026-03-10#list-matching-references',
		},
	'git/update-ref' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/git/refs/{ref}',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string',  required => true  },
			{ name => 'repo',  in => 'path', type => 'string',  required => true  },
			{ name => 'ref',   in => 'path', type => 'string',  required => true  },
			{ name => 'sha',   in => 'body', type => 'string',  required => true  },
			{ name => 'force', in => 'body', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::GitRef',
		scopes      => [],
		summary     => 'Update a reference',
		docs        => 'https://docs.github.com/rest/git/refs?apiVersion=2026-03-10#update-a-reference',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Git - the Git database operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Git;

	my $endpoint = Ghojo::Plumbing::Git->endpoints->{'git/get-ref'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /repos/{owner}/{repo}/git/ref/{ref}

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<git/>: the Git database of a repository. They read and write the raw
Git objects (blobs, trees, commits and annotated tags) and the
references that point at them, so a caller can build commits and move
branches without a working copy.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</repos/{owner}/{repo}/git/refs/{ref}>.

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

=item * git/create-blob

C<POST /repos/{owner}/{repo}/git/blobs>. Create a blob from
C<content>, which is required, with an optional C<encoding>
(C<utf-8>, the default, or C<base64>). A success is a 201 that holds
a L<Ghojo::Type::Repository::Blob> with only the new blob's C<sha>
and C<url>.

L<https://docs.github.com/rest/git/blobs?apiVersion=2026-03-10#create-a-blob>

=item * git/create-commit

C<POST /repos/{owner}/{repo}/git/commits>. Create a commit object
from a C<message> and the SHA of a C<tree>, both required. It can
also take the C<parents> SHAs (none makes a root commit), an
C<author> and a C<committer> (each a hash reference of C<name>,
C<email> and C<date>), and a PGP C<signature>. It doesn't move any
branch. A success is a 201 that holds the new
L<Ghojo::Type::Repository::Commit>.

L<https://docs.github.com/rest/git/commits?apiVersion=2026-03-10#create-a-commit>

=item * git/create-ref

C<POST /repos/{owner}/{repo}/git/refs>. Create a reference with the
fully qualified name C<ref>, such as C<refs/heads/feature>, pointing
at C<sha>; both are required. It doesn't work in an empty
repository. A success is a 201 that holds the new
L<Ghojo::Type::Repository::GitRef>.

L<https://docs.github.com/rest/git/refs?apiVersion=2026-03-10#create-a-reference>

=item * git/create-tag

C<POST /repos/{owner}/{repo}/git/tags>. Create an annotated tag
object named C<tag> with a C<message>, for the C<object> SHA of the
given C<type> (C<commit>, C<tree> or C<blob>); those four are
required. It takes an optional C<tagger> hash reference of C<name>,
C<email> and C<date>. It doesn't create the C<refs/tags/TAG>
reference; do that with C<git/create-ref>. A success is a 201 that
holds the new L<Ghojo::Type::Repository::GitTag>.

L<https://docs.github.com/rest/git/tags?apiVersion=2026-03-10#create-a-tag-object>

=item * git/create-tree

C<POST /repos/{owner}/{repo}/git/trees>. Create a tree from the
required C<tree>, an array reference of entries, each a hash
reference of C<path>, C<mode>, C<type>, and either C<sha> or
C<content>; an entry whose C<sha> is C<undef> deletes that path.
With C<base_tree>, the entries change that existing tree; without
it, the new tree has only these entries. A success is a 201 that
holds the new L<Ghojo::Type::Repository::Tree>.

L<https://docs.github.com/rest/git/trees?apiVersion=2026-03-10#create-a-tree>

=item * git/delete-ref

C<DELETE /repos/{owner}/{repo}/git/refs/{ref}>. Delete a reference.
It requires the C<owner>, the C<repo>, and the C<ref>, named as
C<heads/BRANCH> or C<tags/TAG>. It can't delete the default branch.
This response returns no message body.

L<https://docs.github.com/rest/git/refs?apiVersion=2026-03-10#delete-a-reference>

=item * git/get-blob

C<GET /repos/{owner}/{repo}/git/blobs/{file_sha}>. Get a blob by its
SHA. It returns a L<Ghojo::Type::Repository::Blob> whose C<content>
is Base64 encoded. Not implemented yet.

L<https://docs.github.com/rest/git/blobs?apiVersion=2026-03-10#get-a-blob>

=item * git/get-commit

C<GET /repos/{owner}/{repo}/git/commits/{commit_sha}>. Get a commit
object: its tree, parents, author, committer, message and signature
verification, without the changed files. It returns a
L<Ghojo::Type::Repository::Commit>. Not implemented yet.

L<https://docs.github.com/rest/git/commits?apiVersion=2026-03-10#get-a-commit-object>

=item * git/get-ref

C<GET /repos/{owner}/{repo}/git/ref/{ref}>. Get one reference, named
as C<heads/BRANCH> or C<tags/TAG>. It returns a
L<Ghojo::Type::Repository::GitRef>. Not implemented yet.

L<https://docs.github.com/rest/git/refs?apiVersion=2026-03-10#get-a-reference>

=item * git/get-tag

C<GET /repos/{owner}/{repo}/git/tags/{tag_sha}>. Get an annotated tag
object by its SHA. It returns a L<Ghojo::Type::Repository::GitTag>.
Not implemented yet.

L<https://docs.github.com/rest/git/tags?apiVersion=2026-03-10#get-a-tag>

=item * git/get-tree

C<GET /repos/{owner}/{repo}/git/trees/{tree_sha}>. Get a tree by its
SHA or by a branch or tag name. With C<recursive> set to any value,
it also gets everything under the tree's subtrees. It returns a
L<Ghojo::Type::Repository::Tree>, whose C<truncated> is true when
there were too many entries to send. Not implemented yet.

L<https://docs.github.com/rest/git/trees?apiVersion=2026-03-10#get-a-tree>

=item * git/list-matching-refs

C<GET /repos/{owner}/{repo}/git/matching-refs/{ref}>. List the
references whose names start with C<ref>, such as C<heads/feature>
or C<tags/v1>. It returns a list of
L<Ghojo::Type::Repository::GitRef>. Not implemented yet.

L<https://docs.github.com/rest/git/refs?apiVersion=2026-03-10#list-matching-references>

=item * git/update-ref

C<PATCH /repos/{owner}/{repo}/git/refs/{ref}>. Point a reference at
a new C<sha>. It requires the C<owner>, the C<repo>, the C<ref>,
named as C<heads/BRANCH> or C<tags/TAG>, and the C<sha>. Without a
true C<force>, the update must be a fast-forward. A success is a 200
that holds the updated L<Ghojo::Type::Repository::GitRef>.

L<https://docs.github.com/rest/git/refs?apiVersion=2026-03-10#update-a-reference>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<git> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
