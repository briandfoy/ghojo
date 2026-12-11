#!perl

=encoding utf8

=head1 NAME

reactions.t - test Ghojo::Plumbing::Reactions

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Reactions>,
then send each create and delete operation to a repository that
doesn't exist.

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

my $class = 'Ghojo::Plumbing::Reactions';

my $missing_owner = 'briandfoy';
my $missing_repo  = 'ghojo-no-such-repo';

my %creates = (
	'reactions/create-for-commit-comment'              => 'POST /repos/{owner}/{repo}/comments/{comment_id}/reactions',
	'reactions/create-for-issue'                       => 'POST /repos/{owner}/{repo}/issues/{issue_number}/reactions',
	'reactions/create-for-issue-comment'               => 'POST /repos/{owner}/{repo}/issues/comments/{comment_id}/reactions',
	'reactions/create-for-pull-request-review-comment' => 'POST /repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions',
	'reactions/create-for-release'                     => 'POST /repos/{owner}/{repo}/releases/{release_id}/reactions',
	);

my %deletes = (
	'reactions/delete-for-commit-comment'       => 'DELETE /repos/{owner}/{repo}/comments/{comment_id}/reactions/{reaction_id}',
	'reactions/delete-for-issue'                => 'DELETE /repos/{owner}/{repo}/issues/{issue_number}/reactions/{reaction_id}',
	'reactions/delete-for-issue-comment'        => 'DELETE /repos/{owner}/{repo}/issues/comments/{comment_id}/reactions/{reaction_id}',
	'reactions/delete-for-pull-request-comment' => 'DELETE /repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions/{reaction_id}',
	'reactions/delete-for-release'              => 'DELETE /repos/{owner}/{repo}/releases/{release_id}/reactions/{reaction_id}',
	);

my %implemented = ( %creates, %deletes );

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

The table has all 15 operations whose C<operationId> starts with
C<reactions/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 15, 'has 15 operations';
	is scalar( grep { ! m{\Areactions/} } @operations ), 0, 'every one is a reactions operation';
	};

=item * implemented

The five create operations and the five delete operations are
implemented. Each has its method and path, every key of a full entry
and no C<stub>, and a C<reactions> doc link pinned to the API version,
and lists each placeholder in its path as a required path parameter.
A create returns a L<Ghojo::Type::Reaction>, and a delete returns
nothing.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $implemented{$id}, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		ok ! $endpoint->{stub}, "$id isn't a stub";
		is $endpoint->{returns}, exists $creates{$id} ? 'Ghojo::Type::Reaction' : undef, "$id returns";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/reactions/reactions\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * stubs

The other 5 operations are stubs. Each has every key of a full entry
and C<stub>, a C<reactions> doc link pinned to the API version, and it
lists each placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 5, 'has 5 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/reactions/reactions\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Each create operation answers 200 for a reaction the token user had
already added and 201 for a new one, so both are a success, and each
is JSON. Each delete operation answers 204 with no body.

=cut

subtest 'success' => sub {
	foreach my $id ( sort keys %creates ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply $endpoint->{success}, [ 200, 201 ], "$id success statuses";
		is_deeply
			$endpoint->{media_types},
			{ 200 => [ 'application/json' ], 201 => [ 'application/json' ] },
			"$id media types";
		}

	foreach my $id ( sort keys %deletes ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply $endpoint->{success}, [ 204 ], "$id success statuses";
		is_deeply $endpoint->{media_types}, { 204 => [] }, "$id media types";
		}
	};

=item * body parameters

Each create operation sends only the required C<content>. No other
operation sends a body.

=cut

subtest 'body parameters' => sub {
	foreach my $id ( sort keys $class->endpoints->%* ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], exists $creates{$id} ? [ 'content' ] : [], "$id body parameters";
		ok $body[0]{required}, "$id requires content" if exists $creates{$id};
		}
	};

=item * scopes

GitHub names no scope for any reactions operation, so none lists one.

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
	require_ok 'Ghojo::Porcelain::Reactions';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( reactions_list_for_issue => owner => 'briandfoy', repo => 'ghojo', issue_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing body values

Without the C<content> GitHub requires, a create operation fails with
L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing body values' => sub {
	my %where = ( owner => $missing_owner, repo => $missing_repo );

	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( reactions_create_for_commit_comment => %where, comment_id => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( reactions_create_for_issue => %where, issue_number => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( reactions_create_for_issue_comment => %where, comment_id => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( reactions_create_for_pull_request_review_comment => %where, comment_id => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( reactions_create_for_release => %where, release_id => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, each create and delete operation sent to a repository
that doesn't exist gets a L<Ghojo::Error::NotFound>, so it reaches
GitHub and changes nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	my %repo  = ( owner => $missing_owner, repo => $missing_repo );
	my %where = ( %repo, content => 'heart' );

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'reactions_create_for_commit_comment' )
		->call_ok( reactions_create_for_commit_comment => %where, comment_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'reactions_create_for_issue' )
		->call_ok( reactions_create_for_issue => %where, issue_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'reactions_create_for_issue_comment' )
		->call_ok( reactions_create_for_issue_comment => %where, comment_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'reactions_create_for_pull_request_review_comment' )
		->call_ok( reactions_create_for_pull_request_review_comment => %where, comment_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'reactions_create_for_release' )
		->call_ok( reactions_create_for_release => %where, release_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'reactions_delete_for_commit_comment' )
		->call_ok( reactions_delete_for_commit_comment => %repo, comment_id => 1, reaction_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'reactions_delete_for_issue' )
		->call_ok( reactions_delete_for_issue => %repo, issue_number => 1, reaction_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'reactions_delete_for_issue_comment' )
		->call_ok( reactions_delete_for_issue_comment => %repo, comment_id => 1, reaction_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'reactions_delete_for_pull_request_comment' )
		->call_ok( reactions_delete_for_pull_request_comment => %repo, comment_id => 1, reaction_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'reactions_delete_for_release' )
		->call_ok( reactions_delete_for_release => %repo, release_id => 1, reaction_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Reactions>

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
