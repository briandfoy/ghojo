#!perl

=encoding utf8

=head1 NAME

agent_automations.t - test Ghojo::Plumbing::AgentAutomations

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::AgentAutomations>, then send the implemented
operations to a repository that doesn't exist.

The tests that contact GitHub change nothing, since the repository
isn't there. They use the token from L<Local::TestUtils/api_token>,
and fail if there is no token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::AgentAutomations';

my $missing_owner      = 'briandfoy';
my $missing_repo       = 'ghojo-no-such-repo';
my $missing_automation = 'ghojo-no-such-automation';
my $missing_tag        = 'ghojo-no-such-tag';

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

my %implemented = (
	'agent-automations/attach-automation-tag'       => 'PUT /agents/repos/{owner}/{repo}/automations/{automation_id}/tags/{tag_id}',
	'agent-automations/create-repo-automation'      => 'POST /agents/repos/{owner}/{repo}/automations',
	'agent-automations/create-repo-automation-tag'  => 'POST /agents/repos/{owner}/{repo}/automation-tags',
	'agent-automations/create-repo-automation-task' => 'POST /agents/repos/{owner}/{repo}/automations/{automation_id}/tasks',
	'agent-automations/delete-repo-automation'      => 'DELETE /agents/repos/{owner}/{repo}/automations/{automation_id}',
	'agent-automations/delete-repo-automation-tag'  => 'DELETE /agents/repos/{owner}/{repo}/automation-tags/{tag_id}',
	'agent-automations/detach-automation-tag'       => 'DELETE /agents/repos/{owner}/{repo}/automations/{automation_id}/tags/{tag_id}',
	'agent-automations/edit-repo-automation'        => 'PATCH /agents/repos/{owner}/{repo}/automations/{automation_id}',
	'agent-automations/update-repo-automation-tag'  => 'PATCH /agents/repos/{owner}/{repo}/automation-tags/{tag_id}',
	);

my %returns = (
	'agent-automations/attach-automation-tag'       => 'Ghojo::Type::Repository::Automation::TagMembership',
	'agent-automations/create-repo-automation'      =>'Ghojo::Type::Repository::Automation',
	'agent-automations/create-repo-automation-tag'  => 'Ghojo::Type::Repository::Automation::Tag',
	'agent-automations/create-repo-automation-task' => 'Ghojo::Type::Repository::Automation::RunResult',
	'agent-automations/delete-repo-automation'      => undef,
	'agent-automations/delete-repo-automation-tag'  => undef,
	'agent-automations/detach-automation-tag'       => 'Ghojo::Type::Repository::Automation::TagMembership',
	'agent-automations/edit-repo-automation'        => 'Ghojo::Type::Repository::Automation',
	'agent-automations/update-repo-automation-tag'  => 'Ghojo::Type::Repository::Automation::Tag',
	);

my %media_types = (
	'agent-automations/attach-automation-tag'       => { 200 => [ 'application/json' ] },
	'agent-automations/create-repo-automation'      =>{ 201 => [ 'application/json' ] },
	'agent-automations/create-repo-automation-tag'  => { 201 => [ 'application/json' ] },
	'agent-automations/create-repo-automation-task' => { 202 => [ 'application/json' ] },
	'agent-automations/delete-repo-automation'      => { 204 => [] },
	'agent-automations/delete-repo-automation-tag'  => { 204 => [] },
	'agent-automations/detach-automation-tag'       => { 200 => [ 'application/json' ] },
	'agent-automations/edit-repo-automation'        => { 200 => [ 'application/json' ] },
	'agent-automations/update-repo-automation-tag'  => { 200 => [ 'application/json' ] },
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

The table has all 19 operations whose C<operationId> starts with
C<agent-automations/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 19, 'has 19 operations';
	is scalar( grep { ! m{\Aagent-automations/} } @operations ), 0, 'every one is an agent-automations operation';
	is scalar( grep { $class->endpoints->{$_}{stub} } @operations ), 10, '10 are stubs';
	};

=item * implemented

The three POST, three DELETE, two PATCH, and one PUT operations are
implemented.
Each has
its method and path, every key of a full entry and no C<stub>, the
type it returns, its media types, and an C<agent-automations> doc link
pinned to the API version. It lists each placeholder in its path as a
required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $implemented{$id}, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key and no stub";
		is $endpoint->{returns}, $returns{$id}, "$id returns";
		is_deeply $endpoint->{media_types}, $media_types{$id}, "$id media types";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/agent-automations/agent-automations\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * stubs

The other operations are stubs. Each has every key of a full entry
and C<stub>, an C<agent-automations> doc link pinned to the API
version, and it lists each placeholder in its path as a required path
parameter.

=cut

subtest 'stubs' => sub {
	foreach my $id ( sort grep { ! exists $implemented{$_} } keys $class->endpoints->%* ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/agent-automations/agent-automations\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * list keys

The four lists that GitHub wraps in an object come in pages and name
the key that holds the list.

=cut

subtest 'list keys' => sub {
	my %list_keys = (
		'agent-automations/list-automation-revisions'  => 'revisions',
		'agent-automations/list-repo-automation-tags'  => 'tags',
		'agent-automations/list-repo-automation-tasks' => 'tasks',
		'agent-automations/list-repo-automations'      => 'automations',
		);

	foreach my $id ( sort keys %list_keys ) {
		my $endpoint = $class->endpoints->{$id};
		ok $endpoint->{pages}, "$id pages";
		is $endpoint->{list_key}, $list_keys{$id}, "$id list_key";
		}
	};

=item * success

Creating an automation or a tag succeeds with a 201. Running an
automation succeeds with a 202, since GitHub runs it later. Deleting
an automation or a tag succeeds with a 204. The other operations
succeed with a 200.

=cut

subtest 'success' => sub {
	my %success = (
		'agent-automations/create-repo-automation'      => [ 201 ],
		'agent-automations/create-repo-automation-tag'  => [ 201 ],
		'agent-automations/create-repo-automation-task' => [ 202 ],
		'agent-automations/delete-repo-automation'      => [ 204 ],
		'agent-automations/delete-repo-automation-tag'  => [ 204 ],
		);

	foreach my $id ( sort keys $class->endpoints->%* ) {
		is_deeply $class->endpoints->{$id}{success}, $success{$id} // [ 200 ], "$id success";
		}
	};

=item * body parameters

The operations that send a body list what goes in it, in GitHub's
order, and which of those GitHub requires.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'agent-automations/attach-automation-tag'       => [ qw(expected_tag_membership_version) ],
		'agent-automations/create-repo-automation'      => [ qw(name triggers prompt model reasoning_effort tools enabled type require_actor_write_permission continuous_history) ],
		'agent-automations/create-repo-automation-tag'  => [ qw(name description idempotency_key) ],
		'agent-automations/create-repo-automation-task' => [ qw(event context) ],
		'agent-automations/edit-repo-automation'        => [ qw(name enabled require_actor_write_permission continuous_history model reasoning_effort triggers prompt tools) ],
		'agent-automations/update-repo-automation-tag'  => [ qw(name description expected_tag_version) ],
		);

	my %required = (
		'agent-automations/attach-automation-tag'       => [ qw(expected_tag_membership_version) ],
		'agent-automations/create-repo-automation'      => [ qw(name prompt) ],
		'agent-automations/create-repo-automation-tag'  => [ qw(name idempotency_key) ],
		'agent-automations/create-repo-automation-task' => [ qw(event) ],
		'agent-automations/update-repo-automation-tag'  => [ qw(expected_tag_version) ],
		);

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id} // [], "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $required{$id} // [], "$id required body parameters";
		}
	};

=item * scopes

The operations on automations need C<repo>. The operations on tags,
revisions, and an automation's tasks name no scope.

=cut

subtest 'scopes' => sub {
	my %repo = map { $_ => true } qw(
		agent-automations/create-repo-automation
		agent-automations/create-repo-automation-task
		agent-automations/delete-repo-automation
		agent-automations/edit-repo-automation
		agent-automations/get-repo-automation
		agent-automations/list-automations
		agent-automations/list-available-repo-automation-tools
		agent-automations/list-available-repo-automation-triggers
		agent-automations/list-repo-automations
		);

	foreach my $id ( sort keys $class->endpoints->%* ) {
		is_deeply $class->endpoints->{$id}{scopes}, $repo{$id} ? [ 'repo' ] : [], "$id scopes";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::AgentAutomations';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( agent_automations_list_repo_automations => owner => 'briandfoy', repo => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing body values

Without a body value GitHub requires, creating an automation or a
tag, running an automation, adding an automation to a tag, or
updating a tag, fails with L<Ghojo::Error::Validation> and sends
nothing.

=cut

subtest 'missing body values' => sub {
	my %where = ( owner => $missing_owner, repo => $missing_repo );

	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( agent_automations_create_repo_automation => %where, prompt => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( agent_automations_create_repo_automation => %where, name => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( agent_automations_create_repo_automation_tag => %where, idempotency_key => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( agent_automations_create_repo_automation_tag => %where, name => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( agent_automations_create_repo_automation_task => %where, automation_id => $missing_automation )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( agent_automations_attach_automation_tag => %where, automation_id => $missing_automation, tag_id => $missing_tag )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( agent_automations_update_repo_automation_tag => %where, tag_id => $missing_tag, name => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, GitHub can't find the repository, so each POST, PUT,
PATCH, and DELETE fails with L<Ghojo::Error::NotFound> and changes
nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	my %where = ( owner => $missing_owner, repo => $missing_repo );

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'agent_automations_create_repo_automation' )
		->call_ok( agent_automations_create_repo_automation => %where, name => 'ghojo', prompt => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agent_automations_create_repo_automation_tag' )
		->call_ok( agent_automations_create_repo_automation_tag => %where, name => 'ghojo', idempotency_key => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agent_automations_create_repo_automation_task' )
		->call_ok( agent_automations_create_repo_automation_task => %where, automation_id => $missing_automation, event => 'manual' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agent_automations_delete_repo_automation' )
		->call_ok( agent_automations_delete_repo_automation => %where, automation_id => $missing_automation )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agent_automations_delete_repo_automation_tag' )
		->call_ok( agent_automations_delete_repo_automation_tag => %where, tag_id => $missing_tag, expected_tag_version => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agent_automations_attach_automation_tag' )
		->call_ok( agent_automations_attach_automation_tag => %where, automation_id => $missing_automation, tag_id => $missing_tag, expected_tag_membership_version => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agent_automations_detach_automation_tag' )
		->call_ok( agent_automations_detach_automation_tag => %where, automation_id => $missing_automation, tag_id => $missing_tag, expected_tag_membership_version => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agent_automations_edit_repo_automation' )
		->call_ok( agent_automations_edit_repo_automation => %where, automation_id => $missing_automation, enabled => false )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agent_automations_update_repo_automation_tag' )
		->call_ok( agent_automations_update_repo_automation_tag => %where, tag_id => $missing_tag, name => 'ghojo', expected_tag_version => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::AgentAutomations>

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
