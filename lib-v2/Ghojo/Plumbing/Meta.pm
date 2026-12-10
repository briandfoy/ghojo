package Ghojo::Plumbing::Meta;
use v5.40;

my %Endpoints = (
	'meta/get' => {
		method      => 'GET',
		path        => '/meta',
		parameters  => [],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Meta',
		scopes      => [],
		summary     => 'Get GitHub meta information',
		docs        => 'https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#get-apiname-meta-information',
		},
	'meta/get-all-versions' => {
		method      => 'GET',
		path        => '/versions',
		parameters  => [],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		list        => true,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Value::Date',
		scopes      => [],
		summary     => 'Get all API versions',
		docs        => 'https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#get-all-api-versions',
		},
	'meta/get-octocat' => {
		method      => 'GET',
		path        => '/octocat',
		parameters  => [
			{ name => 's', in => 'query', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/octocat-stream' ] },
		returns     => 'Ghojo::Type::Value::Raw',
		scopes      => [],
		summary     => 'Get Octocat',
		docs        => 'https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#get-octocat',
		},
	'meta/get-zen' => {
		method      => 'GET',
		path        => '/zen',
		parameters  => [],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'text/plain' ] },
		returns     => 'Ghojo::Type::Value::Raw',
		scopes      => [],
		summary     => 'Get the Zen of GitHub',
		docs        => 'https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#get-the-zen-of-github',
		},
	'meta/root' => {
		method      => 'GET',
		path        => '/',
		parameters  => [],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Meta::Root',
		scopes      => [],
		summary     => 'GitHub API Root',
		docs        => 'https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#github-api-root',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Meta - the meta operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Meta;

	my $endpoint = Ghojo::Plumbing::Meta->endpoints->{'meta/get'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /meta

=head1 DESCRIPTION

This is the table of operations in GitHub's C<meta> category.
The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</meta>.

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

=item * list

True if the response is a list of plain values, such as the dates of
the API versions. Each value becomes one C<returns> object, made from
the value. Only an entry with such a response has this key.

=item * media_types

A hash reference whose keys are the HTTP statuses of a successful
response and whose values are array references of the media types a
response with that status can have. A status whose response has no
body has an empty array reference.

=item * returns

The L<Ghojo::Type> class of a successful response.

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

=item * meta/get

C<GET /meta>. Get GitHub meta information. It returns a
L<Ghojo::Type::Meta>.

L<https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#get-apiname-meta-information>

=item * meta/get-all-versions

C<GET /versions>. Get all API versions, the REST API versions that
GitHub supports. It returns a list of L<Ghojo::Type::Value::Date>, one
for each version, such as C<2022-11-28>.

L<https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#get-all-api-versions>

=item * meta/get-octocat

C<GET /octocat>. Get Octocat, as ASCII art. It returns a
L<Ghojo::Type::Value::Raw>.

L<https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#get-octocat>

=item * meta/get-zen

C<GET /zen>. Get the Zen of GitHub, a random sentence. It returns a
L<Ghojo::Type::Value::Raw>.

L<https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#get-the-zen-of-github>

=item * meta/root

C<GET />. GitHub API Root, the URL templates for the resources in the
REST API. It returns a L<Ghojo::Type::Meta::Root>.

L<https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#github-api-root>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<meta> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
