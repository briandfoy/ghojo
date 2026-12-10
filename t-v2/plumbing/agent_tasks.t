#!perl

=encoding utf8

=head1 NAME

agent_tasks.t - test Ghojo::Plumbing::AgentTasks

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::AgentTasks>, then send the implemented operation to
a repository that doesn't exist.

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

my $class = 'Ghojo::Plumbing::AgentTasks';

my $owner        = 'briandfoy';
my $missing_repo = 'ghojo-no-such-repo';

my %implemented = (
	'agent-tasks/create-task-in-repo' => [ 'POST /agents/repos/{owner}/{repo}/tasks', 'Ghojo::Type::Repository::AgentTask' ],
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

The table has all 5 operations whose C<operationId> starts with
C<agent-tasks/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 5, 'has 5 operations';
	is scalar( grep { ! m{\Aagent-tasks/} } @operations ), 0, 'every one is an agent-tasks operation';
	};

=item * implemented

The implemented operation has its method and path, every key of a full
entry, what it returns, and an C<agent-tasks> doc link pinned to the
API version. It doesn't come in pages, and it lists each placeholder in
its path as a required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/agent-tasks/agent-tasks\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Starting a task succeeds with a 201.

=cut

subtest 'success' => sub {
	is_deeply $class->endpoints->{'agent-tasks/create-task-in-repo'}{success}, [ 201 ], 'agent-tasks/create-task-in-repo success statuses';
	};

=item * body parameters

Starting a task requires C<prompt> in the body, and can send
C<model>, C<custom_agent>, C<create_pull_request>, C<base_ref> and
C<head_ref>.

=cut

subtest 'body parameters' => sub {
	my @body = grep { $_->{in} eq 'body' } $class->endpoints->{'agent-tasks/create-task-in-repo'}{parameters}->@*;
	is_deeply [ map { $_->{name} } @body ], [ qw(prompt model custom_agent create_pull_request base_ref head_ref) ], 'agent-tasks/create-task-in-repo body parameters';
	is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], [ qw(prompt) ], 'agent-tasks/create-task-in-repo required body parameters';
	};

=item * scopes

GitHub names no scope for the implemented operation.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, [], "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, an C<agent-tasks> doc link pinned to the API version, and it
lists each placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 4, 'has 4 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/agent-tasks/agent-tasks\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * list keys

The two lists that GitHub wraps in an object come in pages and name
the key that holds the list.

=cut

subtest 'list keys' => sub {
	my %list_keys = (
		'agent-tasks/list-tasks'          => 'tasks',
		'agent-tasks/list-tasks-for-repo' => 'tasks',
		);

	foreach my $id ( sort keys %list_keys ) {
		my $endpoint = $class->endpoints->{$id};
		ok $endpoint->{pages}, "$id pages";
		is $endpoint->{list_key}, $list_keys{$id}, "$id list_key";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::AgentTasks';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( agent_tasks_list_tasks_for_repo => owner => 'briandfoy', repo => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing values

Starting a task without C<prompt> returns a
L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing values' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( agent_tasks_create_task_in_repo => owner => $owner, repo => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, starting a task in a repository that doesn't exist
gets a 404, and changes nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok
		->can_call_ok( 'agent_tasks_create_task_in_repo' )
		->call_ok( agent_tasks_create_task_in_repo => owner => $owner, repo => $missing_repo, prompt => 'Do nothing' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::AgentTasks>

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
