package Ghojo::Plumbing::Search;
use v5.40;

my %Endpoints = (
	'search/code' => {
		method      => 'GET',
		path        => '/search/code',
		parameters  => [
			{ name => 'q',        in => 'query', type => 'string',  required => true  },
			{ name => 'sort',     in => 'query', type => 'string',  required => false },
			{ name => 'order',    in => 'query', type => 'string',  required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => 'items',
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Search::CodeResultItem',
		scopes      => [],
		summary     => 'Search code',
		docs        => 'https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-code',
		},
	'search/commits' => {
		method      => 'GET',
		path        => '/search/commits',
		parameters  => [
			{ name => 'q',        in => 'query', type => 'string',  required => true  },
			{ name => 'sort',     in => 'query', type => 'string',  required => false },
			{ name => 'order',    in => 'query', type => 'string',  required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => 'items',
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Search::CommitResultItem',
		scopes      => [],
		summary     => 'Search commits',
		docs        => 'https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-commits',
		},
	'search/issues-and-pull-requests' => {
		method      => 'GET',
		path        => '/search/issues',
		parameters  => [
			{ name => 'q',               in => 'query', type => 'string',  required => true  },
			{ name => 'sort',            in => 'query', type => 'string',  required => false },
			{ name => 'order',           in => 'query', type => 'string',  required => false },
			{ name => 'per_page',        in => 'query', type => 'integer', required => false },
			{ name => 'page',            in => 'query', type => 'integer', required => false },
			{ name => 'advanced_search', in => 'query', type => 'string',  required => false },
			{ name => 'search_type',     in => 'query', type => 'string',  required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => 'items',
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Search::IssueResultItem',
		scopes      => [],
		summary     => 'Search issues and pull requests',
		docs        => 'https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-issues-and-pull-requests',
		},
	'search/labels' => {
		method      => 'GET',
		path        => '/search/labels',
		parameters  => [
			{ name => 'repository_id', in => 'query', type => 'integer', required => true  },
			{ name => 'q',             in => 'query', type => 'string',  required => true  },
			{ name => 'sort',          in => 'query', type => 'string',  required => false },
			{ name => 'order',         in => 'query', type => 'string',  required => false },
			{ name => 'per_page',      in => 'query', type => 'integer', required => false },
			{ name => 'page',          in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => 'items',
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Search::LabelResultItem',
		scopes      => [],
		summary     => 'Search labels',
		docs        => 'https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-labels',
		},
	'search/repos' => {
		method      => 'GET',
		path        => '/search/repositories',
		parameters  => [
			{ name => 'q',        in => 'query', type => 'string',  required => true  },
			{ name => 'sort',     in => 'query', type => 'string',  required => false },
			{ name => 'order',    in => 'query', type => 'string',  required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => 'items',
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Search::RepoResultItem',
		scopes      => [],
		summary     => 'Search repositories',
		docs        => 'https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-repositories',
		},
	'search/topics' => {
		method      => 'GET',
		path        => '/search/topics',
		parameters  => [
			{ name => 'q',        in => 'query', type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => 'items',
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Search::TopicResultItem',
		scopes      => [],
		summary     => 'Search topics',
		docs        => 'https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-topics',
		},
	'search/users' => {
		method      => 'GET',
		path        => '/search/users',
		parameters  => [
			{ name => 'q',        in => 'query', type => 'string',  required => true  },
			{ name => 'sort',     in => 'query', type => 'string',  required => false },
			{ name => 'order',    in => 'query', type => 'string',  required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => 'items',
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Search::UserResultItem',
		scopes      => [],
		summary     => 'Search users',
		docs        => 'https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-users',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Search - the search operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Search;

	my $endpoint = Ghojo::Plumbing::Search->endpoints->{'search/repos'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /search/repositories

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<search/>: searching code, commits, issues and pull requests, labels,
repositories, topics, and users with GitHub's search query syntax.
Each search answers with a paged list of the best matches, wrapped in
an object that also has the total count of matches.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</search/code>.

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

=item * search/code

C<GET /search/code>. Search code. It takes a query C<q> and searches
the files on the default branches of repositories. It needs an
authenticated token. It returns a paged list of
L<Ghojo::Type::Search::CodeResultItem>.

L<https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-code>

=item * search/commits

C<GET /search/commits>. Search commits. It takes a query C<q> and
searches the commits on the default branches of repositories,
optionally sorted by C<author-date> or C<committer-date>. It returns a
paged list of L<Ghojo::Type::Search::CommitResultItem>.

L<https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-commits>

=item * search/issues-and-pull-requests

C<GET /search/issues>. Search issues and pull requests. It takes a
query C<q>, and optionally C<advanced_search> and a C<search_type> of
C<semantic> or C<hybrid> instead of the default lexical search. It
returns a paged list of L<Ghojo::Type::Search::IssueResultItem>.

L<https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-issues-and-pull-requests>

=item * search/labels

C<GET /search/labels>. Search labels. It takes the C<repository_id>
of one repository and a query C<q> of keywords, without qualifiers,
to match against the label names and descriptions. It returns a paged
list of L<Ghojo::Type::Search::LabelResultItem>.

L<https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-labels>

=item * search/repos

C<GET /search/repositories>. Search repositories. It takes a query
C<q>, optionally sorted by C<stars>, C<forks>, C<help-wanted-issues>
or C<updated>. It returns a paged list of
L<Ghojo::Type::Search::RepoResultItem>.

L<https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-repositories>

=item * search/topics

C<GET /search/topics>. Search topics. It takes a query C<q> and
returns the best matches as a paged list of
L<Ghojo::Type::Search::TopicResultItem>.

L<https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-topics>

=item * search/users

C<GET /search/users>. Search users. It takes a query C<q>, optionally
sorted by C<followers>, C<repositories> or C<joined>, and finds only
publicly visible users. It returns a paged list of
L<Ghojo::Type::Search::UserResultItem>.

L<https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-users>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<search> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
