#!perl

=encoding utf8

=head1 NAME

orgs.t - test Ghojo::Plumbing::Orgs

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Orgs>, then
fetch an organization from GitHub.

The tests that fetch contact GitHub. They look up the public C<github>
organization, and change nothing. The authenticated ones use the token
from L<Local::TestUtils/api_token>, and fail if there is no token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Orgs';
my $org   = 'github';

my %implemented = (
	'orgs/add-security-manager-team'                                             => 'PUT /orgs/{org}/security-managers/teams/{team_slug}',
	'orgs/assign-team-to-org-role'                                               => 'PUT /orgs/{org}/organization-roles/teams/{team_slug}/{role_id}',
	'orgs/assign-user-to-org-role'                                               => 'PUT /orgs/{org}/organization-roles/users/{username}/{role_id}',
	'orgs/block-user'                                                            => 'PUT /orgs/{org}/blocks/{username}',
	'orgs/cancel-invitation'                                                     => 'DELETE /orgs/{org}/invitations/{invitation_id}',
	'orgs/check-blocked-user'                                                    => 'GET /orgs/{org}/blocks/{username}',
	'orgs/check-membership-for-user'                                             => 'GET /orgs/{org}/members/{username}',
	'orgs/check-public-membership-for-user'                                      => 'GET /orgs/{org}/public_members/{username}',
	'orgs/convert-member-to-outside-collaborator'                                => 'PUT /orgs/{org}/outside_collaborators/{username}',
	'orgs/create-invitation'                                                     => 'POST /orgs/{org}/invitations',
	'orgs/create-issue-type'                                                     => 'POST /orgs/{org}/issue-types',
	'orgs/custom-properties-for-repos-create-or-update-organization-definition'  => 'PUT /orgs/{org}/properties/schema/{custom_property_name}',
	'orgs/custom-properties-for-repos-create-or-update-organization-definitions' => 'PATCH /orgs/{org}/properties/schema',
	'orgs/custom-properties-for-repos-create-or-update-organization-values'      => 'PATCH /orgs/{org}/properties/values',
	'orgs/custom-properties-for-repos-delete-organization-definition'            => 'DELETE /orgs/{org}/properties/schema/{custom_property_name}',
	'orgs/custom-properties-for-repos-get-organization-definition'               => 'GET /orgs/{org}/properties/schema/{custom_property_name}',
	'orgs/custom-properties-for-repos-get-organization-definitions'              => 'GET /orgs/{org}/properties/schema',
	'orgs/delete'                                                                => 'DELETE /orgs/{org}',
	'orgs/delete-issue-type'                                                     => 'DELETE /orgs/{org}/issue-types/{issue_type_id}',
	'orgs/get'                                                                   => 'GET /orgs/{org}',
	'orgs/get-membership-for-authenticated-user'                                 => 'GET /user/memberships/orgs/{org}',
	'orgs/get-membership-for-user'                                               => 'GET /orgs/{org}/memberships/{username}',
	'orgs/get-org-role'                                                          => 'GET /orgs/{org}/organization-roles/{role_id}',
	'orgs/list'                                                                  => 'GET /organizations',
	'orgs/list-blocked-users'                                                    => 'GET /orgs/{org}/blocks',
	'orgs/list-failed-invitations'                                               => 'GET /orgs/{org}/failed_invitations',
	'orgs/list-for-authenticated-user'                                           => 'GET /user/orgs',
	'orgs/list-for-user'                                                         => 'GET /users/{username}/orgs',
	'orgs/list-invitation-teams'                                                 => 'GET /orgs/{org}/invitations/{invitation_id}/teams',
	'orgs/list-issue-types'                                                      => 'GET /orgs/{org}/issue-types',
	'orgs/list-members'                                                          => 'GET /orgs/{org}/members',
	'orgs/list-memberships-for-authenticated-user'                               => 'GET /user/memberships/orgs',
	'orgs/list-org-roles'                                                        => 'GET /orgs/{org}/organization-roles',
	'orgs/list-outside-collaborators'                                            => 'GET /orgs/{org}/outside_collaborators',
	'orgs/list-pending-invitations'                                              => 'GET /orgs/{org}/invitations',
	'orgs/list-public-members'                                                   => 'GET /orgs/{org}/public_members',
	'orgs/list-security-manager-teams'                                           => 'GET /orgs/{org}/security-managers',
	'orgs/remove-member'                                                         => 'DELETE /orgs/{org}/members/{username}',
	'orgs/remove-membership-for-user'                                            => 'DELETE /orgs/{org}/memberships/{username}',
	'orgs/remove-outside-collaborator'                                           => 'DELETE /orgs/{org}/outside_collaborators/{username}',
	'orgs/remove-public-membership-for-authenticated-user'                       => 'DELETE /orgs/{org}/public_members/{username}',
	'orgs/remove-security-manager-team'                                          => 'DELETE /orgs/{org}/security-managers/teams/{team_slug}',
	'orgs/revoke-all-org-roles-team'                                             => 'DELETE /orgs/{org}/organization-roles/teams/{team_slug}',
	'orgs/revoke-all-org-roles-user'                                             => 'DELETE /orgs/{org}/organization-roles/users/{username}',
	'orgs/revoke-org-role-team'                                                  => 'DELETE /orgs/{org}/organization-roles/teams/{team_slug}/{role_id}',
	'orgs/revoke-org-role-user'                                                  => 'DELETE /orgs/{org}/organization-roles/users/{username}/{role_id}',
	'orgs/set-membership-for-user'                                               => 'PUT /orgs/{org}/memberships/{username}',
	'orgs/set-public-membership-for-authenticated-user'                          => 'PUT /orgs/{org}/public_members/{username}',
	'orgs/unblock-user'                                                          => 'DELETE /orgs/{org}/blocks/{username}',
	'orgs/update-issue-type'                                                     => 'PUT /orgs/{org}/issue-types/{issue_type_id}',
	'orgs/update-membership-for-authenticated-user'                              => 'PATCH /user/memberships/orgs/{org}',
	);

my %returns = (
	'orgs/get'                                      => 'Ghojo::Type::Organization',
	'orgs/list-for-user'                            => 'Ghojo::Type::Organization',
	'orgs/list-members'                             => 'Ghojo::Type::User',
	'orgs/get-membership-for-user'                  => 'Ghojo::Type::Organization::Membership',
	'orgs/create-invitation'                        => 'Ghojo::Type::Organization::Invitation',
	'orgs/list-invitation-teams'                    => 'Ghojo::Type::Organization::Team',
	'orgs/get-org-role'                             => 'Ghojo::Type::Organization::Role',
	'orgs/list-issue-types'                         => 'Ghojo::Type::Organization::IssueType',
	'orgs/check-membership-for-user'                => 'boolean',
	'orgs/remove-member'                            => undef,
	);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

=item * sanity

The module loads.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * operations

The table has 114 operations in GitHub's C<orgs> category: 107
C<orgs/> operations and 7 C<repos/>. The category's C<api-insights/>
operations are in L<Ghojo::Plumbing::ApiInsights>, and its
C<hosted-compute/> operations are in L<Ghojo::Plumbing::HostedCompute>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 114, 'has 114 operations';

	my %prefixes = ( 'orgs' => 107, 'repos' => 7 );
	foreach my $prefix ( sort keys %prefixes ) {
		is scalar( grep { m{\A\Q$prefix\E/} } @operations ), $prefixes{$prefix}, "has $prefixes{$prefix} $prefix operations";
		}
	};

=item * implemented

Each of the implemented operations has its method and path, every key
of a full entry, and an C<orgs> doc link pinned to the API version. It
lists each placeholder in its path as a required path parameter, and
says which HTTP statuses mean it worked.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $implemented{$id}, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		ok scalar $endpoint->{success}->@*, "$id has success statuses";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/orgs/\S+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * returns

A sample of the implemented operations return what GitHub sends: a
type, C<boolean> for a check, or nothing.

=cut

subtest 'returns' => sub {
	foreach my $id ( sort keys %returns ) {
		is $class->endpoints->{$id}{returns}, $returns{$id}, "$id returns";
		}
	};

=item * lists

The paged lists say so, and the organization roles come in the
C<roles> key.

=cut

subtest 'lists' => sub {
	foreach my $id ( qw(orgs/list orgs/list-for-user orgs/list-members orgs/list-public-members) ) {
		ok $class->endpoints->{$id}{pages}, "$id pages";
		}
	ok ! $class->endpoints->{'orgs/get'}{pages}, 'orgs/get does not page';
	is $class->endpoints->{'orgs/list-org-roles'}{list_key}, 'roles', 'orgs/list-org-roles list_key';
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry
and C<stub>, and it lists each placeholder in its path as a required
path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 63, 'has 63 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Orgs';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( orgs_update => org => $org )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * unauthenticated

Without a token, Ghojo gets the C<github> organization and can't find
an organization that doesn't exist.

=cut

subtest 'unauthenticated' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->can_call_ok( 'orgs_get' )
		->call_ok( orgs_get => org => $org )
		->success_isa_ok( 'Ghojo::Type::Organization' )
		->interstitial( sub ( $ghojo, $result ) {
			$result->objects->first->login eq $org;
			}, "got $org" )

		->call_ok( orgs_get => org => 'ghojo-no-such-org-' . time )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

=item * authenticated

With the token, Ghojo gets the C<github> organization.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'orgs_get' )
		->call_ok( orgs_get => org => $org )
		->success_isa_ok( 'Ghojo::Type::Organization' )
		->interstitial( sub ( $ghojo, $result ) {
			$result->objects->first->login eq $org;
			}, "got $org" );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Orgs>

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
