package Ghojo::Plumbing::Markdown;
use v5.40;

my %Endpoints = (
	'markdown/render' => {
		method      => 'POST',
		path        => '/markdown',
		parameters  => [
			{ name => 'text',    in => 'body', type => 'string', required => true  },
			{ name => 'mode',    in => 'body', type => 'string', required => false },
			{ name => 'context', in => 'body', type => 'string', required => false },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'text/html' ], 304 => [] },
		returns     => 'Ghojo::Type::Value::HTML',
		scopes      => [],
		summary     => 'Render a Markdown document',
		docs        => 'https://docs.github.com/rest/markdown/markdown?apiVersion=2026-03-10#render-a-markdown-document',
		},
	'markdown/render-raw' => {
		method       => 'POST',
		path         => '/markdown/raw',
		content_type => 'text/plain',
		parameters   => [
			{ name => 'text', in => 'raw', type => 'string', required => false },
			],
		success      => [ 200, 304 ],
		pages        => false,
		list_key     => undef,
		media_types  => { 200 => [ 'text/html' ], 304 => [] },
		returns      => 'Ghojo::Type::Value::HTML',
		scopes       => [],
		summary      => 'Render a Markdown document in raw mode',
		docs         => 'https://docs.github.com/rest/markdown/markdown?apiVersion=2026-03-10#render-a-markdown-document-in-raw-mode',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Markdown - the markdown operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Markdown;

	my $endpoint = Ghojo::Plumbing::Markdown->endpoints->{'markdown/render'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # POST /markdown

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<markdown/>: rendering Markdown as HTML. You can send Markdown in
JSON, in plain Markdown or GitHub Flavored Markdown mode, or send it as
plain text to render it like a README file.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</markdown/raw>.

=item * content_type

The media type of a body that isn't JSON, such as C<text/plain>, sent
as the request's C<Content-Type>. Only an entry with a C<raw> parameter
has this key.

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

=item * markdown/render

C<POST /markdown>. Render a Markdown document. It requires the
Markdown C<text>, and optionally takes a C<mode> (C<markdown>, the
default, or C<gfm>) and, for C<gfm> mode, a C<context> repository such
as C<octo-org/octo-repo> that references such as C<#42> link to. A
success holds one L<Ghojo::Type::Value::HTML> with the rendered HTML.
It needs no token, but rendering references to issues or pull requests
may need a token that can read them.

L<https://docs.github.com/rest/markdown/markdown?apiVersion=2026-03-10#render-a-markdown-document>

=item * markdown/render-raw

C<POST /markdown/raw>. Render a Markdown document in raw mode. It
takes the Markdown C<text>, which goes to GitHub as plain text rather
than JSON and must be 400 KB or less, and renders it like a README
file, without GitHub Flavored Markdown. A success holds one
L<Ghojo::Type::Value::HTML> with the rendered HTML. It needs no token.

L<https://docs.github.com/rest/markdown/markdown?apiVersion=2026-03-10#render-a-markdown-document-in-raw-mode>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<markdown> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
