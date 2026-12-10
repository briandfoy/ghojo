#!perl

=encoding utf8

=head1 NAME

licenses.t - test Ghojo::Plumbing::Licenses

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Licenses>,
then fetch licenses from GitHub.

The tests that fetch contact GitHub without a token. They get the MIT
license and the license of the C<briandfoy/ghojo> repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Licenses';

our $TODO;

my %implemented = (
	'licenses/get'                   => 'GET /licenses/{license}',
	'licenses/get-all-commonly-used' => 'GET /licenses',
	'licenses/get-for-repo'          => 'GET /repos/{owner}/{repo}/license',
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

The table has all 3 operations in GitHub's C<licenses> category.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 3, 'has 3 operations';
	is scalar( grep { ! m{\Alicenses/} } @operations ), 0, 'every one is a licenses operation';
	};

=item * implemented

Each operation has its method and path, every key of a full entry, and a
C<licenses> doc link pinned to the API version. It returns a
L<Ghojo::Type::License>, succeeds with a 200, needs no scopes, and lists
each placeholder in its path as a required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $implemented{$id}, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, 'Ghojo::Type::License', "$id returns a license";
		ok scalar( grep { $_ == 200 } $endpoint->{success}->@* ), "$id succeeds with 200";
		is_deeply $endpoint->{scopes}, [], "$id needs no scopes";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/licenses/\S+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * pages

Only C<licenses/get-all-commonly-used> comes in pages. GitHub sends it as
a plain list, so it has no list key, and it takes the C<featured>,
C<per_page>, and C<page> query parameters.

=cut

subtest 'pages' => sub {
	my $endpoints = $class->endpoints;

	ok $endpoints->{'licenses/get-all-commonly-used'}{pages}, 'licenses/get-all-commonly-used has pages';
	ok ! defined $endpoints->{'licenses/get-all-commonly-used'}{list_key}, 'licenses/get-all-commonly-used has no list key';
	is_deeply
		[ map { $_->{name} } $endpoints->{'licenses/get-all-commonly-used'}{parameters}->@* ],
		[ qw(featured per_page page) ],
		'licenses/get-all-commonly-used query parameters';

	ok ! $endpoints->{'licenses/get'}{pages}, 'licenses/get has no pages';
	ok ! $endpoints->{'licenses/get-for-repo'}{pages}, 'licenses/get-for-repo has no pages';

	my( $ref ) = grep { $_->{name} eq 'ref' } $endpoints->{'licenses/get-for-repo'}{parameters}->@*;
	is $ref->{in}, 'query', 'licenses/get-for-repo ref is a query parameter';
	ok ! $ref->{required}, 'licenses/get-for-repo ref is optional';
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Licenses';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}
	};

=item * get a license

Without a token, Ghojo gets the MIT license, and can't find a license
that doesn't exist.

=cut

subtest 'get a license' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->can_call_ok( 'licenses_get' )
		->call_ok( licenses_get => license => 'mit' )
		->success_isa_ok( 'Ghojo::Type::License' )
		->interstitial( sub ( $ghojo, $result ) {
			my $license = $result->objects->first;
			$license->key eq 'mit' and $license->spdx_id eq 'MIT';
			}, 'got the MIT license' )

		->call_ok( licenses_get => license => 'ghojo-no-such-license' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

=item * get a repository's license

Without a token, Ghojo gets the license file of C<briandfoy/ghojo>, with
the license GitHub detected in it.

=cut

subtest "get a repository's license" => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->can_call_ok( 'licenses_get_for_repo' )
		->call_ok( licenses_get_for_repo => owner => 'briandfoy', repo => 'ghojo' )
		->success_isa_ok( 'Ghojo::Type::License' )
		->interstitial( sub ( $ghojo, $result ) {
			my $file = $result->objects->first;
			$file->type eq 'file' and $file->license isa Ghojo::Type::License;
			}, 'got the license file and its license' );
	};

=item * get all commonly used licenses

Without a token, Ghojo gets the list of commonly used licenses. This is
a TODO test: the engine doesn't handle a list response yet.

=cut

subtest 'get all commonly used licenses' => sub {
	TODO: {
		local $TODO = 'the engine does not handle a list response yet';

		Local::Test::Ghojo->new
			->ghojo_ok

			->can_call_ok( 'licenses_get_all_commonly_used' )
			->call_ok( 'licenses_get_all_commonly_used' )
			->success_isa_ok( 'Ghojo::Type::License' );
		}
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Licenses>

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
