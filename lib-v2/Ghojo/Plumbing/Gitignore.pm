package Ghojo::Plumbing::Gitignore;
use v5.40;

my %Endpoints = (
	'gitignore/get-all-templates' => {
		method      => 'GET',
		path        => '/gitignore/templates',
		stub        => true,
		parameters  => [],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Value::String',
		scopes      => [],
		summary     => 'Get all gitignore templates',
		docs        => 'https://docs.github.com/rest/gitignore/gitignore?apiVersion=2026-03-10#get-all-gitignore-templates',
		},
	'gitignore/get-template' => {
		method      => 'GET',
		path        => '/gitignore/templates/{name}',
		stub        => true,
		parameters  => [
			{ name => 'name', in => 'path', type => 'string', required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::GitignoreTemplate',
		scopes      => [],
		summary     => 'Get a gitignore template',
		docs        => 'https://docs.github.com/rest/gitignore/gitignore?apiVersion=2026-03-10#get-a-gitignore-template',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Gitignore - the gitignore template operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Gitignore;

	my $endpoint = Ghojo::Plumbing::Gitignore->endpoints->{'gitignore/get-template'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /gitignore/templates/{name}

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<gitignore/>: the F<.gitignore> templates GitHub offers. One
operation lists the names of the templates, and the other gets a
template's contents by name. Either name can go in
C<gitignore_template> when creating a repository.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</gitignore/templates/{name}>.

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

=item * gitignore/get-all-templates

C<GET /gitignore/templates>. Get all gitignore templates. It takes no
arguments and returns a list of L<Ghojo::Type::Value::String>, the
names of the templates GitHub offers. Not implemented yet.

L<https://docs.github.com/rest/gitignore/gitignore?apiVersion=2026-03-10#get-all-gitignore-templates>

=item * gitignore/get-template

C<GET /gitignore/templates/{name}>. Get the gitignore template called
C<name>. It returns a L<Ghojo::Type::GitignoreTemplate> with the
template's name and its contents. Not implemented yet.

L<https://docs.github.com/rest/gitignore/gitignore?apiVersion=2026-03-10#get-a-gitignore-template>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<gitignore> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
