#!perl

=encoding utf8

=head1 NAME

copilot_spaces.t - test Ghojo::Plumbing::CopilotSpaces

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::CopilotSpaces>, then send each implemented
operation to an organization or user that doesn't exist.

The tests that ask GitHub change nothing. The authenticated ones use
the token from L<Local::TestUtils/api_token>, and fail if there is no
token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::CopilotSpaces';

my $missing_org  = 'ghojo-no-such-org';
my $missing_user = 'ghojo-no-such-user';

my $collaborator = 'Ghojo::Type::CopilotSpace::Collaborator';
my $resource     = 'Ghojo::Type::CopilotSpace::Resource';
my $space        = 'Ghojo::Type::CopilotSpace';

my %implemented = (
	'copilot-spaces/add-collaborator-for-org'     => [ 'POST /orgs/{org}/copilot-spaces/{space_number}/collaborators', $collaborator ],
	'copilot-spaces/add-collaborator-for-user'    => [ 'POST /users/{username}/copilot-spaces/{space_number}/collaborators', $collaborator ],
	'copilot-spaces/create-for-org'               => [ 'POST /orgs/{org}/copilot-spaces', $space ],
	'copilot-spaces/create-for-user'              => [ 'POST /users/{username}/copilot-spaces', $space ],
	'copilot-spaces/create-resource-for-org'      => [ 'POST /orgs/{org}/copilot-spaces/{space_number}/resources', $resource ],
	'copilot-spaces/create-resource-for-user'     => [ 'POST /users/{username}/copilot-spaces/{space_number}/resources', $resource ],
	'copilot-spaces/delete-for-org'               => [ 'DELETE /orgs/{org}/copilot-spaces/{space_number}', undef ],
	'copilot-spaces/delete-for-user'              => [ 'DELETE /users/{username}/copilot-spaces/{space_number}', undef ],
	'copilot-spaces/delete-resource-for-org'      => [ 'DELETE /orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}', undef ],
	'copilot-spaces/delete-resource-for-user'     => [ 'DELETE /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}', undef ],
	'copilot-spaces/remove-collaborator-for-org'  => [ 'DELETE /orgs/{org}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}', undef ],
	'copilot-spaces/remove-collaborator-for-user' => [ 'DELETE /users/{username}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}', undef ],
	'copilot-spaces/update-collaborator-for-org'  => [ 'PUT /orgs/{org}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}', $collaborator ],
	'copilot-spaces/update-collaborator-for-user' => [ 'PUT /users/{username}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}', $collaborator ],
	'copilot-spaces/update-for-org'               => [ 'PUT /orgs/{org}/copilot-spaces/{space_number}', $space ],
	'copilot-spaces/update-for-user'              => [ 'PUT /users/{username}/copilot-spaces/{space_number}', $space ],
	'copilot-spaces/update-resource-for-org'      => [ 'PUT /orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}', $resource ],
	'copilot-spaces/update-resource-for-user'     => [ 'PUT /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}', $resource ],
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

The table has all 28 operations whose C<operationId> starts with
C<copilot-spaces/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 28, 'has 28 operations';
	is scalar( grep { ! m{\Acopilot-spaces/} } @operations ), 0, 'every one is a copilot-spaces operation';
	};

=item * implemented

Each of the 18 implemented operations has its method and path, every
key of a full entry, what it returns, and a C<copilot-spaces> doc link
pinned to the API version. It doesn't come in pages, and it lists each
placeholder in its path as a required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/copilot-spaces/[\w-]+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Adding a collaborator and creating a space succeed with a 201. Creating
a resource succeeds with a 201, or with a 200 when the space already
has that file. Deleting a space or a resource and removing a
collaborator succeed with a 204. Changing a space or a resource
succeeds with a 200. Changing a collaborator's role succeeds with a
200, or with a 204 when the new role removes the collaborator.

=cut

subtest 'success' => sub {
	my %success = (
		'copilot-spaces/add-collaborator-for-org'     => [ 201 ],
		'copilot-spaces/add-collaborator-for-user'    => [ 201 ],
		'copilot-spaces/create-for-org'               => [ 201 ],
		'copilot-spaces/create-for-user'              => [ 201 ],
		'copilot-spaces/create-resource-for-org'      => [ 200, 201 ],
		'copilot-spaces/create-resource-for-user'     => [ 200, 201 ],
		'copilot-spaces/delete-for-org'               => [ 204 ],
		'copilot-spaces/delete-for-user'              => [ 204 ],
		'copilot-spaces/delete-resource-for-org'      => [ 204 ],
		'copilot-spaces/delete-resource-for-user'     => [ 204 ],
		'copilot-spaces/remove-collaborator-for-org'  => [ 204 ],
		'copilot-spaces/remove-collaborator-for-user' => [ 204 ],
		'copilot-spaces/update-collaborator-for-org'  => [ 200, 204 ],
		'copilot-spaces/update-collaborator-for-user' => [ 200, 204 ],
		'copilot-spaces/update-for-org'               => [ 200 ],
		'copilot-spaces/update-for-user'              => [ 200 ],
		'copilot-spaces/update-resource-for-org'      => [ 200 ],
		'copilot-spaces/update-resource-for-user'     => [ 200 ],
		);

	foreach my $id ( sort keys %success ) {
		is_deeply $class->endpoints->{$id}{success}, $success{$id}, "$id success statuses";
		}
	};

=item * body parameters

Each implemented operation lists what goes in its body, and which of
those it requires. The deletes and removals send no body.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'copilot-spaces/add-collaborator-for-org'     => [ qw(actor_type actor_identifier role) ],
		'copilot-spaces/add-collaborator-for-user'    => [ qw(actor_type actor_identifier role) ],
		'copilot-spaces/create-for-org'               => [ qw(name description general_instructions base_role resources_attributes) ],
		'copilot-spaces/create-for-user'              => [ qw(name description general_instructions base_role resources_attributes) ],
		'copilot-spaces/create-resource-for-org'      => [ qw(resource_type metadata) ],
		'copilot-spaces/create-resource-for-user'     => [ qw(resource_type metadata) ],
		'copilot-spaces/delete-for-org'               => [],
		'copilot-spaces/delete-for-user'              => [],
		'copilot-spaces/delete-resource-for-org'      => [],
		'copilot-spaces/delete-resource-for-user'     => [],
		'copilot-spaces/remove-collaborator-for-org'  => [],
		'copilot-spaces/remove-collaborator-for-user' => [],
		'copilot-spaces/update-collaborator-for-org'  => [ qw(role) ],
		'copilot-spaces/update-collaborator-for-user' => [ qw(role) ],
		'copilot-spaces/update-for-org'               => [ qw(name description general_instructions base_role resources_attributes) ],
		'copilot-spaces/update-for-user'              => [ qw(name description general_instructions base_role resources_attributes) ],
		'copilot-spaces/update-resource-for-org'      => [ qw(metadata) ],
		'copilot-spaces/update-resource-for-user'     => [ qw(metadata) ],
		);

	my %required = (
		'copilot-spaces/add-collaborator-for-org'     => [ qw(actor_type actor_identifier role) ],
		'copilot-spaces/add-collaborator-for-user'    => [ qw(actor_type actor_identifier role) ],
		'copilot-spaces/create-for-org'               => [ qw(name) ],
		'copilot-spaces/create-for-user'              => [ qw(name) ],
		'copilot-spaces/create-resource-for-org'      => [ qw(resource_type metadata) ],
		'copilot-spaces/create-resource-for-user'     => [ qw(resource_type metadata) ],
		'copilot-spaces/delete-for-org'               => [],
		'copilot-spaces/delete-for-user'              => [],
		'copilot-spaces/delete-resource-for-org'      => [],
		'copilot-spaces/delete-resource-for-user'     => [],
		'copilot-spaces/remove-collaborator-for-org'  => [],
		'copilot-spaces/remove-collaborator-for-user' => [],
		'copilot-spaces/update-collaborator-for-org'  => [ qw(role) ],
		'copilot-spaces/update-collaborator-for-user' => [ qw(role) ],
		'copilot-spaces/update-for-org'               => [],
		'copilot-spaces/update-for-user'              => [],
		'copilot-spaces/update-resource-for-org'      => [],
		'copilot-spaces/update-resource-for-user'     => [],
		);

	foreach my $id ( sort keys %body ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id}, "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $required{$id}, "$id required body parameters";
		}
	};

=item * scopes

Each implemented operation needs the classic scopes GitHub names for
it. Deleting an organization's space needs both C<read:org> and
C<repo>.

=cut

subtest 'scopes' => sub {
	my %scopes = (
		'copilot-spaces/add-collaborator-for-org'     => [ 'write:org' ],
		'copilot-spaces/add-collaborator-for-user'    => [ 'user' ],
		'copilot-spaces/create-for-org'               => [ 'read:org' ],
		'copilot-spaces/create-for-user'              => [ 'read:user' ],
		'copilot-spaces/create-resource-for-org'      => [ 'write:org' ],
		'copilot-spaces/create-resource-for-user'     => [ 'write:user' ],
		'copilot-spaces/delete-for-org'               => [ 'read:org', 'repo' ],
		'copilot-spaces/delete-for-user'              => [ 'user' ],
		'copilot-spaces/delete-resource-for-org'      => [ 'write:org' ],
		'copilot-spaces/delete-resource-for-user'     => [ 'write:user' ],
		'copilot-spaces/remove-collaborator-for-org'  => [ 'write:org' ],
		'copilot-spaces/remove-collaborator-for-user' => [ 'user' ],
		'copilot-spaces/update-collaborator-for-org'  => [ 'write:org' ],
		'copilot-spaces/update-collaborator-for-user' => [ 'user' ],
		'copilot-spaces/update-for-org'               => [ 'read:org' ],
		'copilot-spaces/update-for-user'              => [ 'read:user' ],
		'copilot-spaces/update-resource-for-org'      => [ 'write:org' ],
		'copilot-spaces/update-resource-for-user'     => [ 'write:user' ],
		);

	foreach my $id ( sort keys %scopes ) {
		is_deeply $class->endpoints->{$id}{scopes}, $scopes{$id}, "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a C<copilot-spaces> doc link pinned to the API version, and
it lists each placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 10, 'has 10 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/copilot-spaces/[\w-]+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * list keys

The six lists that GitHub wraps in an object name the key that holds
the list. Only the lists of spaces come in pages.

=cut

subtest 'list keys' => sub {
	my %list_keys = (
		'copilot-spaces/list-collaborators-for-org'  => 'collaborators',
		'copilot-spaces/list-collaborators-for-user' => 'collaborators',
		'copilot-spaces/list-for-org'                => 'spaces',
		'copilot-spaces/list-for-user'               => 'spaces',
		'copilot-spaces/list-resources-for-org'      => 'resources',
		'copilot-spaces/list-resources-for-user'     => 'resources',
		);

	foreach my $id ( sort keys %list_keys ) {
		my $endpoint = $class->endpoints->{$id};
		is $endpoint->{list_key}, $list_keys{$id}, "$id list_key";
		is !! $endpoint->{pages}, $list_keys{$id} eq 'spaces', "$id pages";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::CopilotSpaces';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( copilot_spaces_get_for_org => org => 'github', space_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing values

Each implemented operation that requires body values, called without
one of them, returns a L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing values' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( copilot_spaces_add_collaborator_for_org => org => $missing_org, space_number => 1, actor_type => 'User', actor_identifier => 'octocat' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( copilot_spaces_add_collaborator_for_user => username => $missing_user, space_number => 1, actor_type => 'User', role => 'reader' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( copilot_spaces_create_for_org => org => $missing_org, description => 'no name' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( copilot_spaces_create_for_user => username => $missing_user, description => 'no name' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( copilot_spaces_create_resource_for_org => org => $missing_org, space_number => 1, resource_type => 'free_text' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( copilot_spaces_create_resource_for_user => username => $missing_user, space_number => 1, metadata => { name => 'notes', text => 'notes' } )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( copilot_spaces_update_collaborator_for_org => org => $missing_org, space_number => 1, actor_type => 'User', actor_identifier => 'octocat' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( copilot_spaces_update_collaborator_for_user => username => $missing_user, space_number => 1, actor_type => 'User', actor_identifier => 'octocat' )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, each implemented operation sent to an organization or
user that doesn't exist gets a 404, and changes nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'copilot_spaces_add_collaborator_for_org' )
		->call_ok( copilot_spaces_add_collaborator_for_org => org => $missing_org, space_number => 1, actor_type => 'User', actor_identifier => 'octocat', role => 'reader' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_spaces_add_collaborator_for_user' )
		->call_ok( copilot_spaces_add_collaborator_for_user => username => $missing_user, space_number => 1, actor_type => 'User', actor_identifier => 'octocat', role => 'reader' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_spaces_create_for_org' )
		->call_ok( copilot_spaces_create_for_org => org => $missing_org, name => 'Ghojo test space' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_spaces_create_for_user' )
		->call_ok( copilot_spaces_create_for_user => username => $missing_user, name => 'Ghojo test space' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_spaces_create_resource_for_org' )
		->call_ok( copilot_spaces_create_resource_for_org => org => $missing_org, space_number => 1, resource_type => 'free_text', metadata => { name => 'notes', text => 'notes' } )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_spaces_create_resource_for_user' )
		->call_ok( copilot_spaces_create_resource_for_user => username => $missing_user, space_number => 1, resource_type => 'free_text', metadata => { name => 'notes', text => 'notes' } )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_spaces_delete_for_org' )
		->call_ok( copilot_spaces_delete_for_org => org => $missing_org, space_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_spaces_delete_for_user' )
		->call_ok( copilot_spaces_delete_for_user => username => $missing_user, space_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_spaces_delete_resource_for_org' )
		->call_ok( copilot_spaces_delete_resource_for_org => org => $missing_org, space_number => 1, space_resource_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_spaces_delete_resource_for_user' )
		->call_ok( copilot_spaces_delete_resource_for_user => username => $missing_user, space_number => 1, space_resource_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_spaces_remove_collaborator_for_org' )
		->call_ok( copilot_spaces_remove_collaborator_for_org => org => $missing_org, space_number => 1, actor_type => 'User', actor_identifier => 'octocat' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_spaces_remove_collaborator_for_user' )
		->call_ok( copilot_spaces_remove_collaborator_for_user => username => $missing_user, space_number => 1, actor_type => 'User', actor_identifier => 'octocat' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_spaces_update_collaborator_for_org' )
		->call_ok( copilot_spaces_update_collaborator_for_org => org => $missing_org, space_number => 1, actor_type => 'User', actor_identifier => 'octocat', role => 'reader' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_spaces_update_collaborator_for_user' )
		->call_ok( copilot_spaces_update_collaborator_for_user => username => $missing_user, space_number => 1, actor_type => 'User', actor_identifier => 'octocat', role => 'reader' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_spaces_update_for_org' )
		->call_ok( copilot_spaces_update_for_org => org => $missing_org, space_number => 1, name => 'Ghojo test space' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_spaces_update_for_user' )
		->call_ok( copilot_spaces_update_for_user => username => $missing_user, space_number => 1, name => 'Ghojo test space' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_spaces_update_resource_for_org' )
		->call_ok( copilot_spaces_update_resource_for_org => org => $missing_org, space_number => 1, space_resource_id => 1, metadata => { name => 'notes', text => 'notes' } )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'copilot_spaces_update_resource_for_user' )
		->call_ok( copilot_spaces_update_resource_for_user => username => $missing_user, space_number => 1, space_resource_id => 1, metadata => { name => 'notes', text => 'notes' } )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::CopilotSpaces>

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
