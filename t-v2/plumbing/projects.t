#!perl

=encoding utf8

=head1 NAME

projects.t - test Ghojo::Plumbing::Projects

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::Projects>, check that Ghojo refuses calls that
leave out what an operation needs, then ask GitHub to add things to
projects of an organization and users that don't exist.

The tests that ask GitHub change nothing, since their targets don't
exist. They use the token from L<Local::TestUtils/api_token>, and fail
if there is no token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Projects';

my $missing_org     = 'ghojo-no-such-org';
my $missing_user    = 'ghojo-no-such-user';
my $missing_user_id = '999999999999';

my %implemented = (
	'projects/add-field-for-org'                        => [ 'POST /orgs/{org}/projectsV2/{project_number}/fields',      'Ghojo::Type::Project::Field' ],
	'projects/add-field-for-user'                       => [ 'POST /users/{username}/projectsV2/{project_number}/fields', 'Ghojo::Type::Project::Field' ],
	'projects/add-item-for-org'                         => [ 'POST /orgs/{org}/projectsV2/{project_number}/items',       'Ghojo::Type::Project::Item' ],
	'projects/add-item-for-user'                        => [ 'POST /users/{username}/projectsV2/{project_number}/items', 'Ghojo::Type::Project::Item' ],
	'projects/create-draft-item-for-authenticated-user' => [ 'POST /user/{user_id}/projectsV2/{project_number}/drafts',  'Ghojo::Type::Project::Item' ],
	'projects/create-draft-item-for-org'                => [ 'POST /orgs/{org}/projectsV2/{project_number}/drafts',      'Ghojo::Type::Project::Item' ],
	'projects/create-view-for-org'                      => [ 'POST /orgs/{org}/projectsV2/{project_number}/views',       'Ghojo::Type::Project::View' ],
	'projects/create-view-for-user'                     => [ 'POST /users/{user_id}/projectsV2/{project_number}/views',  'Ghojo::Type::Project::View' ],
	'projects/delete-item-for-org'                      => [ 'DELETE /orgs/{org}/projectsV2/{project_number}/items/{item_id}',       undef ],
	'projects/delete-item-for-user'                     => [ 'DELETE /users/{username}/projectsV2/{project_number}/items/{item_id}', undef ],
	'projects/update-item-for-org'                      => [ 'PATCH /orgs/{org}/projectsV2/{project_number}/items/{item_id}',        'Ghojo::Type::Project::Item' ],
	'projects/update-item-for-user'                     => [ 'PATCH /users/{username}/projectsV2/{project_number}/items/{item_id}',  'Ghojo::Type::Project::Item' ],
	);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

my %one_of = (
	'projects/add-field-for-org' => [ [ 'issue_field_id' ], [ 'name', 'data_type' ] ],
	'projects/add-item-for-org'  => [ [ 'id' ], [ 'owner', 'repo', 'number' ] ],
	'projects/add-item-for-user' => [ [ 'id' ], [ 'owner', 'repo', 'number' ] ],
	);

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

The table has all 26 operations whose C<operationId> starts with
C<projects/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 26, 'has 26 operations';
	is scalar( grep { ! m{\Aprojects/} } @operations ), 0, 'every one is a projects operation';
	};

=item * implemented

Each of the twelve implemented operations has its method and path,
every key of a full entry, the type it returns (if any), and a
C<projects> doc link pinned to the API version. It lists each
placeholder in its path as a required path parameter, in placeholder
order, and every parameter goes in the path or the body. Only adding
an organization field and adding an item have C<one_of>, which adds
that key to the entry.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		my( $method_path, $returns ) = $implemented{$id}->@*;

		is "$endpoint->{method} $endpoint->{path}", $method_path, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, ( $one_of{$id} ? 'one_of' : () ) ], "$id has every key";
		is_deeply $endpoint->{one_of}, $one_of{$id}, "$id one_of";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/projects/\w+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		is scalar( grep { $_->{in} ne 'path' and $_->{in} ne 'body' } $endpoint->{parameters}->@* ), 0,
			"$id parameters go in the path or the body";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a C<projects> doc link pinned to the API version, and it
lists each placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 14, 'has 14 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/projects/\w+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * cursor paging

The eight lists come in pages that GitHub doesn't wrap, and they page
with the C<before> and C<after> cursors instead of C<page>.

=cut

subtest 'cursor paging' => sub {
	my @lists = qw(
		projects/list-fields-for-org
		projects/list-fields-for-user
		projects/list-for-org
		projects/list-for-user
		projects/list-items-for-org
		projects/list-items-for-user
		projects/list-view-items-for-org
		projects/list-view-items-for-user
		);

	is_deeply
		[ sort grep { $class->endpoints->{$_}{pages} } keys $class->endpoints->%* ],
		\@lists,
		'only the lists page';

	foreach my $id ( @lists ) {
		my $endpoint = $class->endpoints->{$id};
		is $endpoint->{list_key}, undef, "$id list_key";

		my %query = map { $_->{name} => 1 } grep { $_->{in} eq 'query' } $endpoint->{parameters}->@*;
		ok $query{before}, "$id takes before";
		ok $query{after}, "$id takes after";
		ok ! $query{page}, "$id does not take page";
		}
	};

=item * success

Each implemented operation that adds something succeeds with a 201
that holds JSON, or a 304 with no body. Deleting an item succeeds with
a 204 and no body. Updating an item succeeds with a 200 that holds
JSON.

=cut

subtest 'success' => sub {
	my %deletes = map { $_ => 1 } qw(projects/delete-item-for-org projects/delete-item-for-user);
	my %updates = map { $_ => 1 } qw(projects/update-item-for-org projects/update-item-for-user);

	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		if( $deletes{$id} ) {
			is_deeply $endpoint->{success}, [ 204 ], "$id succeeds with 204";
			is_deeply $endpoint->{media_types}, { 204 => [] }, "$id media types";
			}
		elsif( $updates{$id} ) {
			is_deeply $endpoint->{success}, [ 200 ], "$id succeeds with 200";
			is_deeply $endpoint->{media_types}, { 200 => [ 'application/json' ] }, "$id media types";
			}
		else {
			is_deeply $endpoint->{success}, [ 201, 304 ], "$id succeeds with 201 or 304";
			is_deeply $endpoint->{media_types}, { 201 => [ 'application/json' ], 304 => [] }, "$id media types";
			}
		}
	};

=item * body parameters

Each implemented operation lists what goes in its body, and requires
the values GitHub requires. Deleting an item sends no body.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'projects/add-field-for-org'                        => [ qw(issue_field_id name data_type single_select_options iteration_configuration) ],
		'projects/add-field-for-user'                       => [ qw(name data_type single_select_options iteration_configuration) ],
		'projects/add-item-for-org'                         => [ qw(type id owner repo number) ],
		'projects/add-item-for-user'                        => [ qw(type id owner repo number) ],
		'projects/create-draft-item-for-authenticated-user' => [ qw(title body) ],
		'projects/create-draft-item-for-org'                => [ qw(title body) ],
		'projects/create-view-for-org'                      => [ qw(name layout filter visible_fields sort_by group_by vertical_group_by) ],
		'projects/create-view-for-user'                     => [ qw(name layout filter visible_fields sort_by group_by vertical_group_by) ],
		'projects/delete-item-for-org'                      => [],
		'projects/delete-item-for-user'                     => [],
		'projects/update-item-for-org'                      => [ qw(fields) ],
		'projects/update-item-for-user'                     => [ qw(fields) ],
		);

	my %required = (
		'projects/add-field-for-org'                        => [],
		'projects/add-field-for-user'                       => [ qw(name data_type) ],
		'projects/add-item-for-org'                         => [ qw(type) ],
		'projects/add-item-for-user'                        => [ qw(type) ],
		'projects/create-draft-item-for-authenticated-user' => [ qw(title) ],
		'projects/create-draft-item-for-org'                => [ qw(title) ],
		'projects/create-view-for-org'                      => [ qw(name layout) ],
		'projects/create-view-for-user'                     => [ qw(name layout) ],
		'projects/delete-item-for-org'                      => [],
		'projects/delete-item-for-user'                     => [],
		'projects/update-item-for-org'                      => [ qw(fields) ],
		'projects/update-item-for-user'                     => [ qw(fields) ],
		);

	foreach my $id ( sort keys %implemented ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id}, "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $required{$id}, "$id required body parameters";
		}
	};

=item * scopes

GitHub names no scope for any project operation, so none lists one.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys $class->endpoints->%* ) {
		is_deeply $class->endpoints->{$id}{scopes}, [], "$id scopes";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Projects';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( projects_list_items_for_org => org => 'octo-org', project_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * validation

Without sending anything, Ghojo refuses a call to an implemented
operation that leaves out a required body value, or that gives none
or more than one of the sets in its C<one_of>.

=cut

subtest 'validation' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( projects_add_field_for_org => org => $missing_org, project_number => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation', 'add-field-for-org with no set' )
		->call_ok( projects_add_field_for_org => org => $missing_org, project_number => 1, issue_field_id => 1, name => 'Notes', data_type => 'text' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'add-field-for-org with two sets' )

		->call_ok( projects_add_field_for_user => username => $missing_user, project_number => 1, name => 'Notes' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'add-field-for-user without data_type' )

		->call_ok( projects_add_item_for_org => org => $missing_org, project_number => 1, id => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation', 'add-item-for-org without type' )
		->call_ok( projects_add_item_for_org => org => $missing_org, project_number => 1, type => 'Issue' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'add-item-for-org with no set' )
		->call_ok( projects_add_item_for_org => org => $missing_org, project_number => 1, type => 'Issue', id => 1, owner => 'octocat', repo => 'hello-world', number => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation', 'add-item-for-org with two sets' )

		->call_ok( projects_add_item_for_user => username => $missing_user, project_number => 1, id => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation', 'add-item-for-user without type' )
		->call_ok( projects_add_item_for_user => username => $missing_user, project_number => 1, type => 'Issue' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'add-item-for-user with no set' )
		->call_ok( projects_add_item_for_user => username => $missing_user, project_number => 1, type => 'Issue', id => 1, owner => 'octocat', repo => 'hello-world', number => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation', 'add-item-for-user with two sets' )

		->call_ok( projects_create_draft_item_for_authenticated_user => user_id => $missing_user_id, project_number => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation', 'create-draft-item-for-authenticated-user without title' )

		->call_ok( projects_create_draft_item_for_org => org => $missing_org, project_number => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation', 'create-draft-item-for-org without title' )

		->call_ok( projects_create_view_for_org => org => $missing_org, project_number => 1, name => 'Board' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'create-view-for-org without layout' )

		->call_ok( projects_create_view_for_user => user_id => $missing_user_id, project_number => 1, name => 'Board' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'create-view-for-user without layout' )

		->call_ok( projects_update_item_for_org => org => $missing_org, project_number => 1, item_id => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation', 'update-item-for-org without fields' )

		->call_ok( projects_update_item_for_user => username => $missing_user, project_number => 1, item_id => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation', 'update-item-for-user without fields' );
	};

=item * authenticated

With the token, Ghojo can't add a field, an item, a draft issue or a
view to a project of an organization or a user that doesn't exist, or
update or delete an item in one.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'projects_add_field_for_org' )
		->call_ok( projects_add_field_for_org => org => $missing_org, project_number => 1, name => 'Notes', data_type => 'text' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'projects_add_field_for_user' )
		->call_ok( projects_add_field_for_user => username => $missing_user, project_number => 1, name => 'Notes', data_type => 'text' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'projects_add_item_for_org' )
		->call_ok( projects_add_item_for_org => org => $missing_org, project_number => 1, type => 'Issue', id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'projects_add_item_for_user' )
		->call_ok( projects_add_item_for_user => username => $missing_user, project_number => 1, type => 'Issue', id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'projects_create_draft_item_for_authenticated_user' )
		->call_ok( projects_create_draft_item_for_authenticated_user => user_id => $missing_user_id, project_number => 1, title => 'Draft' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'projects_create_draft_item_for_org' )
		->call_ok( projects_create_draft_item_for_org => org => $missing_org, project_number => 1, title => 'Draft' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'projects_create_view_for_org' )
		->call_ok( projects_create_view_for_org => org => $missing_org, project_number => 1, name => 'Board', layout => 'board' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'projects_create_view_for_user' )
		->call_ok( projects_create_view_for_user => user_id => $missing_user_id, project_number => 1, name => 'Board', layout => 'board' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'projects_delete_item_for_org' )
		->call_ok( projects_delete_item_for_org => org => $missing_org, project_number => 1, item_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'projects_delete_item_for_user' )
		->call_ok( projects_delete_item_for_user => username => $missing_user, project_number => 1, item_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'projects_update_item_for_org' )
		->call_ok( projects_update_item_for_org => org => $missing_org, project_number => 1, item_id => 1, fields => [ { id => 1, value => 'Notes' } ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'projects_update_item_for_user' )
		->call_ok( projects_update_item_for_user => username => $missing_user, project_number => 1, item_id => 1, fields => [ { id => 1, value => 'Notes' } ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Projects>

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
