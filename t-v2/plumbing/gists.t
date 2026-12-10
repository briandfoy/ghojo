#!perl

=encoding utf8

=head1 NAME

gists.t - test Ghojo::Plumbing::Gists

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Gists>, then
ask GitHub for gists that don't exist.

The tests that ask GitHub only read. The authenticated ones use the
token from L<Local::TestUtils/api_token>, and fail if there is no
token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Gists';

my $missing_gist = 'ghojo0no0such0gist0' . time;

my %operations = (
	'gists/check-is-starred' => 'GET /gists/{gist_id}/star',
	'gists/create'           => 'POST /gists',
	'gists/create-comment'   => 'POST /gists/{gist_id}/comments',
	'gists/delete'           => 'DELETE /gists/{gist_id}',
	'gists/delete-comment'   => 'DELETE /gists/{gist_id}/comments/{comment_id}',
	'gists/fork'             => 'POST /gists/{gist_id}/forks',
	'gists/get'              => 'GET /gists/{gist_id}',
	'gists/get-comment'      => 'GET /gists/{gist_id}/comments/{comment_id}',
	'gists/get-revision'     => 'GET /gists/{gist_id}/{sha}',
	'gists/list'             => 'GET /gists',
	'gists/list-comments'    => 'GET /gists/{gist_id}/comments',
	'gists/list-commits'     => 'GET /gists/{gist_id}/commits',
	'gists/list-for-user'    => 'GET /users/{username}/gists',
	'gists/list-forks'       => 'GET /gists/{gist_id}/forks',
	'gists/list-public'      => 'GET /gists/public',
	'gists/list-starred'     => 'GET /gists/starred',
	'gists/star'             => 'PUT /gists/{gist_id}/star',
	'gists/unstar'           => 'DELETE /gists/{gist_id}/star',
	'gists/update'           => 'PATCH /gists/{gist_id}',
	'gists/update-comment'   => 'PATCH /gists/{gist_id}/comments/{comment_id}',
	);

my %returns = (
	'gists/check-is-starred' => 'boolean',
	'gists/create'           => 'Ghojo::Type::Gist',
	'gists/create-comment'   => 'Ghojo::Type::Gist::Comment',
	'gists/delete'           => undef,
	'gists/delete-comment'   => undef,
	'gists/fork'             => 'Ghojo::Type::Gist',
	'gists/get'              => 'Ghojo::Type::Gist',
	'gists/get-comment'      => 'Ghojo::Type::Gist::Comment',
	'gists/get-revision'     => 'Ghojo::Type::Gist',
	'gists/list'             => 'Ghojo::Type::Gist',
	'gists/list-comments'    => 'Ghojo::Type::Gist::Comment',
	'gists/list-commits'     => 'Ghojo::Type::Gist::Commit',
	'gists/list-for-user'    => 'Ghojo::Type::Gist',
	'gists/list-forks'       => 'Ghojo::Type::Gist',
	'gists/list-public'      => 'Ghojo::Type::Gist',
	'gists/list-starred'     => 'Ghojo::Type::Gist',
	'gists/star'             => undef,
	'gists/unstar'           => undef,
	'gists/update'           => 'Ghojo::Type::Gist',
	'gists/update-comment'   => 'Ghojo::Type::Gist::Comment',
	);

my %lists = (
	'gists/list'          => [ qw(since per_page page) ],
	'gists/list-comments' => [ qw(per_page page) ],
	'gists/list-commits'  => [ qw(per_page page) ],
	'gists/list-for-user' => [ qw(since per_page page) ],
	'gists/list-forks'    => [ qw(per_page page) ],
	'gists/list-public'   => [ qw(since per_page page) ],
	'gists/list-starred'  => [ qw(since per_page page) ],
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

The table has all 20 operations in GitHub's C<gists> category, and none
is a stub.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 20, 'has 20 operations';
	is scalar( grep { ! m{\Agists/} } @operations ), 0, 'every one is a gists operation';
	is scalar( grep { $class->endpoints->{$_}{stub} } @operations ), 0, 'none is a stub';
	};

=item * entries

Each operation has its method and path, every key of a full entry, the
type it returns, and a C<gists> doc link pinned to the API version. It
lists each placeholder in its path as a required path parameter.

=cut

subtest 'entries' => sub {
	foreach my $id ( sort keys %operations ) {
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $operations{$id}, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns{$id}, "$id returns";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/gists/\S+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * lists

The seven list operations come in pages, aren't wrapped in an object,
and take C<per_page> and C<page> in the query, and the lists of gists
also take C<since>. The other operations don't come in pages and take
nothing in the query.

=cut

subtest 'lists' => sub {
	foreach my $id ( sort keys %operations ) {
		my $endpoint = $class->endpoints->{$id};
		my @query    = map { $_->{name} } grep { $_->{in} eq 'query' } $endpoint->{parameters}->@*;

		if( exists $lists{$id} ) {
			ok $endpoint->{pages}, "$id comes in pages";
			ok ! defined $endpoint->{list_key}, "$id has no list_key";
			is_deeply \@query, $lists{$id}, "$id query parameters";
			}
		else {
			ok ! $endpoint->{pages}, "$id doesn't come in pages";
			is_deeply \@query, [], "$id has no query parameters";
			}
		}
	};

=item * success

Operations without a body succeed with a 204, those that create
something with a 201, and the rest with a 200.

=cut

subtest 'success' => sub {
	my %first = (
		'gists/check-is-starred' => 204,
		'gists/create'           => 201,
		'gists/create-comment'   => 201,
		'gists/delete'           => 204,
		'gists/delete-comment'   => 204,
		'gists/fork'             => 201,
		'gists/star'             => 204,
		'gists/unstar'           => 204,
		);

	foreach my $id ( sort keys %operations ) {
		my $expected = $first{$id} // 200;
		is $class->endpoints->{$id}{success}[0], $expected, "$id succeeds with $expected";
		}
	};

=item * body parameters

The operations that send a body list what goes in it.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'gists/create'         => [ qw(description files public) ],
		'gists/create-comment' => [ qw(body) ],
		'gists/update'         => [ qw(description files) ],
		'gists/update-comment' => [ qw(body) ],
		);

	foreach my $id ( sort keys %operations ) {
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@* ],
			$body{$id} // [],
			"$id body parameters";
		}

	my ($files) = grep { $_->{name} eq 'files' } $class->endpoints->{'gists/create'}{parameters}->@*;
	ok $files->{required}, 'gists/create requires files';
	};

=item * scopes

The operations that change a gist need the C<gist> scope, and the ones
that only read need none.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %operations ) {
		my $endpoint = $class->endpoints->{$id};
		my $expected = $endpoint->{method} eq 'GET' ? [] : [ 'gist' ];
		is_deeply $endpoint->{scopes}, $expected, "$id scopes";
		}
	};

=item * Ghojo methods

Once L<Ghojo::Porcelain::Gists> loads, L<Ghojo> has a method and a
C<_p> twin for every operation.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Gists';
	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}
	};

=item * unauthenticated

Without a token, Ghojo can't find a gist that doesn't exist, its
comments, or its revisions.

=cut

subtest 'unauthenticated' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->can_call_ok( 'gists_get' )
		->call_ok( gists_get => gist_id => $missing_gist )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'gists_get_comment' )
		->call_ok( gists_get_comment => gist_id => $missing_gist, comment_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'gists_list_commits' )
		->call_ok( gists_list_commits => gist_id => $missing_gist )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

=item * authenticated

With the token, Ghojo still can't find a gist that doesn't exist.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'gists_get' )
		->call_ok( gists_get => gist_id => $missing_gist )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Gists>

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
