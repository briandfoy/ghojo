#!perl

=encoding utf8

=head1 NAME

issues.t - test Ghojo::Plumbing::Issues

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Issues>,
then read labels and issues from GitHub.

The tests that read contact GitHub. They look in the real test
repository that C<GHOJO_TEST_OWNER> and C<GHOJO_TEST_REPO> name (see
F<t-v2/.env>), using the token from L<Local::TestUtils/api_token>, and
fail if there is no token. They only read; nothing here changes the
repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Issues';
my $owner = $ENV{GHOJO_TEST_OWNER};
my $repo  = $ENV{GHOJO_TEST_REPO};

my %implemented = (
	'issues/add-assignees'                       => 'POST /repos/{owner}/{repo}/issues/{issue_number}/assignees',
	'issues/add-labels'                          => 'POST /repos/{owner}/{repo}/issues/{issue_number}/labels',
	'issues/check-user-can-be-assigned'          => 'GET /repos/{owner}/{repo}/assignees/{assignee}',
	'issues/check-user-can-be-assigned-to-issue' => 'GET /repos/{owner}/{repo}/issues/{issue_number}/assignees/{assignee}',
	'issues/create'                              => 'POST /repos/{owner}/{repo}/issues',
	'issues/create-comment'                      => 'POST /repos/{owner}/{repo}/issues/{issue_number}/comments',
	'issues/create-label'                        => 'POST /repos/{owner}/{repo}/labels',
	'issues/create-milestone'                    => 'POST /repos/{owner}/{repo}/milestones',
	'issues/delete-comment'                      => 'DELETE /repos/{owner}/{repo}/issues/comments/{comment_id}',
	'issues/delete-label'                        => 'DELETE /repos/{owner}/{repo}/labels/{name}',
	'issues/delete-milestone'                    => 'DELETE /repos/{owner}/{repo}/milestones/{milestone_number}',
	'issues/get'                                 => 'GET /repos/{owner}/{repo}/issues/{issue_number}',
	'issues/get-comment'                         => 'GET /repos/{owner}/{repo}/issues/comments/{comment_id}',
	'issues/get-event'                           => 'GET /repos/{owner}/{repo}/issues/events/{event_id}',
	'issues/get-label'                           => 'GET /repos/{owner}/{repo}/labels/{name}',
	'issues/get-milestone'                       => 'GET /repos/{owner}/{repo}/milestones/{milestone_number}',
	'issues/list-assignees'                      => 'GET /repos/{owner}/{repo}/assignees',
	'issues/list-comments'                       => 'GET /repos/{owner}/{repo}/issues/{issue_number}/comments',
	'issues/list-comments-for-repo'              => 'GET /repos/{owner}/{repo}/issues/comments',
	'issues/list-events'                         => 'GET /repos/{owner}/{repo}/issues/{issue_number}/events',
	'issues/list-events-for-repo'                => 'GET /repos/{owner}/{repo}/issues/events',
	'issues/list-events-for-timeline'            => 'GET /repos/{owner}/{repo}/issues/{issue_number}/timeline',
	'issues/list-for-repo'                       => 'GET /repos/{owner}/{repo}/issues',
	'issues/list-labels-for-milestone'           => 'GET /repos/{owner}/{repo}/milestones/{milestone_number}/labels',
	'issues/list-labels-for-repo'                => 'GET /repos/{owner}/{repo}/labels',
	'issues/list-labels-on-issue'                => 'GET /repos/{owner}/{repo}/issues/{issue_number}/labels',
	'issues/list-milestones'                     => 'GET /repos/{owner}/{repo}/milestones',
	'issues/lock'                                => 'PUT /repos/{owner}/{repo}/issues/{issue_number}/lock',
	'issues/pin-comment'                         => 'PUT /repos/{owner}/{repo}/issues/comments/{comment_id}/pin',
	'issues/remove-all-labels'                   => 'DELETE /repos/{owner}/{repo}/issues/{issue_number}/labels',
	'issues/remove-assignees'                    => 'DELETE /repos/{owner}/{repo}/issues/{issue_number}/assignees',
	'issues/remove-label'                        => 'DELETE /repos/{owner}/{repo}/issues/{issue_number}/labels/{name}',
	'issues/set-labels'                          => 'PUT /repos/{owner}/{repo}/issues/{issue_number}/labels',
	'issues/unlock'                              => 'DELETE /repos/{owner}/{repo}/issues/{issue_number}/lock',
	'issues/unpin-comment'                       => 'DELETE /repos/{owner}/{repo}/issues/comments/{comment_id}/pin',
	'issues/update'                              => 'PATCH /repos/{owner}/{repo}/issues/{issue_number}',
	'issues/update-comment'                      => 'PATCH /repos/{owner}/{repo}/issues/comments/{comment_id}',
	'issues/update-label'                        => 'PATCH /repos/{owner}/{repo}/labels/{name}',
	'issues/update-milestone'                    => 'PATCH /repos/{owner}/{repo}/milestones/{milestone_number}',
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

The table has all 66 operations in GitHub's C<issues> category.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 66, 'has 66 operations';
	is scalar( grep { ! m{\Aissues/} } @operations ), 0, 'every one is an issues operation';
	};

=item * implemented

Each of the 39 implemented operations has its method and path, every
key of a full entry, and an C<issues> doc link pinned to the API
version. Each parameter goes in the path, the query, or the body, and
each placeholder in its path is a required path parameter.

=cut

subtest 'implemented' => sub {
	is scalar keys %implemented, 39, 'has 39 implemented operations';

	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $implemented{$id}, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/issues/\S+\?apiVersion=2026-03-10#}, "$id docs";

		my @misplaced = grep { $_->{in} !~ m/\A(?:path|query|body)\z/ } $endpoint->{parameters}->@*;
		is scalar @misplaced, 0, "$id parameters are in path, query, or body";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * labels

The label operations that bmt uses each return a
L<Ghojo::Type::Repository::Label>, or nothing for a delete, with the
statuses and paging that GitHub documents.

=cut

subtest 'labels' => sub {
	my $endpoints = $class->endpoints;

	my $list = $endpoints->{'issues/list-labels-for-repo'};
	is $list->{returns}, 'Ghojo::Type::Repository::Label', 'list returns labels';
	is_deeply $list->{success}, [ 200 ], 'list succeeds with 200';
	ok $list->{pages}, 'list comes in pages';
	ok ! defined $list->{list_key}, 'list is not wrapped';

	my $get = $endpoints->{'issues/get-label'};
	is $get->{returns}, 'Ghojo::Type::Repository::Label', 'get returns a label';
	is_deeply $get->{success}, [ 200 ], 'get succeeds with 200';
	ok ! $get->{pages}, 'get does not page';

	my $create = $endpoints->{'issues/create-label'};
	is $create->{returns}, 'Ghojo::Type::Repository::Label', 'create returns a label';
	is_deeply $create->{success}, [ 201 ], 'create succeeds with 201';
	is_deeply
		[ map { "$_->{in} $_->{name}" } grep { $_->{required} } $create->{parameters}->@* ],
		[ 'path owner', 'path repo', 'body name' ],
		'create requires owner, repo, and name';

	my $update = $endpoints->{'issues/update-label'};
	is $update->{returns}, 'Ghojo::Type::Repository::Label', 'update returns a label';
	is_deeply $update->{success}, [ 200 ], 'update succeeds with 200';
	is_deeply
		[ map { $_->{name} } grep { $_->{in} eq 'body' } $update->{parameters}->@* ],
		[ qw(new_name color description archived) ],
		'update sends new_name, color, description, and archived';

	my $delete = $endpoints->{'issues/delete-label'};
	ok ! defined $delete->{returns}, 'delete returns nothing';
	is_deeply $delete->{success}, [ 204 ], 'delete succeeds with 204';
	};

=item * returns

Each implemented operation returns the type for what it handles: an
issue, a comment, an event, a timeline entry, a label, a milestone, or
a user. A delete, lock, or unlock returns nothing, and a check returns
a boolean.

=cut

subtest 'returns' => sub {
	my %returns = (
		'issues/get'                          => 'Ghojo::Type::Repository::Issue',
		'issues/get-comment'                  => 'Ghojo::Type::Repository::Issue::Comment',
		'issues/get-event'                    => 'Ghojo::Type::Repository::Issue::Event',
		'issues/get-milestone'                => 'Ghojo::Type::Repository::Milestone',
		'issues/list-assignees'               => 'Ghojo::Type::User',
		'issues/list-events-for-timeline'     => 'Ghojo::Type::Repository::Issue::TimelineEvent',
		'issues/check-user-can-be-assigned'   => 'boolean',
		);
	foreach my $id ( sort keys %returns ) {
		is $class->endpoints->{$id}{returns}, $returns{$id}, "$id returns $returns{$id}";
		}

	foreach my $id ( qw(issues/delete-comment issues/delete-milestone issues/lock issues/unlock issues/remove-all-labels issues/unpin-comment) ) {
		ok ! defined $class->endpoints->{$id}{returns}, "$id returns nothing";
		is_deeply $class->endpoints->{$id}{success}, [ 204 ], "$id succeeds with 204";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry
and C<stub>, and it lists each placeholder in its path as a required
path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 27, 'has 27 stubs';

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

Once L<Ghojo::Porcelain::Issues> loads, L<Ghojo> has a method and a
C<_p> twin for every operation, and a stub method returns a failure
with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Issues';
	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( 'issues_list' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * labels live

With the token, Ghojo gets the C<bug> label from the test repository,
which every new repository starts with, and can't get a label that
doesn't exist.

=cut

subtest 'labels live' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'issues_get_label' )
		->call_ok( issues_get_label => owner => $owner, repo => $repo, name => 'bug' )
		->success_isa_ok( 'Ghojo::Type::Repository::Label' )
		->interstitial( sub ( $ghojo, $result ) {
			$result->objects->first->name eq 'bug';
			}, 'got the bug label' )

		->call_ok( issues_get_label => owner => $owner, repo => $repo, name => 'ghojo-no-such-label-' . time )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

=item * issues live

With the token, Ghojo can't get an issue that doesn't exist or a
milestone that doesn't exist.

=cut

subtest 'issues live' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'issues_get' )
		->call_ok( issues_get => owner => $owner, repo => $repo, issue_number => 999_999_999 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'issues_get_milestone' )
		->call_ok( issues_get_milestone => owner => $owner, repo => $repo, milestone_number => 999_999_999 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Issues>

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
