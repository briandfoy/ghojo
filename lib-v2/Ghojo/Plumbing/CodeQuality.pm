package Ghojo::Plumbing::CodeQuality;
use v5.40;

my %Endpoints = (
	'code-quality/get-finding' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/code-quality/findings/{finding_number}',
		stub        => true,
		parameters  => [
			{ name => 'owner',          in => 'path', type => 'string',  required => true },
			{ name => 'repo',           in => 'path', type => 'string',  required => true },
			{ name => 'finding_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CodeQualityFinding',
		scopes      => [ 'repo' ],
		summary     => 'Get a code quality finding',
		docs        => 'https://docs.github.com/rest/code-quality/code-quality?apiVersion=2026-03-10#get-a-code-quality-finding',
		},
	'code-quality/get-setup' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/code-quality/setup',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CodeQualitySetup',
		scopes      => [ 'repo' ],
		summary     => 'Get a code quality setup configuration',
		docs        => 'https://docs.github.com/rest/code-quality/code-quality?apiVersion=2026-03-10#get-a-code-quality-setup-configuration',
		},
	'code-quality/list-findings-for-repo' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/code-quality/findings',
		stub        => true,
		parameters  => [
			{ name => 'owner',     in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',      in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'direction', in => 'query', type => 'string',  required => false },
			{ name => 'before',    in => 'query', type => 'string',  required => false },
			{ name => 'after',     in => 'query', type => 'string',  required => false },
			{ name => 'state',     in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CodeQualityFinding',
		scopes      => [ 'repo' ],
		summary     => 'List code quality findings for a repository',
		docs        => 'https://docs.github.com/rest/code-quality/code-quality?apiVersion=2026-03-10#list-code-quality-findings-for-a-repository',
		},
	'code-quality/update-setup' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/code-quality/setup',
		parameters  => [
			{ name => 'owner',              in => 'path', type => 'string', required => true  },
			{ name => 'repo',               in => 'path', type => 'string', required => true  },
			{ name => 'state',              in => 'body', type => 'string', required => false },
			{ name => 'runner_type',        in => 'body', type => 'string', required => false },
			{ name => 'runner_label',       in => 'body', type => 'string', required => false },
			{ name => 'languages',          in => 'body', type => 'array',  required => false },
			{ name => 'ai_findings_option', in => 'body', type => 'string', required => false },
			],
		any_of      => [ [ 'state' ], [ 'runner_type' ], [ 'runner_label' ], [ 'languages' ], [ 'ai_findings_option' ] ],
		success     => [ 200, 202 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 202 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CodeQualitySetup::UpdateResponse',
		scopes      => [ 'repo' ],
		summary     => 'Update a code quality setup configuration',
		docs        => 'https://docs.github.com/rest/code-quality/code-quality?apiVersion=2026-03-10#update-a-code-quality-setup-configuration',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::CodeQuality - the code quality operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::CodeQuality;

	my $endpoint = Ghojo::Plumbing::CodeQuality->endpoints->{'code-quality/list-findings-for-repo'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /repos/{owner}/{repo}/code-quality/findings

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<code-quality/>: the code quality findings that GitHub's analysis
reports for a repository, and the repository's code quality setup,
which turns that analysis on or off and chooses its languages and
runners.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</repos/{owner}/{repo}/code-quality/findings>.

=item * parameters

An array reference of the operation's parameters. Each is a hash
reference with the parameter's C<name>, where it goes (C<in>), its
C<type>, and whether it is C<required>.

=item * any_of

An array reference of field sets. Each set is an array reference of
the body parameters that go together. The call must give every
parameter of at least one set, such as at least one of C<state>,
C<runner_type>, C<runner_label>, C<languages> or
C<ai_findings_option>. Only an entry whose body needs at least one of
several sets has this key.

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

=item * code-quality/get-finding

C<GET /repos/{owner}/{repo}/code-quality/findings/{finding_number}>.
Get a code quality finding. It takes the C<owner>, the C<repo> and the
C<finding_number>, and returns a
L<Ghojo::Type::Repository::CodeQualityFinding>. Not implemented yet.

L<https://docs.github.com/rest/code-quality/code-quality?apiVersion=2026-03-10#get-a-code-quality-finding>

=item * code-quality/get-setup

C<GET /repos/{owner}/{repo}/code-quality/setup>. Get a code quality
setup configuration: whether code quality is configured for the
repository, and its languages, runner, schedule and AI findings
setting. It takes the C<owner> and C<repo>, and returns a
L<Ghojo::Type::Repository::CodeQualitySetup>. Not implemented yet.

L<https://docs.github.com/rest/code-quality/code-quality?apiVersion=2026-03-10#get-a-code-quality-setup-configuration>

=item * code-quality/list-findings-for-repo

C<GET /repos/{owner}/{repo}/code-quality/findings>. List code quality
findings for a repository. It takes the required C<owner> and
C<repo>; an optional C<state> (C<open> or C<dismissed>); an optional
C<direction> (C<asc> or C<desc>); the optional cursors C<before> and
C<after>; and an optional C<per_page>. It returns a paged list of
L<Ghojo::Type::Repository::CodeQualityFinding>. Not implemented yet.

L<https://docs.github.com/rest/code-quality/code-quality?apiVersion=2026-03-10#list-code-quality-findings-for-a-repository>

=item * code-quality/update-setup

C<PATCH /repos/{owner}/{repo}/code-quality/setup>. Update a code
quality setup configuration. It requires the C<owner> and C<repo>,
and at least one of: C<state> (C<configured> or C<not-configured>);
C<runner_type> (C<standard> or C<labeled>); C<runner_label>, the
runner label for a labeled runner; C<languages>, an array reference
of the languages to analyze; and C<ai_findings_option> (C<disabled>
or C<on_push>). A success holds a
L<Ghojo::Type::Repository::CodeQualitySetup::UpdateResponse>. When
the change starts an analysis run, GitHub answers 202 and the object
has the run's ID and URL; the run happens later, so track it with
C<run_url>. Otherwise GitHub answers 200 with an empty object, and
the success holds an
L<Ghojo::Type::Repository::CodeQualitySetup::UpdateResponse> with no
fields.

L<https://docs.github.com/rest/code-quality/code-quality?apiVersion=2026-03-10#update-a-code-quality-setup-configuration>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<code-quality> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
