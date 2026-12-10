#!perl

=encoding utf8

=head1 NAME

search.t - test Ghojo::Plumbing::Search

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Search>,
then search GitHub.

The tests that search contact GitHub, most of them without a token.
They look for the C<briandfoy/ghojo> repository, its commits, issues,
labels, and code, the C<perl> topic, and the C<octocat> user. The code
search needs a token, so it uses the one from
L<Local::TestUtils/api_token>, and fails if there is no token.

Every search is a TODO test: GitHub wraps each list of results in an
object, and the engine doesn't unwrap a list key yet.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Search';

our $TODO;

my $list_key_todo = 'the engine does not unwrap a list key yet';

my %implemented = (
	'search/code'                     => [ 'GET /search/code',         'Ghojo::Type::Search::CodeResultItem' ],
	'search/commits'                  => [ 'GET /search/commits',      'Ghojo::Type::Search::CommitResultItem' ],
	'search/issues-and-pull-requests' => [ 'GET /search/issues',       'Ghojo::Type::Search::IssueResultItem' ],
	'search/labels'                   => [ 'GET /search/labels',       'Ghojo::Type::Search::LabelResultItem' ],
	'search/repos'                    => [ 'GET /search/repositories', 'Ghojo::Type::Search::RepoResultItem' ],
	'search/topics'                   => [ 'GET /search/topics',       'Ghojo::Type::Search::TopicResultItem' ],
	'search/users'                    => [ 'GET /search/users',        'Ghojo::Type::Search::UserResultItem' ],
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

The table has all 7 operations whose C<operationId> starts with
C<search/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 7, 'has 7 operations';
	is scalar( grep { ! m{\Asearch/} } @operations ), 0, 'every one is a search operation';
	};

=item * implemented

Each operation has its method and path, every key of a full entry, and a
C<search> doc link pinned to the API version. It returns its type,
succeeds with a 200, needs no scopes, takes a required C<q> query
parameter, and lists each placeholder in its path as a required path
parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		my( $method_path, $returns ) = $implemented{$id}->@*;

		is "$endpoint->{method} $endpoint->{path}", $method_path, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns $returns";
		ok scalar( grep { $_ == 200 } $endpoint->{success}->@* ), "$id succeeds with 200";
		is_deeply $endpoint->{scopes}, [], "$id needs no scopes";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/search/search\?apiVersion=2026-03-10#}, "$id docs";

		my( $q ) = grep { $_->{name} eq 'q' } $endpoint->{parameters}->@*;
		ok defined $q && $q->{in} eq 'query' && $q->{required}, "$id takes a required q query parameter";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * list keys

Every search result is a list that GitHub wraps in an object. Each
comes in pages and names C<items> as the key that holds the list.

=cut

subtest 'list keys' => sub {
	my %list_keys = (
		'search/code'                     => 'items',
		'search/commits'                  => 'items',
		'search/issues-and-pull-requests' => 'items',
		'search/labels'                   => 'items',
		'search/repos'                    => 'items',
		'search/topics'                   => 'items',
		'search/users'                    => 'items',
		);

	foreach my $id ( sort keys %list_keys ) {
		my $endpoint = $class->endpoints->{$id};
		ok $endpoint->{pages}, "$id pages";
		is $endpoint->{list_key}, $list_keys{$id}, "$id list_key";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Search';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}
	};

=item * search code

With the token, Ghojo searches the code in C<briandfoy/ghojo>. This is a
TODO test.

=cut

subtest 'search code' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	TODO: {
		local $TODO = $list_key_todo;

		Local::Test::Ghojo->new( { token => $token } )
			->ghojo_ok

			->can_call_ok( 'search_code' )
			->call_ok( search_code => q => 'Ghojo repo:briandfoy/ghojo' )
			->success_isa_ok( 'Ghojo::Type::Search::CodeResultItem' )
			->interstitial( sub ( $ghojo, $result ) {
				my $item = $result->objects->first;
				defined $item->repository and $item->repository->full_name eq 'briandfoy/ghojo';
				}, 'found code in briandfoy/ghojo' );
		}
	};

=item * search commits

Without a token, Ghojo searches the commits in C<briandfoy/ghojo>. This
is a TODO test.

=cut

subtest 'search commits' => sub {
	TODO: {
		local $TODO = $list_key_todo;

		Local::Test::Ghojo->new
			->ghojo_ok

			->can_call_ok( 'search_commits' )
			->call_ok( search_commits => q => 'repo:briandfoy/ghojo author:briandfoy' )
			->success_isa_ok( 'Ghojo::Type::Search::CommitResultItem' )
			->interstitial( sub ( $ghojo, $result ) {
				my $item = $result->objects->first;
				defined $item->repository and $item->repository->full_name eq 'briandfoy/ghojo';
				}, 'found a commit in briandfoy/ghojo' );
		}
	};

=item * search issues and pull requests

Without a token, Ghojo searches the issues in C<briandfoy/ghojo>. This
is a TODO test.

=cut

subtest 'search issues and pull requests' => sub {
	TODO: {
		local $TODO = $list_key_todo;

		Local::Test::Ghojo->new
			->ghojo_ok

			->can_call_ok( 'search_issues_and_pull_requests' )
			->call_ok( search_issues_and_pull_requests => q => 'repo:briandfoy/ghojo is:issue' )
			->success_isa_ok( 'Ghojo::Type::Search::IssueResultItem' )
			->interstitial( sub ( $ghojo, $result ) {
				my $item = $result->objects->first;
				( $item->repository_url // '' ) eq 'https://api.github.com/repos/briandfoy/ghojo';
				}, 'found an issue in briandfoy/ghojo' );
		}
	};

=item * search labels

Without a token, Ghojo gets the id of C<briandfoy/ghojo>, then searches
its labels for C<bug>. This is a TODO test.

=cut

subtest 'search labels' => sub {
	my $repository_id;
	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( repos_get => owner => 'briandfoy', repo => 'ghojo' )
		->success_isa_ok( 'Ghojo::Type::Repository' )
		->interstitial( sub ( $ghojo, $result ) {
			$repository_id = $result->objects->first->id;
			}, 'got the repository id' );
	ok defined $repository_id, 'has the repository id' or return;

	TODO: {
		local $TODO = $list_key_todo;

		Local::Test::Ghojo->new
			->ghojo_ok

			->can_call_ok( 'search_labels' )
			->call_ok( search_labels => repository_id => $repository_id, q => 'bug' )
			->success_isa_ok( 'Ghojo::Type::Search::LabelResultItem' )
			->interstitial( sub ( $ghojo, $result ) {
				my $item = $result->objects->first;
				defined $item->name and defined $item->score;
				}, 'found a label' );
		}
	};

=item * search repositories

Without a token, Ghojo searches for C<briandfoy/ghojo>. This is a TODO
test.

=cut

subtest 'search repositories' => sub {
	TODO: {
		local $TODO = $list_key_todo;

		Local::Test::Ghojo->new
			->ghojo_ok

			->can_call_ok( 'search_repos' )
			->call_ok( search_repos => q => 'repo:briandfoy/ghojo' )
			->success_isa_ok( 'Ghojo::Type::Search::RepoResultItem' )
			->interstitial( sub ( $ghojo, $result ) {
				( $result->objects->first->full_name // '' ) eq 'briandfoy/ghojo';
				}, 'found briandfoy/ghojo' );
		}
	};

=item * search topics

Without a token, Ghojo searches for the C<perl> topic. This is a TODO
test.

=cut

subtest 'search topics' => sub {
	TODO: {
		local $TODO = $list_key_todo;

		Local::Test::Ghojo->new
			->ghojo_ok

			->can_call_ok( 'search_topics' )
			->call_ok( search_topics => q => 'perl' )
			->success_isa_ok( 'Ghojo::Type::Search::TopicResultItem' )
			->interstitial( sub ( $ghojo, $result ) {
				( $result->objects->first->name // '' ) eq 'perl';
				}, 'found the perl topic' );
		}
	};

=item * search users

Without a token, Ghojo searches for the C<octocat> user. This is a TODO
test.

=cut

subtest 'search users' => sub {
	TODO: {
		local $TODO = $list_key_todo;

		Local::Test::Ghojo->new
			->ghojo_ok

			->can_call_ok( 'search_users' )
			->call_ok( search_users => q => 'octocat in:login type:user' )
			->success_isa_ok( 'Ghojo::Type::Search::UserResultItem' )
			->interstitial( sub ( $ghojo, $result ) {
				( $result->objects->first->login // '' ) eq 'octocat';
				}, 'found octocat' );
		}
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Search>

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
