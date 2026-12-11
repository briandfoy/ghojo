package Ghojo::Plumbing::Campaigns;
use v5.40;

my %Endpoints = (
	'campaigns/create-campaign' => {
		method      => 'POST',
		path        => '/orgs/{org}/campaigns',
		parameters  => [
			{ name => 'org',                    in => 'path', type => 'string',  required => true  },
			{ name => 'name',                   in => 'body', type => 'string',  required => true  },
			{ name => 'description',            in => 'body', type => 'string',  required => true  },
			{ name => 'managers',               in => 'body', type => 'array',   required => false },
			{ name => 'team_managers',          in => 'body', type => 'array',   required => false },
			{ name => 'ends_at',                in => 'body', type => 'string',  required => true  },
			{ name => 'contact_link',           in => 'body', type => 'string',  required => false },
			{ name => 'code_scanning_alerts',   in => 'body', type => 'array',   required => false },
			{ name => 'generate_issues',        in => 'body', type => 'boolean', required => false },
			{ name => 'secret_scanning_alerts', in => 'body', type => 'array',   required => false },
			],
		one_of      => [ [ 'code_scanning_alerts' ], [ 'secret_scanning_alerts' ] ],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Campaign',
		scopes      => [ 'security_events' ],
		summary     => 'Create a campaign for an organization',
		docs        => 'https://docs.github.com/rest/campaigns/campaigns?apiVersion=2026-03-10#create-a-campaign-for-an-organization',
		},
	'campaigns/delete-campaign' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/campaigns/{campaign_number}',
		parameters  => [
			{ name => 'org',             in => 'path', type => 'string',  required => true },
			{ name => 'campaign_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'security_events' ],
		summary     => 'Delete a campaign for an organization',
		docs        => 'https://docs.github.com/rest/campaigns/campaigns?apiVersion=2026-03-10#delete-a-campaign-for-an-organization',
		},
	'campaigns/get-campaign-summary' => {
		method      => 'GET',
		path        => '/orgs/{org}/campaigns/{campaign_number}',
		stub        => true,
		parameters  => [
			{ name => 'org',             in => 'path', type => 'string',  required => true },
			{ name => 'campaign_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Campaign',
		scopes      => [ 'security_events' ],
		summary     => 'Get a campaign for an organization',
		docs        => 'https://docs.github.com/rest/campaigns/campaigns?apiVersion=2026-03-10#get-a-campaign-for-an-organization',
		},
	'campaigns/list-org-campaigns' => {
		method      => 'GET',
		path        => '/orgs/{org}/campaigns',
		stub        => true,
		parameters  => [
			{ name => 'org',       in => 'path',  type => 'string',  required => true  },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'direction', in => 'query', type => 'string',  required => false },
			{ name => 'state',     in => 'query', type => 'string',  required => false },
			{ name => 'sort',      in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Campaign',
		scopes      => [ 'security_events' ],
		summary     => 'List campaigns for an organization',
		docs        => 'https://docs.github.com/rest/campaigns/campaigns?apiVersion=2026-03-10#list-campaigns-for-an-organization',
		},
	'campaigns/update-campaign' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/campaigns/{campaign_number}',
		parameters  => [
			{ name => 'org',             in => 'path', type => 'string',  required => true  },
			{ name => 'campaign_number', in => 'path', type => 'integer', required => true  },
			{ name => 'name',            in => 'body', type => 'string',  required => false },
			{ name => 'description',     in => 'body', type => 'string',  required => false },
			{ name => 'managers',        in => 'body', type => 'array',   required => false },
			{ name => 'team_managers',   in => 'body', type => 'array',   required => false },
			{ name => 'ends_at',         in => 'body', type => 'string',  required => false },
			{ name => 'contact_link',    in => 'body', type => 'string',  required => false },
			{ name => 'state',           in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::Campaign',
		scopes      => [ 'security_events' ],
		summary     => 'Update a campaign',
		docs        => 'https://docs.github.com/rest/campaigns/campaigns?apiVersion=2026-03-10#update-a-campaign',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Campaigns - the security campaign operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Campaigns;

	my $endpoint = Ghojo::Plumbing::Campaigns->endpoints->{'campaigns/list-org-campaigns'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /orgs/{org}/campaigns

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<campaigns/>: security campaigns, which gather an organization's code
scanning alerts under a name, a deadline and a set of managers so that
teams can fix them together. The token user must be an owner or
security manager of the organization.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</orgs/{org}/campaigns>.

=item * parameters

An array reference of the operation's parameters. Each is a hash
reference with the parameter's C<name>, where it goes (C<in>), its
C<type>, and whether it is C<required>.

=item * one_of

An array reference of field sets. Each set is an array reference of
the body parameters that go together. The call must give every
parameter of exactly one set, such as C<code_scanning_alerts> or
C<secret_scanning_alerts> but not both. Only an entry whose body takes
one of several sets has this key.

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
operation needs. The token needs every listed scope, not just one of
them. It is empty when GitHub names none.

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

=item * campaigns/create-campaign

C<POST /orgs/{org}/campaigns>. Create a campaign for an organization.
It requires the C<org>, a C<name>, a C<description>, an C<ends_at>
date and time in the future, and exactly one of
C<code_scanning_alerts> or C<secret_scanning_alerts>, the alerts to
include. Each code scanning alert entry is a hash reference of a
C<repository_id> and its C<alert_numbers>. It optionally takes
C<managers> (user logins), C<team_managers> (team slugs), a
C<contact_link>, and C<generate_issues> to have GitHub open issues for
the campaign. A success holds the new
L<Ghojo::Type::Organization::Campaign>.

L<https://docs.github.com/rest/campaigns/campaigns?apiVersion=2026-03-10#create-a-campaign-for-an-organization>

=item * campaigns/delete-campaign

C<DELETE /orgs/{org}/campaigns/{campaign_number}>. Delete a campaign
for an organization. It requires the C<org> and the
C<campaign_number>. This response returns no message body.

L<https://docs.github.com/rest/campaigns/campaigns?apiVersion=2026-03-10#delete-a-campaign-for-an-organization>

=item * campaigns/get-campaign-summary

C<GET /orgs/{org}/campaigns/{campaign_number}>. Get a campaign for an
organization, with its alert counts. It returns a
L<Ghojo::Type::Organization::Campaign>. Not implemented yet.

L<https://docs.github.com/rest/campaigns/campaigns?apiVersion=2026-03-10#get-a-campaign-for-an-organization>

=item * campaigns/list-org-campaigns

C<GET /orgs/{org}/campaigns>. List campaigns for an organization,
optionally only those in a C<state> (C<open> or C<closed>), sorted by
C<sort> (C<created>, C<updated>, C<ends_at> or C<published>) in
C<direction> (C<asc> or C<desc>). It returns a paged list of
L<Ghojo::Type::Organization::Campaign>. Not implemented yet.

L<https://docs.github.com/rest/campaigns/campaigns?apiVersion=2026-03-10#list-campaigns-for-an-organization>

=item * campaigns/update-campaign

C<PATCH /orgs/{org}/campaigns/{campaign_number}>. Update a campaign's
C<name>, C<description>, C<managers> (user logins), C<team_managers>
(team slugs), C<ends_at>, C<contact_link> or C<state> (C<open> or
C<closed>). It requires the C<org> and the C<campaign_number>; every
other value is optional, and a value left out stays as it is. A
success holds the updated L<Ghojo::Type::Organization::Campaign>.

L<https://docs.github.com/rest/campaigns/campaigns?apiVersion=2026-03-10#update-a-campaign>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<campaigns> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
