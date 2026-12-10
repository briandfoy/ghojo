package Ghojo::Plumbing::Credentials;
use v5.40;

my %Endpoints = (
	'credentials/revoke' => {
		method      => 'POST',
		path        => '/credentials/revoke',
		parameters  => [
			{ name => 'credentials', in => 'body', type => 'array', required => true },
			],
		success     => [ 202 ],
		pages       => false,
		list_key    => undef,
		media_types => { 202 => [ 'application/json' ] },
		returns     => 'empty_object',
		scopes      => [],
		summary     => 'Revoke a list of credentials',
		docs        => 'https://docs.github.com/rest/credentials/revoke?apiVersion=2026-03-10#revoke-a-list-of-credentials',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Credentials - the credential revocation operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Credentials;

	my $endpoint = Ghojo::Plumbing::Credentials->endpoints->{'credentials/revoke'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # POST /credentials/revoke

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<credentials/>: revoking credentials that someone else owns, such as
tokens found exposed on GitHub.com or elsewhere. GitHub tells each
credential's owner that it was revoked.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</credentials/revoke>.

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
operation that answers yes or no with its status, C<empty_object> for
an operation whose success body is an empty JSON object, C<{}>, or
C<undef> for an operation that sends no body.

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

=item * credentials/revoke

C<POST /credentials/revoke>. Revoke a list of credentials. It
requires C<credentials>, an array reference of 1 to 1,000 tokens, such
as personal access tokens, OAuth app tokens, and GitHub App user and
refresh tokens. Ghojo doesn't check how many tokens you pass, so send
no more than 1,000. GitHub tells each owner, and a revoked token can't be
restored. The request must not be authenticated: GitHub refuses an
authenticated one. A success is a 202: GitHub has accepted the list
and revokes the tokens later. The success holds no objects.

L<https://docs.github.com/rest/credentials/revoke?apiVersion=2026-03-10#revoke-a-list-of-credentials>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<credentials> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
