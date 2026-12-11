package Ghojo::Plumbing::Oidc;
use v5.40;

my %Endpoints = (
	'oidc/create-oidc-custom-property-inclusion-for-enterprise' => {
		method      => 'POST',
		path        => '/enterprises/{enterprise}/actions/oidc/customization/properties/repo',
		parameters  => [
			{ name => 'enterprise',           in => 'path', type => 'string', required => true },
			{ name => 'custom_property_name', in => 'body', type => 'string', required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Oidc::CustomPropertyInclusion',
		scopes      => [ 'admin:enterprise' ],
		summary     => 'Create an OIDC custom property inclusion for an enterprise',
		docs        => 'https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#create-an-oidc-custom-property-inclusion-for-an-enterprise',
		},
	'oidc/create-oidc-custom-property-inclusion-for-org' => {
		method      => 'POST',
		path        => '/orgs/{org}/actions/oidc/customization/properties/repo',
		parameters  => [
			{ name => 'org',                  in => 'path', type => 'string', required => true },
			{ name => 'custom_property_name', in => 'body', type => 'string', required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Oidc::CustomPropertyInclusion',
		scopes      => [ 'admin:org' ],
		summary     => 'Create an OIDC custom property inclusion for an organization',
		docs        => 'https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#create-an-oidc-custom-property-inclusion-for-an-organization',
		},
	'oidc/delete-oidc-custom-property-inclusion-for-enterprise' => {
		method      => 'DELETE',
		path        => '/enterprises/{enterprise}/actions/oidc/customization/properties/repo/{custom_property_name}',
		parameters  => [
			{ name => 'enterprise',           in => 'path', type => 'string', required => true },
			{ name => 'custom_property_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'admin:enterprise' ],
		summary     => 'Delete an OIDC custom property inclusion for an enterprise',
		docs        => 'https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#delete-an-oidc-custom-property-inclusion-for-an-enterprise',
		},
	'oidc/delete-oidc-custom-property-inclusion-for-org' => {
		method      => 'DELETE',
		path        => '/orgs/{org}/actions/oidc/customization/properties/repo/{custom_property_name}',
		parameters  => [
			{ name => 'org',                  in => 'path', type => 'string', required => true },
			{ name => 'custom_property_name', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'admin:org' ],
		summary     => 'Delete an OIDC custom property inclusion for an organization',
		docs        => 'https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#delete-an-oidc-custom-property-inclusion-for-an-organization',
		},
	'oidc/get-oidc-custom-sub-template-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/actions/oidc/customization/sub',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Organization::OidcCustomSub',
		scopes      => [ 'read:org' ],
		summary     => 'Get the customization template for an OIDC subject claim for an organization',
		docs        => 'https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#get-the-customization-template-for-an-oidc-subject-claim-for-an-organization',
		},
	'oidc/list-oidc-custom-property-inclusions-for-enterprise' => {
		method      => 'GET',
		path        => '/enterprises/{enterprise}/actions/oidc/customization/properties/repo',
		stub        => true,
		parameters  => [
			{ name => 'enterprise', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Oidc::CustomPropertyInclusion',
		scopes      => [ 'admin:enterprise' ],
		summary     => 'List OIDC custom property inclusions for an enterprise',
		docs        => 'https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#list-oidc-custom-property-inclusions-for-an-enterprise',
		},
	'oidc/list-oidc-custom-property-inclusions-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/actions/oidc/customization/properties/repo',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Oidc::CustomPropertyInclusion',
		scopes      => [ 'read:org' ],
		summary     => 'List OIDC custom property inclusions for an organization',
		docs        => 'https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#list-oidc-custom-property-inclusions-for-an-organization',
		},
	'oidc/update-oidc-custom-sub-template-for-org' => {
		method      => 'PUT',
		path        => '/orgs/{org}/actions/oidc/customization/sub',
		parameters  => [
			{ name => 'org',                   in => 'path', type => 'string',  required => true  },
			{ name => 'include_claim_keys',    in => 'body', type => 'array',   required => false },
			{ name => 'use_immutable_subject', in => 'body', type => 'boolean', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'empty_object',
		scopes      => [ 'write:org' ],
		summary     => 'Set the customization template for an OIDC subject claim for an organization',
		docs        => 'https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#set-the-customization-template-for-an-oidc-subject-claim-for-an-organization',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Oidc - the OpenID Connect operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Oidc;

	my $endpoint = Ghojo::Plumbing::Oidc->endpoints->{'oidc/get-oidc-custom-sub-template-for-org'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /orgs/{org}/actions/oidc/customization/sub

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<oidc/>. They shape the OpenID Connect tokens GitHub Actions gives
workflows in an organization or enterprise: the custom properties the
tokens include, and an organization's template for the subject claim.
The same template for one repository is in L<Ghojo::Plumbing::Actions>.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</orgs/{org}/actions/oidc/customization/sub>.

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

=item * oidc/create-oidc-custom-property-inclusion-for-enterprise

C<POST /enterprises/{enterprise}/actions/oidc/customization/properties/repo>.
Create an OIDC custom property inclusion for an enterprise. It
requires C<enterprise> and C<custom_property_name>. A success, a 201,
holds the new L<Ghojo::Type::Oidc::CustomPropertyInclusion>.

L<https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#create-an-oidc-custom-property-inclusion-for-an-enterprise>

=item * oidc/create-oidc-custom-property-inclusion-for-org

C<POST /orgs/{org}/actions/oidc/customization/properties/repo>.
Create an OIDC custom property inclusion for an organization. It
requires C<org> and C<custom_property_name>. A success, a 201, holds
the new L<Ghojo::Type::Oidc::CustomPropertyInclusion>.

L<https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#create-an-oidc-custom-property-inclusion-for-an-organization>

=item * oidc/delete-oidc-custom-property-inclusion-for-enterprise

C<DELETE /enterprises/{enterprise}/actions/oidc/customization/properties/repo/{custom_property_name}>.
Delete an OIDC custom property inclusion for an enterprise. It
requires C<enterprise> and C<custom_property_name>. This response
returns no message body.

L<https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#delete-an-oidc-custom-property-inclusion-for-an-enterprise>

=item * oidc/delete-oidc-custom-property-inclusion-for-org

C<DELETE /orgs/{org}/actions/oidc/customization/properties/repo/{custom_property_name}>.
Delete an OIDC custom property inclusion for an organization. It
requires C<org> and C<custom_property_name>. This response returns no
message body.

L<https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#delete-an-oidc-custom-property-inclusion-for-an-organization>

=item * oidc/get-oidc-custom-sub-template-for-org

C<GET /orgs/{org}/actions/oidc/customization/sub>. Get the
customization template for an OIDC subject claim for an organization.
It returns a L<Ghojo::Type::Organization::OidcCustomSub>. Not implemented
yet.

L<https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#get-the-customization-template-for-an-oidc-subject-claim-for-an-organization>

=item * oidc/list-oidc-custom-property-inclusions-for-enterprise

C<GET /enterprises/{enterprise}/actions/oidc/customization/properties/repo>.
List OIDC custom property inclusions for an enterprise. It returns a
list of L<Ghojo::Type::Oidc::CustomPropertyInclusion>. Not
implemented yet.

L<https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#list-oidc-custom-property-inclusions-for-an-enterprise>

=item * oidc/list-oidc-custom-property-inclusions-for-org

C<GET /orgs/{org}/actions/oidc/customization/properties/repo>. List
OIDC custom property inclusions for an organization. It returns a list
of L<Ghojo::Type::Oidc::CustomPropertyInclusion>. Not
implemented yet.

L<https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#list-oidc-custom-property-inclusions-for-an-organization>

=item * oidc/update-oidc-custom-sub-template-for-org

C<PUT /orgs/{org}/actions/oidc/customization/sub>. Set the
customization template for an OIDC subject claim for an organization.
It requires C<org>, and optionally takes C<include_claim_keys> and
C<use_immutable_subject>. GitHub answers with an empty JSON object, so
a success holds nothing.

L<https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#set-the-customization-template-for-an-oidc-subject-claim-for-an-organization>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<oidc> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
