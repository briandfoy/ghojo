#!perl

=encoding utf8

=head1 NAME

repos.t - test Ghojo::Plumbing::Repos

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Repos>, then
read the test repository from GitHub.

The tests that read contact GitHub. They look at the real test
repository that C<GHOJO_TEST_OWNER> and C<GHOJO_TEST_REPO> name (see
F<t-v2/.env>). They only read; nothing here changes a repository. The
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

my $class = 'Ghojo::Plumbing::Repos';
my $owner = $ENV{GHOJO_TEST_OWNER};
my $repo  = $ENV{GHOJO_TEST_REPO};

my %implemented = (
	'repos/create-for-authenticated-user'  => [ 'POST /user/repos',                                                 'Ghojo::Type::Repository' ],
	'repos/create-in-org'                  => [ 'POST /orgs/{org}/repos',                                           'Ghojo::Type::Repository' ],
	'repos/create-or-update-environment'   => [ 'PUT /repos/{owner}/{repo}/environments/{environment_name}',        'Ghojo::Type::Repository::Environment' ],
	'repos/create-or-update-file-contents' => [ 'PUT /repos/{owner}/{repo}/contents/{path}',                        'Ghojo::Type::Repository::Content::FileCommit' ],
	'repos/delete'                         => [ 'DELETE /repos/{owner}/{repo}',                                     undef ],
	'repos/delete-an-environment'          => [ 'DELETE /repos/{owner}/{repo}/environments/{environment_name}',     undef ],
	'repos/delete-file'                    => [ 'DELETE /repos/{owner}/{repo}/contents/{path}',                     'Ghojo::Type::Repository::Content::FileCommit' ],
	'repos/get'                            => [ 'GET /repos/{owner}/{repo}',                                        'Ghojo::Type::Repository' ],
	'repos/get-all-environments'           => [ 'GET /repos/{owner}/{repo}/environments',                           'Ghojo::Type::Repository::Environment' ],
	'repos/get-all-topics'                 => [ 'GET /repos/{owner}/{repo}/topics',                                 'Ghojo::Type::Repository::Topic' ],
	'repos/get-commit'                     => [ 'GET /repos/{owner}/{repo}/commits/{ref}',                          'Ghojo::Type::Repository::Commit' ],
	'repos/get-content'                    => [ 'GET /repos/{owner}/{repo}/contents/{path}',                        'Ghojo::Type::Repository::Content' ],
	'repos/get-environment'                => [ 'GET /repos/{owner}/{repo}/environments/{environment_name}',        'Ghojo::Type::Repository::Environment' ],
	'repos/get-readme'                     => [ 'GET /repos/{owner}/{repo}/readme',                                 'Ghojo::Type::Repository::Content::File' ],
	'repos/get-readme-in-directory'        => [ 'GET /repos/{owner}/{repo}/readme/{dir}',                           'Ghojo::Type::Repository::Content::File' ],
	'repos/list-commits'                   => [ 'GET /repos/{owner}/{repo}/commits',                                'Ghojo::Type::Repository::Commit' ],
	'repos/list-contributors'              => [ 'GET /repos/{owner}/{repo}/contributors',                           'Ghojo::Type::Repository::Contributor' ],
	'repos/list-for-authenticated-user'    => [ 'GET /user/repos',                                                  'Ghojo::Type::Repository' ],
	'repos/list-for-org'                   => [ 'GET /orgs/{org}/repos',                                            'Ghojo::Type::Repository' ],
	'repos/list-for-user'                  => [ 'GET /users/{username}/repos',                                      'Ghojo::Type::Repository' ],
	'repos/list-languages'                 => [ 'GET /repos/{owner}/{repo}/languages',                              'Ghojo::Type::Repository::Language' ],
	'repos/list-tags'                      => [ 'GET /repos/{owner}/{repo}/tags',                                   'Ghojo::Type::Repository::Tag' ],
	'repos/replace-all-topics'             => [ 'PUT /repos/{owner}/{repo}/topics',                                 'Ghojo::Type::Repository::Topic' ],
	'repos/update'                         => [ 'PATCH /repos/{owner}/{repo}',                                      'Ghojo::Type::Repository' ],
	);

my %paged = map { $_ => 1 } qw(
	repos/get-all-environments
	repos/list-commits
	repos/list-contributors
	repos/list-for-authenticated-user
	repos/list-for-org
	repos/list-for-user
	repos/list-tags
	);

my %mapped = map { $_ => 1 } qw(
	repos/list-languages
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

The table has all 204 operations whose C<operationId> starts with
C<repos/>, including the 7 organization ruleset and rule suite
operations in GitHub's C<orgs> category.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 204, 'has 204 operations';
	is scalar( grep { ! m{\Arepos/} } @operations ), 0, 'every one is a repos operation';
	is scalar( grep { m{\Arepos/[a-z-]+-org-rule} } @operations ), 7, 'has 7 organization ruleset operations';
	};

=item * implemented

Each of the 24 implemented operations has its method and path, every
key of a full entry, its return type, a doc link pinned to the API
version, and each placeholder in its path as a required path
parameter, in order. The list operations come in pages, only the
environments list has a C<list_key>, and only the languages list is a
C<map>, which adds that key to the entry.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		my( $method_path, $returns ) = $implemented{$id}->@*;

		is "$endpoint->{method} $endpoint->{path}", $method_path, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, ( $mapped{$id} ? 'map' : () ) ], "$id has every key";
		is $endpoint->{returns}, $returns, "$id return type";
		is !! $endpoint->{map}, !! $mapped{$id}, "$id map";
		ok scalar $endpoint->{success}->@*, "$id has a success status";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/\S+\?apiVersion=2026-03-10#}, "$id docs";
		is !! $endpoint->{pages}, !! $paged{$id}, "$id pages";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";

		my @bad_in = grep { $_->{in} !~ m/\A(?:path|query|body)\z/ } $endpoint->{parameters}->@*;
		is scalar @bad_in, 0, "$id puts every parameter in the path, query, or body";
		}

	is $class->endpoints->{'repos/get-all-environments'}{list_key}, 'environments', 'environments list_key';
	};

=item * statuses

Creating a repository succeeds with a 201, deleting one with a 204, and
creating or updating a file with a 200 or 201.

=cut

subtest 'statuses' => sub {
	my $endpoints = $class->endpoints;
	is_deeply $endpoints->{'repos/create-for-authenticated-user'}{success}, [ 201 ], 'create for the user';
	is_deeply $endpoints->{'repos/create-in-org'}{success}, [ 201 ], 'create in an org';
	is_deeply $endpoints->{'repos/delete'}{success}, [ 204 ], 'delete';
	is_deeply $endpoints->{'repos/delete-an-environment'}{success}, [ 204 ], 'delete an environment';
	is_deeply $endpoints->{'repos/create-or-update-file-contents'}{success}, [ 200, 201 ], 'create or update a file';
	is_deeply $endpoints->{'repos/delete'}{scopes}, [ 'delete_repo' ], 'delete needs delete_repo';
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry
and C<stub>, and it lists each placeholder in its path as a required
path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 180, 'has 180 stubs';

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

Once L<Ghojo::Porcelain::Repos> loads, L<Ghojo> has a method and a
C<_p> twin for every operation, and a stub method returns a failure with
L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Repos';
	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( repos_list_branches => owner => 'octocat', repo => 'Hello-World' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * unauthenticated

Without a token, Ghojo gets the test repository, its commit at the
default branch, its languages, each with a name and a byte count, and
its topics, and can't find a repository that doesn't exist.

=cut

subtest 'unauthenticated' => sub {
	my $branch;
	Local::Test::Ghojo->new
		->ghojo_ok

		->can_call_ok( 'repos_get' )
		->call_ok( repos_get => owner => $owner, repo => $repo )
		->success_isa_ok( 'Ghojo::Type::Repository' )
		->interstitial( sub ( $ghojo, $result ) {
			my $repository = $result->objects->first;
			$branch = $repository->default_branch;
			$repository->name eq $repo and lc $repository->owner->login eq lc $owner;
			}, 'got the test repository' )

		->can_call_ok( 'repos_get_commit' )
		->call_ok( repos_get_commit => owner => $owner, repo => $repo, ref => $branch )
		->success_isa_ok( 'Ghojo::Type::Repository::Commit' )

		->can_call_ok( 'repos_list_languages' )
		->call_ok( repos_list_languages => owner => $owner, repo => $repo )
		->success_isa_ok( 'Ghojo::Type::Repository::Language' )
		->interstitial( sub ( $ghojo, $result ) {
			my $language = $result->objects->first;
			length $language->name and $language->bytes =~ m/\A[0-9]+\z/;
			}, 'got a language and its byte count' )

		->can_call_ok( 'repos_get_all_topics' )
		->call_ok( repos_get_all_topics => owner => $owner, repo => $repo )
		->success_isa_ok( 'Ghojo::Type::Repository::Topic' )

		->call_ok( repos_get => owner => $owner, repo => 'ghojo-no-such-repo-' . time )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

=item * authenticated

With the token, Ghojo gets the test repository.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'repos_get' )
		->call_ok( repos_get => owner => $owner, repo => $repo )
		->success_isa_ok( 'Ghojo::Type::Repository' )
		->interstitial( sub ( $ghojo, $result ) {
			$result->objects->first->name eq $repo;
			}, 'got the test repository' );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Repos>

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
