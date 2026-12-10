package Ghojo::Plumbing::Licenses;
use v5.40;

my %Endpoints = (
	'licenses/get' => {
		method      => 'GET',
		path        => '/licenses/{license}',
		parameters  => [
			{ name => 'license', in => 'path', type => 'string', required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::License',
		scopes      => [],
		summary     => 'Get a license',
		docs        => 'https://docs.github.com/rest/licenses/licenses?apiVersion=2026-03-10#get-a-license',
		},
	'licenses/get-all-commonly-used' => {
		method      => 'GET',
		path        => '/licenses',
		parameters  => [
			{ name => 'featured', in => 'query', type => 'boolean', required => false },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::License',
		scopes      => [],
		summary     => 'Get all commonly used licenses',
		docs        => 'https://docs.github.com/rest/licenses/licenses?apiVersion=2026-03-10#get-all-commonly-used-licenses',
		},
	'licenses/get-for-repo' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/license',
		parameters  => [
			{ name => 'owner', in => 'path',  type => 'string', required => true },
			{ name => 'repo',  in => 'path',  type => 'string', required => true },
			{ name => 'ref',   in => 'query', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::License',
		scopes      => [],
		summary     => 'Get the license for a repository',
		docs        => 'https://docs.github.com/rest/licenses/licenses?apiVersion=2026-03-10#get-the-license-for-a-repository',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Licenses - the license operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Licenses;

	my $endpoint = Ghojo::Plumbing::Licenses->endpoints->{'licenses/get'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /licenses/{license}

=head1 DESCRIPTION

This is the table of operations in GitHub's C<licenses> category.
The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</licenses/{license}>.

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

=item * licenses/get

C<GET /licenses/{license}>. Get a license. It returns a
L<Ghojo::Type::License>.

L<https://docs.github.com/rest/licenses/licenses?apiVersion=2026-03-10#get-a-license>

=item * licenses/get-all-commonly-used

C<GET /licenses>. Get all commonly used licenses. It returns a list of
L<Ghojo::Type::License>, in pages.

L<https://docs.github.com/rest/licenses/licenses?apiVersion=2026-03-10#get-all-commonly-used-licenses>

=item * licenses/get-for-repo

C<GET /repos/{owner}/{repo}/license>. Get the license for a repository.
It returns a L<Ghojo::Type::License>.

L<https://docs.github.com/rest/licenses/licenses?apiVersion=2026-03-10#get-the-license-for-a-repository>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<licenses> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
