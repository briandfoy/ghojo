package Ghojo::Plumbing::Interactions;
use v5.40;

my %Endpoints = (
	'interactions/get-pull-request-bypass-list-for-repo' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/interaction-limits/pulls/bypass-list',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'Get pull request creation cap bypass list for a repository',
		docs        => 'https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#get-pull-request-creation-cap-bypass-list-for-a-repository',
		},
	'interactions/get-pull-request-creation-cap-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/interaction-limits/pulls/creation-cap',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Interactions::PullRequestCreationCap',
		scopes      => [],
		summary     => 'Get pull request creation cap for an org',
		docs        => 'https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#get-pull-request-creation-cap-for-an-org',
		},
	'interactions/get-pull-request-creation-cap-for-repo' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/interaction-limits/pulls/creation-cap',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Interactions::PullRequestCreationCap',
		scopes      => [],
		summary     => 'Get pull request creation cap for a repository',
		docs        => 'https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#get-pull-request-creation-cap-for-a-repository',
		},
	'interactions/get-restrictions-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/interaction-limits',
		stub        => true,
		parameters  => [],
		success     => [ 200, 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 204 => [] },
		returns     => 'Ghojo::Type::InteractionLimit',
		scopes      => [],
		summary     => 'Get interaction restrictions for your public repositories',
		docs        => 'https://docs.github.com/rest/interactions/user?apiVersion=2026-03-10#get-interaction-restrictions-for-your-public-repositories',
		},
	'interactions/get-restrictions-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/interaction-limits',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::InteractionLimit',
		scopes      => [],
		summary     => 'Get interaction restrictions for an organization',
		docs        => 'https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#get-interaction-restrictions-for-an-organization',
		},
	'interactions/get-restrictions-for-repo' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/interaction-limits',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::InteractionLimit',
		scopes      => [],
		summary     => 'Get interaction restrictions for a repository',
		docs        => 'https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#get-interaction-restrictions-for-a-repository',
		},
	'interactions/remove-pull-request-bypass-list-for-repo' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/interaction-limits/pulls/bypass-list',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			{ name => 'users', in => 'body', type => 'array',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Remove users from the pull request creation cap bypass list for a repository',
		docs        => 'https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#remove-users-from-the-pull-request-creation-cap-bypass-list-for-a-repository',
		},
	'interactions/remove-restrictions-for-authenticated-user' => {
		method      => 'DELETE',
		path        => '/user/interaction-limits',
		stub        => true,
		parameters  => [],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Remove interaction restrictions from your public repositories',
		docs        => 'https://docs.github.com/rest/interactions/user?apiVersion=2026-03-10#remove-interaction-restrictions-from-your-public-repositories',
		},
	'interactions/remove-restrictions-for-org' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/interaction-limits',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Remove interaction restrictions for an organization',
		docs        => 'https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#remove-interaction-restrictions-for-an-organization',
		},
	'interactions/remove-restrictions-for-repo' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/interaction-limits',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Remove interaction restrictions for a repository',
		docs        => 'https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#remove-interaction-restrictions-for-a-repository',
		},
	'interactions/set-pull-request-bypass-list-for-repo' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/interaction-limits/pulls/bypass-list',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			{ name => 'users', in => 'body', type => 'array',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Add users to the pull request creation cap bypass list for a repository',
		docs        => 'https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#add-users-to-the-pull-request-creation-cap-bypass-list-for-a-repository',
		},
	'interactions/set-restrictions-for-authenticated-user' => {
		method      => 'PUT',
		path        => '/user/interaction-limits',
		stub        => true,
		parameters  => [
			{ name => 'limit',  in => 'body', type => 'string', required => true  },
			{ name => 'expiry', in => 'body', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::InteractionLimit',
		scopes      => [],
		summary     => 'Set interaction restrictions for your public repositories',
		docs        => 'https://docs.github.com/rest/interactions/user?apiVersion=2026-03-10#set-interaction-restrictions-for-your-public-repositories',
		},
	'interactions/set-restrictions-for-org' => {
		method      => 'PUT',
		path        => '/orgs/{org}/interaction-limits',
		stub        => true,
		parameters  => [
			{ name => 'org',    in => 'path', type => 'string', required => true  },
			{ name => 'limit',  in => 'body', type => 'string', required => true  },
			{ name => 'expiry', in => 'body', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::InteractionLimit',
		scopes      => [],
		summary     => 'Set interaction restrictions for an organization',
		docs        => 'https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#set-interaction-restrictions-for-an-organization',
		},
	'interactions/set-restrictions-for-repo' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/interaction-limits',
		stub        => true,
		parameters  => [
			{ name => 'owner',  in => 'path', type => 'string', required => true  },
			{ name => 'repo',   in => 'path', type => 'string', required => true  },
			{ name => 'limit',  in => 'body', type => 'string', required => true  },
			{ name => 'expiry', in => 'body', type => 'string', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::InteractionLimit',
		scopes      => [],
		summary     => 'Set interaction restrictions for a repository',
		docs        => 'https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#set-interaction-restrictions-for-a-repository',
		},
	'interactions/update-pull-request-creation-cap-for-org' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/interaction-limits/pulls/creation-cap',
		stub        => true,
		parameters  => [
			{ name => 'org',                    in => 'path', type => 'string',  required => true  },
			{ name => 'enabled',                in => 'body', type => 'boolean', required => true  },
			{ name => 'max_open_pull_requests', in => 'body', type => 'integer', required => false },
			{ name => 'include_drafts',         in => 'body', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Interactions::PullRequestCreationCap',
		scopes      => [],
		summary     => 'Update pull request creation cap for an org',
		docs        => 'https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#update-pull-request-creation-cap-for-an-org',
		},
	'interactions/update-pull-request-creation-cap-for-repo' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/interaction-limits/pulls/creation-cap',
		stub        => true,
		parameters  => [
			{ name => 'owner',                  in => 'path', type => 'string',  required => true  },
			{ name => 'repo',                   in => 'path', type => 'string',  required => true  },
			{ name => 'enabled',                in => 'body', type => 'boolean', required => true  },
			{ name => 'max_open_pull_requests', in => 'body', type => 'integer', required => false },
			{ name => 'include_drafts',         in => 'body', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Interactions::PullRequestCreationCap',
		scopes      => [],
		summary     => 'Update pull request creation cap for a repository',
		docs        => 'https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#update-pull-request-creation-cap-for-a-repository',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Interactions - the interaction limit operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Interactions;

	my $endpoint = Ghojo::Plumbing::Interactions->endpoints->{'interactions/get-restrictions-for-repo'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /repos/{owner}/{repo}/interaction-limits

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<interactions/>: the temporary limits on who can comment, open
issues, or create pull requests in the public repositories of an
organization, a repository, or the token user, plus the cap on how
many pull requests a user may have open at once and the repository's
list of users who bypass that cap.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</repos/{owner}/{repo}/interaction-limits>.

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

=item * interactions/get-pull-request-bypass-list-for-repo

C<GET /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list>. Get
the users who can open pull requests in a repository whatever its
pull request creation cap. The token user must have maintainer
permission. It returns a list of L<Ghojo::Type::User>. Not implemented
yet.

L<https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#get-pull-request-creation-cap-bypass-list-for-a-repository>

=item * interactions/get-pull-request-creation-cap-for-org

C<GET /orgs/{org}/interaction-limits/pulls/creation-cap>. Get the cap
on how many open pull requests a user can have at once across all of
an organization's public repositories. The token user must have admin
access to the organization. It returns a
L<Ghojo::Type::Interactions::PullRequestCreationCap>. Not implemented
yet.

L<https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#get-pull-request-creation-cap-for-an-org>

=item * interactions/get-pull-request-creation-cap-for-repo

C<GET /repos/{owner}/{repo}/interaction-limits/pulls/creation-cap>. Get
the cap on how many open pull requests a user can have at once in a
repository. The token user must have admin access to the repository.
It returns a L<Ghojo::Type::Interactions::PullRequestCreationCap>. Not
implemented yet.

L<https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#get-pull-request-creation-cap-for-a-repository>

=item * interactions/get-restrictions-for-authenticated-user

C<GET /user/interaction-limits>. Get the interaction restrictions on
the token user's public repositories: which kind of user can interact
with them, and when that ends. It returns a
L<Ghojo::Type::InteractionLimit>. When there are no restrictions, it
answers with a 204 instead. This response returns no message body. Not
implemented yet.

L<https://docs.github.com/rest/interactions/user?apiVersion=2026-03-10#get-interaction-restrictions-for-your-public-repositories>

=item * interactions/get-restrictions-for-org

C<GET /orgs/{org}/interaction-limits>. Get the interaction restrictions
for an organization: which kind of user can interact with its public
repositories, and when that ends. It returns a
L<Ghojo::Type::InteractionLimit>, which is empty when the organization
has no restrictions. Not implemented yet.

L<https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#get-interaction-restrictions-for-an-organization>

=item * interactions/get-restrictions-for-repo

C<GET /repos/{owner}/{repo}/interaction-limits>. Get the interaction
restrictions for a repository: which kind of user can interact with
it, and when that ends. It returns a L<Ghojo::Type::InteractionLimit>,
which is empty when the repository has no restrictions. Not
implemented yet.

L<https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#get-interaction-restrictions-for-a-repository>

=item * interactions/remove-pull-request-bypass-list-for-repo

C<DELETE /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list>.
Remove the logins in C<users> from a repository's pull request
creation cap bypass list, at most 100 at a time. The token user must
have maintainer permission. This response returns no message body.
Not implemented yet.

L<https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#remove-users-from-the-pull-request-creation-cap-bypass-list-for-a-repository>

=item * interactions/remove-restrictions-for-authenticated-user

C<DELETE /user/interaction-limits>. Remove all interaction
restrictions from the token user's public repositories. This response
returns no message body. Not implemented yet.

L<https://docs.github.com/rest/interactions/user?apiVersion=2026-03-10#remove-interaction-restrictions-from-your-public-repositories>

=item * interactions/remove-restrictions-for-org

C<DELETE /orgs/{org}/interaction-limits>. Remove all interaction
restrictions from an organization's public repositories. The token
user must be an owner of the organization. This response returns no
message body. Not implemented yet.

L<https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#remove-interaction-restrictions-for-an-organization>

=item * interactions/remove-restrictions-for-repo

C<DELETE /repos/{owner}/{repo}/interaction-limits>. Remove all
interaction restrictions from a repository. The token user must have
owner or admin access. It fails with a conflict when the user or
organization that owns the repository has its own restrictions. This
response returns no message body. Not implemented yet.

L<https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#remove-interaction-restrictions-for-a-repository>

=item * interactions/set-pull-request-bypass-list-for-repo

C<PUT /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list>. Add
the logins in C<users> to a repository's pull request creation cap
bypass list, at most 100 at a time; the list holds at most 100 users.
The token user must have maintainer permission. This response returns
no message body. Not implemented yet.

L<https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#add-users-to-the-pull-request-creation-cap-bypass-list-for-a-repository>

=item * interactions/set-restrictions-for-authenticated-user

C<PUT /user/interaction-limits>. Set interaction restrictions for all
of the token user's public repositories, replacing any set on its
repositories one by one. It takes C<limit> (C<existing_users>,
C<contributors_only> or C<collaborators_only>) and an optional
C<expiry> (C<one_day>, C<three_days>, C<one_week>, C<one_month> or
C<six_months>; the default is C<one_day>). It returns a
L<Ghojo::Type::InteractionLimit>. Not implemented yet.

L<https://docs.github.com/rest/interactions/user?apiVersion=2026-03-10#set-interaction-restrictions-for-your-public-repositories>

=item * interactions/set-restrictions-for-org

C<PUT /orgs/{org}/interaction-limits>. Set interaction restrictions for
all of an organization's public repositories, replacing any set on its
repositories one by one. It takes C<limit> (C<existing_users>,
C<contributors_only> or C<collaborators_only>) and an optional
C<expiry> (C<one_day>, C<three_days>, C<one_week>, C<one_month> or
C<six_months>; the default is C<one_day>). The token user must be an
owner of the organization. It returns a
L<Ghojo::Type::InteractionLimit>. Not implemented yet.

L<https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#set-interaction-restrictions-for-an-organization>

=item * interactions/set-restrictions-for-repo

C<PUT /repos/{owner}/{repo}/interaction-limits>. Set interaction
restrictions for a repository. It takes C<limit> (C<existing_users>,
C<contributors_only> or C<collaborators_only>) and an optional
C<expiry> (C<one_day>, C<three_days>, C<one_week>, C<one_month> or
C<six_months>; the default is C<one_day>). The token user must have
owner or admin access. It fails with a conflict when the user or
organization that owns the repository has its own restrictions. It
returns a L<Ghojo::Type::InteractionLimit>. Not implemented yet.

L<https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#set-interaction-restrictions-for-a-repository>

=item * interactions/update-pull-request-creation-cap-for-org

C<PATCH /orgs/{org}/interaction-limits/pulls/creation-cap>. Turn the
organization's pull request creation cap on or off with C<enabled>,
optionally setting C<max_open_pull_requests> (1 to 1000) and whether
drafts count, C<include_drafts>. The token user must have admin
access to the organization. It returns the
L<Ghojo::Type::Interactions::PullRequestCreationCap>. Not implemented
yet.

L<https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#update-pull-request-creation-cap-for-an-org>

=item * interactions/update-pull-request-creation-cap-for-repo

C<PATCH /repos/{owner}/{repo}/interaction-limits/pulls/creation-cap>.
Turn the repository's pull request creation cap on or off with
C<enabled>, optionally setting C<max_open_pull_requests> (1 to 1000)
and whether drafts count, C<include_drafts>. The token user must have
admin access to the repository. It returns the
L<Ghojo::Type::Interactions::PullRequestCreationCap>. Not implemented
yet.

L<https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#update-pull-request-creation-cap-for-a-repository>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<interactions> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
