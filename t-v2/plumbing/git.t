#!perl

=encoding utf8

=head1 NAME

git.t - test Ghojo::Plumbing::Git

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Git>, then
ask GitHub to create Git objects in, and update or delete a reference
in, a repository that doesn't exist.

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

my $class = 'Ghojo::Plumbing::Git';

my $owner        = 'briandfoy';
my $missing_repo = 'ghojo-no-such-repo';
my $sha          = '0' x 40;

my %implemented = (
	'git/create-blob'   => 'POST /repos/{owner}/{repo}/git/blobs',
	'git/create-commit' => 'POST /repos/{owner}/{repo}/git/commits',
	'git/create-ref'    => 'POST /repos/{owner}/{repo}/git/refs',
	'git/create-tag'    => 'POST /repos/{owner}/{repo}/git/tags',
	'git/create-tree'   => 'POST /repos/{owner}/{repo}/git/trees',
	'git/delete-ref'    => 'DELETE /repos/{owner}/{repo}/git/refs/{ref}',
	'git/update-ref'    => 'PATCH /repos/{owner}/{repo}/git/refs/{ref}',
	);

my %returns = (
	'git/create-blob'   => 'Ghojo::Type::Repository::Blob',
	'git/create-commit' => 'Ghojo::Type::Repository::Commit',
	'git/create-ref'    => 'Ghojo::Type::Repository::GitRef',
	'git/create-tag'    => 'Ghojo::Type::Repository::GitTag',
	'git/create-tree'   => 'Ghojo::Type::Repository::Tree',
	'git/delete-ref'    => undef,
	'git/update-ref'    => 'Ghojo::Type::Repository::GitRef',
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

The table has all 13 operations whose C<operationId> starts with
C<git/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 13, 'has 13 operations';
	is scalar( grep { ! m{\Agit/} } @operations ), 0, 'every one is a git operation';
	};

=item * implemented

Each of the five operations that create a Git object or a reference,
and the ones that update or delete a reference, has its method and
path, every key of a full entry, the type it returns, doesn't come in
pages, has no C<list_key>, and has a C<git> doc link pinned to the API
version. It lists each placeholder in its path as a required path
parameter, and takes nothing in the query.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $implemented{$id}, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns{$id}, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		ok ! defined $endpoint->{list_key}, "$id has no list_key";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/git/\w+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";

		is scalar( grep { $_->{in} eq 'query' } $endpoint->{parameters}->@* ), 0, "$id has no query parameters";
		}
	};

=item * success

Every create succeeds with a 201 and JSON. Updating a reference
succeeds with a 200 and JSON. Deleting a reference succeeds with a 204
and no body.

=cut

subtest 'success' => sub {
	my %success = (
		'git/delete-ref' => [ 204 ],
		'git/update-ref' => [ 200 ],
		);

	my %media_types = (
		'git/delete-ref' => { 204 => [] },
		'git/update-ref' => { 200 => [ 'application/json' ] },
		);

	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply $endpoint->{success}, $success{$id} // [ 201 ], "$id success statuses";
		is_deeply $endpoint->{media_types}, $media_types{$id} // { 201 => [ 'application/json' ] }, "$id media types";
		}
	};

=item * body parameters

Each create, and updating a reference, lists what goes in its body,
and which of those are required. Deleting a reference sends no body.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'git/create-blob'   => [ qw(content encoding) ],
		'git/create-commit' => [ qw(message tree parents author committer signature) ],
		'git/create-ref'    => [ qw(ref sha) ],
		'git/create-tag'    => [ qw(tag message object type tagger) ],
		'git/create-tree'   => [ qw(tree base_tree) ],
		'git/delete-ref'    => [],
		'git/update-ref'    => [ qw(sha force) ],
		);

	my %required = (
		'git/create-blob'   => [ qw(content) ],
		'git/create-commit' => [ qw(message tree) ],
		'git/create-ref'    => [ qw(ref sha) ],
		'git/create-tag'    => [ qw(tag message object type) ],
		'git/create-tree'   => [ qw(tree) ],
		'git/delete-ref'    => [],
		'git/update-ref'    => [ qw(sha) ],
		);

	foreach my $id ( sort keys %implemented ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id}, "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $required{$id}, "$id required body parameters";
		}
	};

=item * scopes

GitHub names no scope for any create or for updating or deleting a
reference, so none lists one.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, [], "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a C<git> doc link pinned to the API version, and it lists
each placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 6, 'has 6 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/git/\w+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Git';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( git_get_ref => owner => 'briandfoy', repo => 'ghojo', ref => 'heads/master' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * validation

A create without one of its required body values, or updating a
reference without a C<sha>, fails with L<Ghojo::Error::Validation>
and sends nothing.

=cut

subtest 'validation' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( git_create_blob => owner => $owner, repo => $missing_repo, encoding => 'utf-8' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( git_create_commit => owner => $owner, repo => $missing_repo, message => 'ghojo test' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( git_create_ref => owner => $owner, repo => $missing_repo, ref => 'refs/heads/ghojo-test' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( git_create_tag => owner => $owner, repo => $missing_repo, tag => 'v0.0.1', message => 'ghojo test', object => $sha )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( git_create_tree => owner => $owner, repo => $missing_repo, base_tree => $sha )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( git_update_ref => owner => $owner, repo => $missing_repo, ref => 'heads/ghojo-no-such-branch', force => false )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, Ghojo can't create a blob, commit, reference, tag or
tree in a repository that doesn't exist, or update or delete a
reference in it, so nothing changes.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'git_create_blob' )
		->call_ok( git_create_blob => owner => $owner, repo => $missing_repo, content => 'ghojo test' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'git_create_commit' )
		->call_ok( git_create_commit => owner => $owner, repo => $missing_repo, message => 'ghojo test', tree => $sha )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'git_create_ref' )
		->call_ok( git_create_ref => owner => $owner, repo => $missing_repo, ref => 'refs/heads/ghojo-test', sha => $sha )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'git_create_tag' )
		->call_ok( git_create_tag => owner => $owner, repo => $missing_repo, tag => 'v0.0.1', message => 'ghojo test', object => $sha, type => 'commit' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'git_create_tree' )
		->call_ok( git_create_tree => owner => $owner, repo => $missing_repo, tree => [ { path => 'README', mode => '100644', type => 'blob', content => 'ghojo test' } ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'git_delete_ref' )
		->call_ok( git_delete_ref => owner => $owner, repo => $missing_repo, ref => 'heads/ghojo-no-such-branch' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'git_update_ref' )
		->call_ok( git_update_ref => owner => $owner, repo => $missing_repo, ref => 'heads/ghojo-no-such-branch', sha => $sha )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Git>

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
