package Ghojo::Plumbing::CodesOfConduct;
use v5.40;

my %Endpoints = (
	'codes-of-conduct/get-all-codes-of-conduct' => {
		method      => 'GET',
		path        => '/codes_of_conduct',
		parameters  => [],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::CodeOfConduct',
		scopes      => [],
		summary     => 'Get all codes of conduct',
		docs        => 'https://docs.github.com/rest/codes-of-conduct/codes-of-conduct?apiVersion=2026-03-10#get-all-codes-of-conduct',
		},
	'codes-of-conduct/get-conduct-code' => {
		method      => 'GET',
		path        => '/codes_of_conduct/{key}',
		parameters  => [
			{ name => 'key', in => 'path', type => 'string', required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::CodeOfConduct',
		scopes      => [],
		summary     => 'Get a code of conduct',
		docs        => 'https://docs.github.com/rest/codes-of-conduct/codes-of-conduct?apiVersion=2026-03-10#get-a-code-of-conduct',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::CodesOfConduct - the code of conduct operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::CodesOfConduct;

	my $endpoint = Ghojo::Plumbing::CodesOfConduct->endpoints->{'codes-of-conduct/get-conduct-code'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /codes_of_conduct/{key}

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<codes-of-conduct/>: the codes of conduct that GitHub offers for
repositories. You can list them all or get one by its key.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</codes_of_conduct/{key}>.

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

An array reference of the classic token scopes that every call needs.
When it lists several, the call needs every one of them.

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

=item * codes-of-conduct/get-all-codes-of-conduct

C<GET /codes_of_conduct>. Get all codes of conduct. It takes no
arguments and returns a list of L<Ghojo::Type::CodeOfConduct>, all at
once rather than in pages.

L<https://docs.github.com/rest/codes-of-conduct/codes-of-conduct?apiVersion=2026-03-10#get-all-codes-of-conduct>

=item * codes-of-conduct/get-conduct-code

C<GET /codes_of_conduct/{key}>. Get a code of conduct. It takes the
code of conduct's C<key>, such as C<contributor_covenant>, and returns
a L<Ghojo::Type::CodeOfConduct>.

L<https://docs.github.com/rest/codes-of-conduct/codes-of-conduct?apiVersion=2026-03-10#get-a-code-of-conduct>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<codes-of-conduct> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
