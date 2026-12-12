#!perl

=encoding utf8

=head1 NAME

pulls.t - test Ghojo::Plumbing::Pulls

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Pulls>, then
get a pull request from GitHub.

The tests that fetch contact GitHub. They read a pull request in the
public C<octocat/Hello-World> repository, or send a request to a
repository that doesn't exist, and change nothing. The
authenticated ones use the token from L<Local::TestUtils/api_token>,
and fail if there is no token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Pulls';

my $pull_type    = 'Ghojo::Type::Repository::PullRequest';
my $review_type  = 'Ghojo::Type::Repository::PullRequest::Review';
my $comment_type = 'Ghojo::Type::Repository::PullRequest::ReviewComment';

my $pulls   = '/repos/{owner}/{repo}/pulls';
my $pull    = "$pulls/{pull_number}";
my $review  = "$pull/reviews/{review_id}";
my $comment = "$pulls/comments/{comment_id}";

my $merge_type   = 'Ghojo::Type::Repository::PullRequest::MergeResult';
my $async_type   = 'Ghojo::Type::Repository::PullRequest::MergeAsyncResult';
my $branch_type  = 'Ghojo::Type::Repository::PullRequest::UpdateBranchResult';
my $commit       = 'Ghojo::Type::Repository::Commit';
my $file         = 'Ghojo::Type::Repository::Commit::File';
my $copilot_type = 'Ghojo::Type::Repository::PullRequest::CopilotCodeReviewRequest';
my $request_type = 'Ghojo::Type::Repository::PullRequest::ReviewRequest';

my $owner        = 'briandfoy';
my $missing_repo = 'ghojo-no-such-repo';

my %implemented = (
	'pulls/check-if-merged'                 => [ "GET $pull/merge",                          'boolean',     204 ],
	'pulls/create'                          => [ "POST $pulls",                              $pull_type,    201 ],
	'pulls/create-reply-for-review-comment' => [ "POST $pull/comments/{comment_id}/replies", $comment_type, 201 ],
	'pulls/create-review'                   => [ "POST $pull/reviews",                       $review_type,  200 ],
	'pulls/create-review-comment'           => [ "POST $pull/comments",                      $comment_type, 201 ],
	'pulls/delete-pending-review'           => [ "DELETE $review",                           $review_type,  200 ],
	'pulls/delete-review-comment'           => [ "DELETE $comment",                          undef,         204 ],
	'pulls/dismiss-review'                  => [ "PUT $review/dismissals",                   $review_type,  200 ],
	'pulls/get'                             => [ "GET $pull",                                $pull_type,    200 ],
	'pulls/get-merge-async-result'          => [ "GET $pull/merge-async/{uuid}",             $async_type,   200 ],
	'pulls/get-review'                      => [ "GET $review",                              $review_type,  200 ],
	'pulls/get-review-comment'              => [ "GET $comment",                             $comment_type, 200 ],
	'pulls/list'                            => [ "GET $pulls",                               $pull_type,    200 ],
	'pulls/list-comments-for-review'        => [ "GET $review/comments",                     $comment_type, 200 ],
	'pulls/list-commits'                    => [ "GET $pull/commits",                        $commit,       200 ],
	'pulls/list-files'                      => [ "GET $pull/files",                          $file,         200 ],
	'pulls/list-requested-reviewers'        => [ "GET $pull/requested_reviewers",            $request_type, 200 ],
	'pulls/list-review-comments'            => [ "GET $pull/comments",                       $comment_type, 200 ],
	'pulls/list-review-comments-for-repo'   => [ "GET $pulls/comments",                      $comment_type, 200 ],
	'pulls/list-reviews'                    => [ "GET $pull/reviews",                        $review_type,  200 ],
	'pulls/merge'                           => [ "PUT $pull/merge",                          $merge_type,   200 ],
	'pulls/merge-async'                     => [ "PUT $pull/merge-async",                    $async_type,   202 ],
	'pulls/remove-requested-reviewers'      => [ "DELETE $pull/requested_reviewers",         $pull_type,    200 ],
	'pulls/request-copilot-code-review'     => [ "POST $pull/copilot-code-review",           $copilot_type, 201 ],
	'pulls/request-reviewers'              => [ "POST $pull/requested_reviewers",           $pull_type,    201 ],
	'pulls/rerequest-reviewers'             => [ "POST $pull/requested_reviewers/rerequest", $pull_type,    201 ],
	'pulls/submit-review'                   => [ "POST $review/events",                      $review_type,  200 ],
	'pulls/update'                          => [ "PATCH $pull",                              $pull_type,    200 ],
	'pulls/update-branch'                   => [ "PUT $pull/update-branch",                  $branch_type,  202 ],
	'pulls/update-review'                   => [ "PUT $review",                              $review_type,  200 ],
	'pulls/update-review-comment'           => [ "PATCH $comment",                           $comment_type, 200 ],
	);

my @paged = qw(
	pulls/list
	pulls/list-comments-for-review
	pulls/list-commits
	pulls/list-files
	pulls/list-review-comments
	pulls/list-review-comments-for-repo
	pulls/list-reviews
	);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

my %any_of = (
	'pulls/request-reviewers'   => [ [ 'reviewers' ], [ 'team_reviewers' ] ],
	'pulls/rerequest-reviewers' => [ [ 'reviewers' ], [ 'team_reviewers' ] ],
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

The table has all 31 operations in GitHub's C<pulls> category, and none
is a stub.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 31, 'has 31 operations';
	is scalar( grep { ! m{\Apulls/} } @operations ), 0, 'every one is a pulls operation';
	is scalar( grep { $class->endpoints->{$_}{stub} } @operations ), 0, 'none is a stub';
	};

=item * implemented

Each of the 31 implemented operations has its method and path, every
key of a full entry, what it returns, a success status, and a C<pulls>
doc link pinned to the API version. It lists each placeholder in its
path as a required path parameter. Only requesting and rerequesting
reviewers have C<any_of>, which adds that key to the entry.

=cut

subtest 'implemented' => sub {
	is scalar keys %implemented, 31, 'has 31 implemented operations';

	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		my( $route, $returns, $status ) = $implemented{$id}->@*;

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, ( $any_of{$id} ? 'any_of' : () ) ], "$id has every key";
		is_deeply $endpoint->{any_of}, $any_of{$id}, "$id any_of";
		is $endpoint->{returns}, $returns, "$id returns";
		ok scalar( grep { $_ == $status } $endpoint->{success}->@* ), "$id succeeds with $status";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/pulls/\S+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * parameters

Every parameter goes in the path, the query, or the body, and has one
of the types GitHub uses.

=cut

subtest 'parameters' => sub {
	my %in   = map { $_ => 1 } qw(body path query);
	my %type = map { $_ => 1 } qw(array boolean integer string);

	foreach my $id ( sort keys %implemented ) {
		foreach my $parameter ( $class->endpoints->{$id}{parameters}->@* ) {
			ok $in{ $parameter->{in} },     "$id $parameter->{name} goes in $parameter->{in}";
			ok $type{ $parameter->{type} }, "$id $parameter->{name} is a $parameter->{type}";
			}
		}

	my %create = map { $_->{name} => $_ } $class->endpoints->{'pulls/create'}{parameters}->@*;
	ok $create{head}{required},     'pulls/create requires head';
	ok $create{base}{required},     'pulls/create requires base';
	ok ! $create{title}{required},  'pulls/create does not require title';
	is $create{draft}{in}, 'body',  'pulls/create sends draft in the body';
	is $create{draft}{type}, 'boolean', 'pulls/create draft is a boolean';
	};

=item * paged lists

The seven list operations come in pages, aren't wrapped in an object,
and take C<per_page> and C<page> in the query. No other operation comes
in pages.

=cut

subtest 'paged lists' => sub {
	my %paged = map { $_ => 1 } @paged;

	foreach my $id ( @paged ) {
		my $endpoint = $class->endpoints->{$id};
		ok $endpoint->{pages}, "$id comes in pages";
		ok ! defined $endpoint->{list_key}, "$id has no list_key";
		my %query = map { $_->{name} => 1 } grep { $_->{in} eq 'query' } $endpoint->{parameters}->@*;
		ok $query{per_page} && $query{page}, "$id takes per_page and page";
		}

	foreach my $id ( sort grep { ! $paged{$_} } keys %implemented ) {
		ok ! $class->endpoints->{$id}{pages}, "$id does not come in pages";
		}
	};

=item * check-if-merged

C<pulls/check-if-merged> answers yes or no: it returns C<boolean>, and
both 204 (merged) and 404 (not merged) are answers.

=cut

subtest 'check-if-merged' => sub {
	my $endpoint = $class->endpoints->{'pulls/check-if-merged'};
	is $endpoint->{returns}, 'boolean', 'returns boolean';
	is_deeply $endpoint->{success}, [ 204, 404 ], 'succeeds with 204 or 404';
	is_deeply $endpoint->{media_types}, { 204 => [], 404 => [] }, 'has no media types';
	};

=item * media types

C<pulls/get> can send JSON, a diff, or a patch.

=cut

subtest 'media types' => sub {
	is_deeply
		$class->endpoints->{'pulls/get'}{media_types},
		{
			200 => [ 'application/json', 'application/vnd.github.diff', 'application/vnd.github.patch' ],
			304 => [],
			},
		'pulls/get media types';
	};

=item * success

Requesting a Copilot code review succeeds only with a 201 and a JSON
body. An asynchronous merge succeeds with a 200 when the pull request
is already merged or queued, or a 202 when the merge happens later,
each with a JSON body. Updating a pull request branch succeeds only
with a 202 and a JSON body. Getting the result of an asynchronous
merge and getting the requested reviewers each succeed only with a 200
and a JSON body, and neither is wrapped in an object.

=cut

subtest 'success' => sub {
	my %success = (
		'pulls/get-merge-async-result'      => [ 200 ],
		'pulls/list-requested-reviewers'    => [ 200 ],
		'pulls/merge-async'                 => [ 200, 202 ],
		'pulls/request-copilot-code-review' => [ 201 ],
		'pulls/update-branch'               => [ 202 ],
		);

	my %media_types = (
		'pulls/get-merge-async-result'      => { 200 => [ 'application/json' ] },
		'pulls/list-requested-reviewers'    => { 200 => [ 'application/json' ] },
		'pulls/merge-async'                 => { 200 => [ 'application/json' ], 202 => [ 'application/json' ] },
		'pulls/request-copilot-code-review' => { 201 => [ 'application/json' ] },
		'pulls/update-branch'               => { 202 => [ 'application/json' ] },
		);

	foreach my $id ( qw(pulls/get-merge-async-result pulls/list-requested-reviewers) ) {
		ok ! defined $class->endpoints->{$id}{list_key}, "$id has no list_key";
		}

	foreach my $id ( sort keys %success ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply $endpoint->{success}, $success{$id}, "$id success statuses";
		is_deeply $endpoint->{media_types}, $media_types{$id}, "$id media types";
		}
	};

=item * body parameters

Requesting a Copilot code review can send C<review_effort> in the
body. An asynchronous merge can send the commit title and message, the
head SHA, the merge method and action, and whether to bypass rules.
Updating a pull request branch can send C<expected_head_sha>. None
requires anything in the body.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'pulls/merge-async'                 => [ qw(commit_title commit_message sha merge_method merge_action bypass_rules) ],
		'pulls/request-copilot-code-review' => [ qw(review_effort) ],
		'pulls/update-branch'               => [ qw(expected_head_sha) ],
		);

	foreach my $id ( sort keys %body ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id}, "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], [], "$id requires no body parameters";
		}
	};

=item * scopes

GitHub names no scope for requesting a Copilot code review, for an
asynchronous merge or getting its result, for updating a pull request
branch, or for getting the requested reviewers.

=cut

subtest 'scopes' => sub {
	foreach my $id ( qw(pulls/get-merge-async-result pulls/list-requested-reviewers pulls/merge-async pulls/request-copilot-code-review pulls/update-branch) ) {
		is_deeply $class->endpoints->{$id}{scopes}, [], "$id scopes";
		}
	};

=item * Ghojo methods

Once L<Ghojo::Porcelain::Pulls> loads, L<Ghojo> has a method and a
C<_p> twin for every operation.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Pulls';
	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}
	};

=item * missing values

Requesting a Copilot code review without a C<pull_number> returns a
L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing values' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( pulls_request_copilot_code_review => owner => $owner, repo => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * unauthenticated

Without a token, Ghojo gets pull request 1 in C<octocat/Hello-World>,
and can't find a pull request that doesn't exist.

=cut

subtest 'unauthenticated' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->can_call_ok( 'pulls_get' )
		->call_ok( pulls_get => owner => 'octocat', repo => 'Hello-World', pull_number => 1 )
		->success_isa_ok( $pull_type )
		->interstitial( sub ( $ghojo, $result ) {
			$result->objects->first->number == 1;
			}, 'got pull request 1' )

		->call_ok( pulls_get => owner => 'octocat', repo => 'Hello-World', pull_number => 999_999_999 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

=item * authenticated

With the token, Ghojo gets pull request 1 in C<octocat/Hello-World>.
Requesting a Copilot code review, an asynchronous merge, or a branch
update in a repository that doesn't exist gets a 404, and changes
nothing. Getting the result of an asynchronous merge or the requested
reviewers in a repository that doesn't exist gets a 404.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'pulls_get' )
		->call_ok( pulls_get => owner => 'octocat', repo => 'Hello-World', pull_number => 1 )
		->success_isa_ok( $pull_type )
		->interstitial( sub ( $ghojo, $result ) {
			$result->objects->first->base->{repo}->full_name eq 'octocat/Hello-World';
			}, 'base repo is octocat/Hello-World' )

		->can_call_ok( 'pulls_request_copilot_code_review' )
		->call_ok( pulls_request_copilot_code_review => owner => $owner, repo => $missing_repo, pull_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'pulls_merge_async' )
		->call_ok( pulls_merge_async => owner => $owner, repo => $missing_repo, pull_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'pulls_update_branch' )
		->call_ok( pulls_update_branch => owner => $owner, repo => $missing_repo, pull_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'pulls_get_merge_async_result' )
		->call_ok( pulls_get_merge_async_result => owner => $owner, repo => $missing_repo, pull_number => 1, uuid => '630b9d5e-3f2a-4f7e-8b0c-2d5f9a8c1e42' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'pulls_list_requested_reviewers' )
		->call_ok( pulls_list_requested_reviewers => owner => $owner, repo => $missing_repo, pull_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Pulls>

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
