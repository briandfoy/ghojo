package Ghojo::Plumbing::Checks;
use v5.40;

my %Endpoints = (
	'checks/create' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/check-runs',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string', required => true  },
			{ name => 'repo',         in => 'path', type => 'string', required => true  },
			{ name => 'name',         in => 'body', type => 'string', required => true  },
			{ name => 'head_sha',     in => 'body', type => 'string', required => true  },
			{ name => 'details_url',  in => 'body', type => 'string', required => false },
			{ name => 'external_id',  in => 'body', type => 'string', required => false },
			{ name => 'status',       in => 'body', type => 'string', required => false },
			{ name => 'started_at',   in => 'body', type => 'string', required => false },
			{ name => 'conclusion',   in => 'body', type => 'string', required => false },
			{ name => 'completed_at', in => 'body', type => 'string', required => false },
			{ name => 'output',       in => 'body', type => 'object', required => false },
			{ name => 'actions',      in => 'body', type => 'array',  required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CheckSuite::Run',
		scopes      => [],
		summary     => 'Create a check run',
		docs        => 'https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#create-a-check-run',
		},
	'checks/create-suite' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/check-suites',
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string', required => true },
			{ name => 'repo',     in => 'path', type => 'string', required => true },
			{ name => 'head_sha', in => 'body', type => 'string', required => true },
			],
		success     => [ 200, 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CheckSuite',
		scopes      => [],
		summary     => 'Create a check suite',
		docs        => 'https://docs.github.com/rest/checks/suites?apiVersion=2026-03-10#create-a-check-suite',
		},
	'checks/get' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/check-runs/{check_run_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'check_run_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CheckSuite::Run',
		scopes      => [],
		private_scopes => [ 'repo' ],
		summary     => 'Get a check run',
		docs        => 'https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#get-a-check-run',
		},
	'checks/get-suite' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/check-suites/{check_suite_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',          in => 'path', type => 'string',  required => true },
			{ name => 'repo',           in => 'path', type => 'string',  required => true },
			{ name => 'check_suite_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CheckSuite',
		scopes      => [],
		private_scopes => [ 'repo' ],
		summary     => 'Get a check suite',
		docs        => 'https://docs.github.com/rest/checks/suites?apiVersion=2026-03-10#get-a-check-suite',
		},
	'checks/list-annotations' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/check-runs/{check_run_id}/annotations',
		stub        => true,
		parameters  => [
			{ name => 'owner',        in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',         in => 'path',  type => 'string',  required => true  },
			{ name => 'check_run_id', in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CheckSuite::Run::Annotation',
		scopes      => [],
		private_scopes => [ 'repo' ],
		summary     => 'List check run annotations',
		docs        => 'https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#list-check-run-annotations',
		},
	'checks/list-for-ref' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/commits/{ref}/check-runs',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',       in => 'path',  type => 'string',  required => true  },
			{ name => 'ref',        in => 'path',  type => 'string',  required => true  },
			{ name => 'check_name', in => 'query', type => 'string',  required => false },
			{ name => 'status',     in => 'query', type => 'string',  required => false },
			{ name => 'filter',     in => 'query', type => 'string',  required => false },
			{ name => 'per_page',   in => 'query', type => 'integer', required => false },
			{ name => 'page',       in => 'query', type => 'integer', required => false },
			{ name => 'app_id',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'check_runs',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CheckSuite::Run',
		scopes      => [],
		private_scopes => [ 'repo' ],
		summary     => 'List check runs for a Git reference',
		docs        => 'https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#list-check-runs-for-a-git-reference',
		},
	'checks/list-for-suite' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/check-suites/{check_suite_id}/check-runs',
		stub        => true,
		parameters  => [
			{ name => 'owner',          in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',           in => 'path',  type => 'string',  required => true  },
			{ name => 'check_suite_id', in => 'path',  type => 'integer', required => true  },
			{ name => 'check_name',     in => 'query', type => 'string',  required => false },
			{ name => 'status',         in => 'query', type => 'string',  required => false },
			{ name => 'filter',         in => 'query', type => 'string',  required => false },
			{ name => 'per_page',       in => 'query', type => 'integer', required => false },
			{ name => 'page',           in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'check_runs',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CheckSuite::Run',
		scopes      => [],
		private_scopes => [ 'repo' ],
		summary     => 'List check runs in a check suite',
		docs        => 'https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#list-check-runs-in-a-check-suite',
		},
	'checks/list-suites-for-ref' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/commits/{ref}/check-suites',
		stub        => true,
		parameters  => [
			{ name => 'owner',      in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',       in => 'path',  type => 'string',  required => true  },
			{ name => 'ref',        in => 'path',  type => 'string',  required => true  },
			{ name => 'app_id',     in => 'query', type => 'integer', required => false },
			{ name => 'check_name', in => 'query', type => 'string',  required => false },
			{ name => 'per_page',   in => 'query', type => 'integer', required => false },
			{ name => 'page',       in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'check_suites',
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CheckSuite',
		scopes      => [],
		private_scopes => [ 'repo' ],
		summary     => 'List check suites for a Git reference',
		docs        => 'https://docs.github.com/rest/checks/suites?apiVersion=2026-03-10#list-check-suites-for-a-git-reference',
		},
	'checks/rerequest-run' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/check-runs/{check_run_id}/rerequest',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'check_run_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'empty_object',
		scopes      => [],
		summary     => 'Rerequest a check run',
		docs        => 'https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#rerequest-a-check-run',
		},
	'checks/rerequest-suite' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/check-suites/{check_suite_id}/rerequest',
		parameters  => [
			{ name => 'owner',          in => 'path', type => 'string',  required => true },
			{ name => 'repo',           in => 'path', type => 'string',  required => true },
			{ name => 'check_suite_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'empty_object',
		scopes      => [],
		summary     => 'Rerequest a check suite',
		docs        => 'https://docs.github.com/rest/checks/suites?apiVersion=2026-03-10#rerequest-a-check-suite',
		},
	'checks/set-suites-preferences' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/check-suites/preferences',
		parameters  => [
			{ name => 'owner',               in => 'path', type => 'string', required => true  },
			{ name => 'repo',                in => 'path', type => 'string', required => true  },
			{ name => 'auto_trigger_checks', in => 'body', type => 'array',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CheckSuite::Preference',
		scopes      => [],
		summary     => 'Update repository preferences for check suites',
		docs        => 'https://docs.github.com/rest/checks/suites?apiVersion=2026-03-10#update-repository-preferences-for-check-suites',
		},
	'checks/update' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/check-runs/{check_run_id}',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true  },
			{ name => 'repo',         in => 'path', type => 'string',  required => true  },
			{ name => 'check_run_id', in => 'path', type => 'integer', required => true  },
			{ name => 'name',         in => 'body', type => 'string',  required => false },
			{ name => 'details_url',  in => 'body', type => 'string',  required => false },
			{ name => 'external_id',  in => 'body', type => 'string',  required => false },
			{ name => 'started_at',   in => 'body', type => 'string',  required => false },
			{ name => 'status',       in => 'body', type => 'string',  required => false },
			{ name => 'conclusion',   in => 'body', type => 'string',  required => false },
			{ name => 'completed_at', in => 'body', type => 'string',  required => false },
			{ name => 'output',       in => 'body', type => 'object',  required => false },
			{ name => 'actions',      in => 'body', type => 'array',   required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CheckSuite::Run',
		scopes      => [],
		summary     => 'Update a check run',
		docs        => 'https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#update-a-check-run',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Checks - the check run and check suite operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Checks;

	my $endpoint = Ghojo::Plumbing::Checks->endpoints->{'checks/get'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /repos/{owner}/{repo}/check-runs/{check_run_id}

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<checks/>: check runs, the annotations on them, and the check suites
that group them, along with a repository's preferences for creating
check suites. Most of the writes are only for GitHub Apps.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</repos/{owner}/{repo}/check-runs/{check_run_id}>.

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
an operation whose response is an empty JSON object, C<{}>, or
C<undef> for an operation that sends no body. A success for
C<empty_object> or C<undef> holds nothing.

=item * scopes

An array reference of the classic token scopes that every call of the
operation needs. The token needs every listed scope, not just one of
them. It is empty when GitHub names none.

=item * private_scopes

An array reference of the classic token scopes a call needs as well
when the repository is private. Only an entry with such scopes has
this key.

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

=item * checks/create

C<POST /repos/{owner}/{repo}/check-runs>. Create a check run on the
commit C<head_sha> with the name C<name>, and optionally its
C<status>, C<conclusion>, times, C<output> and C<actions>. C<owner>,
C<repo>, C<name> and C<head_sha> are required. A C<status> of
C<completed>, or a C<completed_at>, needs a C<conclusion> too; GitHub,
not Ghojo, checks that. Only a GitHub App can create a check run. A
success holds the new L<Ghojo::Type::Repository::CheckSuite::Run>.

L<https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#create-a-check-run>

=item * checks/create-suite

C<POST /repos/{owner}/{repo}/check-suites>. Create a check suite for
the commit C<head_sha>, for a repository that doesn't create them
automatically. C<owner>, C<repo> and C<head_sha> are required. Only a
GitHub App can create a check suite. A success holds a
L<Ghojo::Type::Repository::CheckSuite>: the new suite with a 201, or
the existing suite with a 200 if there already is one.

L<https://docs.github.com/rest/checks/suites?apiVersion=2026-03-10#create-a-check-suite>

=item * checks/get

C<GET /repos/{owner}/{repo}/check-runs/{check_run_id}>. Get a check
run. It returns a L<Ghojo::Type::Repository::CheckSuite::Run>. Not
implemented yet.

L<https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#get-a-check-run>

=item * checks/get-suite

C<GET /repos/{owner}/{repo}/check-suites/{check_suite_id}>. Get a
check suite. It returns a L<Ghojo::Type::Repository::CheckSuite>. Not
implemented yet.

L<https://docs.github.com/rest/checks/suites?apiVersion=2026-03-10#get-a-check-suite>

=item * checks/list-annotations

C<GET /repos/{owner}/{repo}/check-runs/{check_run_id}/annotations>.
List check run annotations. It returns a paged list of
L<Ghojo::Type::Repository::CheckSuite::Run::Annotation>. Not
implemented yet.

L<https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#list-check-run-annotations>

=item * checks/list-for-ref

C<GET /repos/{owner}/{repo}/commits/{ref}/check-runs>. List check runs
for a Git reference, a SHA, branch or tag, optionally only those with
C<check_name>, C<status> or C<app_id>, and C<latest> or C<all> runs
by C<filter>. It returns a paged list of
L<Ghojo::Type::Repository::CheckSuite::Run>. Not implemented yet.

L<https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#list-check-runs-for-a-git-reference>

=item * checks/list-for-suite

C<GET /repos/{owner}/{repo}/check-suites/{check_suite_id}/check-runs>.
List check runs in a check suite, optionally only those with
C<check_name> or C<status>, and C<latest> or C<all> runs by
C<filter>. It returns a paged list of
L<Ghojo::Type::Repository::CheckSuite::Run>. Not implemented yet.

L<https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#list-check-runs-in-a-check-suite>

=item * checks/list-suites-for-ref

C<GET /repos/{owner}/{repo}/commits/{ref}/check-suites>. List check
suites for a Git reference, a SHA, branch or tag, optionally only
those from C<app_id> or with C<check_name>. It returns a paged list
of L<Ghojo::Type::Repository::CheckSuite>. Not implemented yet.

L<https://docs.github.com/rest/checks/suites?apiVersion=2026-03-10#list-check-suites-for-a-git-reference>

=item * checks/rerequest-run

C<POST /repos/{owner}/{repo}/check-runs/{check_run_id}/rerequest>.
Ask GitHub to run a check run again without a new push. C<owner>,
C<repo> and C<check_run_id> are required. GitHub resets the check
suite's C<status> and tells the GitHub App, which decides later
whether to run the check again. GitHub answers with an empty JSON
object, so a success holds nothing.

L<https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#rerequest-a-check-run>

=item * checks/rerequest-suite

C<POST /repos/{owner}/{repo}/check-suites/{check_suite_id}/rerequest>.
Ask GitHub to run a check suite again without a new push. C<owner>,
C<repo> and C<check_suite_id> are required. GitHub resets the suite's
C<status> and tells the GitHub App, which runs the checks later.
GitHub answers with an empty JSON object, so a success holds nothing.

L<https://docs.github.com/rest/checks/suites?apiVersion=2026-03-10#rerequest-a-check-suite>

=item * checks/set-suites-preferences

C<PATCH /repos/{owner}/{repo}/check-suites/preferences>. Turn on or
off the automatic creation of check suites for each GitHub App in
C<auto_trigger_checks>, an array reference of hash references, each
with an C<app_id> and a boolean C<setting>. C<owner> and C<repo> are
required; C<auto_trigger_checks> is optional. The token user must be
an administrator of the repository. A success holds the repository's
new preferences, a
L<Ghojo::Type::Repository::CheckSuite::Preference>.

L<https://docs.github.com/rest/checks/suites?apiVersion=2026-03-10#update-repository-preferences-for-check-suites>

=item * checks/update

C<PATCH /repos/{owner}/{repo}/check-runs/{check_run_id}>. Update any
of a check run's C<name>, C<details_url>, C<external_id>, C<status>,
C<conclusion>, times, C<output> and C<actions>. C<owner>, C<repo> and
C<check_run_id> are required, and every body value is optional. A
C<status> of C<completed>, or a C<completed_at>, needs a C<conclusion>
too; GitHub, not Ghojo, checks that. Annotations in C<output> add to
the ones the check run already has. Only a GitHub App can update a
check run. A success holds the updated
L<Ghojo::Type::Repository::CheckSuite::Run>.

L<https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#update-a-check-run>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<checks> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
