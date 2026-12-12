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
repository. The tests that send a POST, a PUT or a DELETE send it to
a repository that doesn't exist, so they change nothing either.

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

my $missing_owner = 'briandfoy';
my $missing_repo  = 'ghojo-no-such-repo';

my %implemented = (
	'issues/add-assignees'                       => 'POST /repos/{owner}/{repo}/issues/{issue_number}/assignees',
	'issues/add-blocked-by-dependency'           => 'POST /repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by',
	'issues/add-issue-field-values'              => 'POST /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values',
	'issues/add-labels'                          => 'POST /repos/{owner}/{repo}/issues/{issue_number}/labels',
	'issues/add-relates-to'                      => 'POST /repos/{owner}/{repo}/issues/{issue_number}/relates_to',
	'issues/add-sub-issue'                       => 'POST /repos/{owner}/{repo}/issues/{issue_number}/sub_issues',
	'issues/approve-suggestion'                  => 'POST /repos/{owner}/{repo}/issues/{issue_number}/suggestions/{suggestion_id}/approve',
	'issues/check-user-can-be-assigned'          => 'GET /repos/{owner}/{repo}/assignees/{assignee}',
	'issues/check-user-can-be-assigned-to-issue' => 'GET /repos/{owner}/{repo}/issues/{issue_number}/assignees/{assignee}',
	'issues/create'                              => 'POST /repos/{owner}/{repo}/issues',
	'issues/create-comment'                      => 'POST /repos/{owner}/{repo}/issues/{issue_number}/comments',
	'issues/create-issue-artifact'               => 'POST /repos/{owner}/{repo}/issues/{issue_number}/artifacts',
	'issues/create-label'                        => 'POST /repos/{owner}/{repo}/labels',
	'issues/create-milestone'                    => 'POST /repos/{owner}/{repo}/milestones',
	'issues/delete-comment'                      => 'DELETE /repos/{owner}/{repo}/issues/comments/{comment_id}',
	'issues/delete-issue-artifact'               => 'DELETE /repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}',
	'issues/delete-issue-field-value'            => 'DELETE /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values/{issue_field_id}',
	'issues/delete-label'                        => 'DELETE /repos/{owner}/{repo}/labels/{name}',
	'issues/delete-milestone'                    => 'DELETE /repos/{owner}/{repo}/milestones/{milestone_number}',
	'issues/dismiss-suggestion'                  => 'POST /repos/{owner}/{repo}/issues/{issue_number}/suggestions/{suggestion_id}/dismiss',
	'issues/get'                                 => 'GET /repos/{owner}/{repo}/issues/{issue_number}',
	'issues/get-comment'                         => 'GET /repos/{owner}/{repo}/issues/comments/{comment_id}',
	'issues/get-event'                           => 'GET /repos/{owner}/{repo}/issues/events/{event_id}',
	'issues/get-label'                           => 'GET /repos/{owner}/{repo}/labels/{name}',
	'issues/get-milestone'                       => 'GET /repos/{owner}/{repo}/milestones/{milestone_number}',
	'issues/get-parent'                          => 'GET /repos/{owner}/{repo}/issues/{issue_number}/parent',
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
	'issues/remove-dependency-blocked-by'        => 'DELETE /repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by/{issue_id}',
	'issues/remove-label'                        => 'DELETE /repos/{owner}/{repo}/issues/{issue_number}/labels/{name}',
	'issues/remove-relates-to'                   => 'DELETE /repos/{owner}/{repo}/issues/{issue_number}/relates_to/{issue_id}',
	'issues/remove-sub-issue'                    => 'DELETE /repos/{owner}/{repo}/issues/{issue_number}/sub_issue',
	'issues/reprioritize-sub-issue'              => 'PATCH /repos/{owner}/{repo}/issues/{issue_number}/sub_issues/priority',
	'issues/set-issue-field-values'              => 'PUT /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values',
	'issues/set-labels'                          => 'PUT /repos/{owner}/{repo}/issues/{issue_number}/labels',
	'issues/unlock'                              => 'DELETE /repos/{owner}/{repo}/issues/{issue_number}/lock',
	'issues/unpin-comment'                       => 'DELETE /repos/{owner}/{repo}/issues/comments/{comment_id}/pin',
	'issues/update'                              => 'PATCH /repos/{owner}/{repo}/issues/{issue_number}',
	'issues/update-comment'                      => 'PATCH /repos/{owner}/{repo}/issues/comments/{comment_id}',
	'issues/update-issue-artifact'               => 'PATCH /repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}',
	'issues/update-label'                        => 'PATCH /repos/{owner}/{repo}/labels/{name}',
	'issues/update-milestone'                    => 'PATCH /repos/{owner}/{repo}/milestones/{milestone_number}',
	);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

my %any_of = (
	'issues/update-issue-artifact' => [ [ 'name' ], [ 'body' ] ],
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

The table has all 66 operations in GitHub's C<issues> category.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 66, 'has 66 operations';
	is scalar( grep { ! m{\Aissues/} } @operations ), 0, 'every one is an issues operation';
	};

=item * implemented

Each of the 55 implemented operations has its method and path, every
key of a full entry, and an C<issues> doc link pinned to the API
version. Only updating an issue artifact has C<any_of>, which adds
that key to the entry. Each parameter goes in the path, the query, or
the body, and each placeholder in its path is a required path
parameter.

=cut

subtest 'implemented' => sub {
	is scalar keys %implemented, 55, 'has 55 implemented operations';

	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $implemented{$id}, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, ( $any_of{$id} ? 'any_of' : () ) ], "$id has every key";
		is_deeply $endpoint->{any_of}, $any_of{$id}, "$id any_of";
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
issue, a comment, an event, a timeline entry, a label, a milestone, an
artifact, a field value, a suggestion, or a user. A delete, lock, or
unlock returns nothing, and a check returns a boolean. Adding or
setting field values returns a plain list, not one wrapped in an
object. Getting a sub-issue's parent returns one issue, not in pages,
and succeeds with a 200 or a 301, each with JSON.

=cut

subtest 'returns' => sub {
	my %returns = (
		'issues/add-blocked-by-dependency'    => 'Ghojo::Type::Repository::Issue',
		'issues/add-issue-field-values'       => 'Ghojo::Type::Repository::Issue::FieldValue',
		'issues/add-relates-to'               => 'Ghojo::Type::Repository::Issue',
		'issues/add-sub-issue'                => 'Ghojo::Type::Repository::Issue',
		'issues/approve-suggestion'           => 'Ghojo::Type::Repository::Issue::Suggestion',
		'issues/create-issue-artifact'        => 'Ghojo::Type::Repository::Issue::Artifact',
		'issues/dismiss-suggestion'           => 'Ghojo::Type::Repository::Issue::Suggestion',
		'issues/get'                          => 'Ghojo::Type::Repository::Issue',
		'issues/get-comment'                  => 'Ghojo::Type::Repository::Issue::Comment',
		'issues/get-event'                    => 'Ghojo::Type::Repository::Issue::Event',
		'issues/get-milestone'                => 'Ghojo::Type::Repository::Milestone',
		'issues/get-parent'                   => 'Ghojo::Type::Repository::Issue',
		'issues/list-assignees'               => 'Ghojo::Type::User',
		'issues/list-events-for-timeline'     => 'Ghojo::Type::Repository::Issue::TimelineEvent',
		'issues/remove-dependency-blocked-by' => 'Ghojo::Type::Repository::Issue',
		'issues/remove-relates-to'            => 'Ghojo::Type::Repository::Issue',
		'issues/remove-sub-issue'             => 'Ghojo::Type::Repository::Issue',
		'issues/reprioritize-sub-issue'       => 'Ghojo::Type::Repository::Issue',
		'issues/set-issue-field-values'       => 'Ghojo::Type::Repository::Issue::FieldValue',
		'issues/update-issue-artifact'        => 'Ghojo::Type::Repository::Issue::Artifact',
		'issues/check-user-can-be-assigned'   => 'boolean',
		);
	foreach my $id ( sort keys %returns ) {
		is $class->endpoints->{$id}{returns}, $returns{$id}, "$id returns $returns{$id}";
		}

	foreach my $id ( qw(issues/delete-comment issues/delete-issue-artifact issues/delete-issue-field-value issues/delete-milestone issues/lock issues/unlock issues/remove-all-labels issues/unpin-comment) ) {
		ok ! defined $class->endpoints->{$id}{returns}, "$id returns nothing";
		is $class->endpoints->{$id}{success}[0], 204, "$id succeeds with 204";
		}

	foreach my $id ( qw(issues/add-issue-field-values issues/set-issue-field-values) ) {
		my $field_values = $class->endpoints->{$id};
		ok ! $field_values->{pages}, "$id does not page";
		ok ! defined $field_values->{list_key}, "$id has no list_key";
		}

	my $parent = $class->endpoints->{'issues/get-parent'};
	ok ! $parent->{pages}, 'issues/get-parent does not page';
	ok ! defined $parent->{list_key}, 'issues/get-parent has no list_key';
	is_deeply $parent->{success}, [ 200, 301 ], 'issues/get-parent succeeds with 200 or 301';
	is_deeply
		$parent->{media_types},
		{ 200 => [ 'application/json' ], 301 => [ 'application/json' ] },
		'issues/get-parent media types';
	};

=item * success

Operations that answer with no body succeed with a 204, those that
create or add something with a 201, and the rest with a 200.

=cut

subtest 'success' => sub {
	my %first = (
		'issues/add-assignees'                       => 201,
		'issues/add-blocked-by-dependency'           => 201,
		'issues/add-relates-to'                      => 201,
		'issues/add-sub-issue'                       => 201,
		'issues/check-user-can-be-assigned'          => 204,
		'issues/check-user-can-be-assigned-to-issue' => 204,
		'issues/create'                              => 201,
		'issues/create-comment'                      => 201,
		'issues/create-issue-artifact'               => 201,
		'issues/create-label'                        => 201,
		'issues/create-milestone'                    => 201,
		'issues/delete-comment'                      => 204,
		'issues/delete-issue-artifact'               => 204,
		'issues/delete-issue-field-value'            => 204,
		'issues/delete-label'                        => 204,
		'issues/delete-milestone'                    => 204,
		'issues/lock'                                => 204,
		'issues/remove-all-labels'                   => 204,
		'issues/unlock'                              => 204,
		'issues/unpin-comment'                       => 204,
		);

	foreach my $id ( sort keys %implemented ) {
		my $expected = $first{$id} // 200;
		is $class->endpoints->{$id}{success}[0], $expected, "$id succeeds with $expected";
		}
	};

=item * moved issues

The operations on one issue that GitHub may answer with a 301, when
the issue has moved to another repository, list 301 as a success with
a JSON body.

=cut

subtest 'moved issues' => sub {
	my @ids = qw(
		issues/add-blocked-by-dependency
		issues/add-labels
		issues/add-relates-to
		issues/get
		issues/get-issue-artifact
		issues/get-parent
		issues/list-dependencies-blocked-by
		issues/list-dependencies-blocking
		issues/list-for-repo
		issues/list-issue-field-values-for-issue
		issues/list-labels-on-issue
		issues/remove-all-labels
		issues/remove-dependency-blocked-by
		issues/remove-label
		issues/remove-relates-to
		issues/set-labels
		issues/update
		);

	foreach my $id ( @ids ) {
		my $endpoint = $class->endpoints->{$id};
		ok( ( grep { $_ == 301 } $endpoint->{success}->@* ), "$id succeeds with 301" );
		is_deeply $endpoint->{media_types}{301}, [ 'application/json' ], "$id 301 is JSON";
		}
	};

=item * body parameters

The implemented operations that send a body list what goes in it, and
mark the values GitHub requires.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'issues/add-assignees'             => [ qw(assignees) ],
		'issues/add-blocked-by-dependency' => [ qw(issue_id) ],
		'issues/add-issue-field-values'    => [ qw(issue_field_values) ],
		'issues/add-labels'                => [ qw(labels) ],
		'issues/add-relates-to'            => [ qw(issue_id) ],
		'issues/add-sub-issue'             => [ qw(sub_issue_id replace_parent) ],
		'issues/create'                    => [ qw(title body status milestone labels assignees issue_field_values type parent_issue_id) ],
		'issues/create-comment'            => [ qw(body) ],
		'issues/create-issue-artifact'     => [ qw(type name body) ],
		'issues/create-label'              => [ qw(name color description) ],
		'issues/create-milestone'          => [ qw(title state description due_on) ],
		'issues/lock'                      => [ qw(lock_reason) ],
		'issues/remove-assignees'          => [ qw(assignees) ],
		'issues/remove-sub-issue'          => [ qw(sub_issue_id) ],
		'issues/reprioritize-sub-issue'    => [ qw(sub_issue_id after_id before_id) ],
		'issues/set-issue-field-values'    => [ qw(issue_field_values) ],
		'issues/set-labels'                => [ qw(labels) ],
		'issues/update'                    => [ qw(title body state status state_reason duplicate_issue_id milestone labels assignees issue_field_values type) ],
		'issues/update-comment'            => [ qw(body) ],
		'issues/update-issue-artifact'     => [ qw(name body) ],
		'issues/update-label'              => [ qw(new_name color description archived) ],
		'issues/update-milestone'          => [ qw(title state description due_on) ],
		);

	my %required = (
		'issues/add-blocked-by-dependency' => [ qw(issue_id) ],
		'issues/add-relates-to'            => [ qw(issue_id) ],
		'issues/add-sub-issue'             => [ qw(sub_issue_id) ],
		'issues/create'                    => [ qw(title) ],
		'issues/create-comment'            => [ qw(body) ],
		'issues/create-issue-artifact'     => [ qw(name body) ],
		'issues/create-label'              => [ qw(name) ],
		'issues/create-milestone'          => [ qw(title) ],
		'issues/remove-sub-issue'          => [ qw(sub_issue_id) ],
		'issues/reprioritize-sub-issue'    => [ qw(sub_issue_id) ],
		'issues/update-comment'            => [ qw(body) ],
		);

	foreach my $id ( sort keys %implemented ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id} // [], "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $required{$id} // [], "$id required body parameters";
		}
	};

=item * scopes

GitHub names no scope for any implemented issues operation, so none
lists one.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, [], "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry
and C<stub>, and it lists each placeholder in its path as a required
path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 11, 'has 11 stubs';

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

=item * missing body values

Without a body value GitHub requires, a POST, a PATCH or a DELETE
fails with L<Ghojo::Error::Validation> and sends nothing. So does
updating an issue artifact with neither a C<name> nor a C<body>.

=cut

subtest 'missing body values' => sub {
	my %where = ( owner => $missing_owner, repo => $missing_repo, issue_number => 1 );

	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( issues_add_blocked_by_dependency => %where )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( issues_add_relates_to => %where )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( issues_add_sub_issue => %where, replace_parent => true )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( issues_create_issue_artifact => %where, body => 'Notes' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( issues_create_issue_artifact => %where, name => 'Notes' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( issues_remove_sub_issue => %where )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( issues_reprioritize_sub_issue => %where, after_id => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( issues_update_issue_artifact => %where, artifact_number => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * labels live

With the token, Ghojo gets the C<duplicate> label from the test
repository, which every new repository starts with, and can't get a
label that doesn't exist.

=cut

subtest 'labels live' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'issues_get_label' )
		->call_ok( issues_get_label => owner => $owner, repo => $repo, name => 'duplicate' )
		->success_isa_ok( 'Ghojo::Type::Repository::Label' )
		->interstitial( sub ( $ghojo, $result ) {
			$result->objects->first->name eq 'duplicate';
			}, 'got the duplicate label' )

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

=item * authenticated

With the token, each POST, PUT, PATCH or DELETE sent to a repository
that doesn't exist gets a L<Ghojo::Error::NotFound>, so it reaches
GitHub and changes nothing. Getting the parent of an issue in a
repository that doesn't exist gets a L<Ghojo::Error::NotFound> too.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	my %where = ( owner => $missing_owner, repo => $missing_repo, issue_number => 1 );

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'issues_add_blocked_by_dependency' )
		->call_ok( issues_add_blocked_by_dependency => %where, issue_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'issues_add_issue_field_values' )
		->call_ok( issues_add_issue_field_values => %where, issue_field_values => [ { field_id => 1, value => 'ghojo' } ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'issues_add_relates_to' )
		->call_ok( issues_add_relates_to => %where, issue_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'issues_add_sub_issue' )
		->call_ok( issues_add_sub_issue => %where, sub_issue_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'issues_approve_suggestion' )
		->call_ok( issues_approve_suggestion => %where, suggestion_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'issues_create_issue_artifact' )
		->call_ok( issues_create_issue_artifact => %where, name => 'Ghojo test', body => 'Ghojo test' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'issues_dismiss_suggestion' )
		->call_ok( issues_dismiss_suggestion => %where, suggestion_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'issues_delete_issue_artifact' )
		->call_ok( issues_delete_issue_artifact => %where, artifact_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'issues_delete_issue_field_value' )
		->call_ok( issues_delete_issue_field_value => %where, issue_field_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'issues_remove_dependency_blocked_by' )
		->call_ok( issues_remove_dependency_blocked_by => %where, issue_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'issues_remove_relates_to' )
		->call_ok( issues_remove_relates_to => %where, issue_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'issues_remove_sub_issue' )
		->call_ok( issues_remove_sub_issue => %where, sub_issue_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'issues_reprioritize_sub_issue' )
		->call_ok( issues_reprioritize_sub_issue => %where, sub_issue_id => 1, after_id => 2 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'issues_set_issue_field_values' )
		->call_ok( issues_set_issue_field_values => %where, issue_field_values => [ { field_id => 1, value => 'ghojo' } ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'issues_update_issue_artifact' )
		->call_ok( issues_update_issue_artifact => %where, artifact_number => 1, name => 'Ghojo test' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'issues_get_parent' )
		->call_ok( issues_get_parent => %where )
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
