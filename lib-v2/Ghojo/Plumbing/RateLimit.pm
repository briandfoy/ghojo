package Ghojo::Plumbing::RateLimit;
use v5.40;

my %Endpoints = (
	'rate-limit/get' => {
		method      => 'GET',
		path        => '/rate_limit',
		parameters  => [],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::RateLimit',
		scopes      => [],
		summary     => 'Get rate limit status for the authenticated user',
		docs        => 'https://docs.github.com/rest/rate-limit/rate-limit?apiVersion=2026-03-10#get-rate-limit-status-for-the-authenticated-user',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::RateLimit - the rate-limit operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::RateLimit;

	my $endpoint = Ghojo::Plumbing::RateLimit->endpoints->{'rate-limit/get'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /rate_limit

=head1 DESCRIPTION

This is the table of operations in GitHub's C<rate-limit> category.
The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</rate_limit>.

=item * parameters

An array reference of the operation's path, query, and body
parameters.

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

=item * rate-limit/get

C<GET /rate_limit>. Get the rate-limit status of every budget for the
current credentials, or for your IP address without them. It returns a
L<Ghojo::Type::RateLimit>. It works with or without a token, and does
not count against any budget.

L<https://docs.github.com/rest/rate-limit/rate-limit?apiVersion=2026-03-10#get-rate-limit-status-for-the-authenticated-user>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<rate-limit/get> operation in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
