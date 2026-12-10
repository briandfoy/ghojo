#!perl

=encoding utf8

=head1 NAME

meta.t - test Ghojo::Plumbing::Meta

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Meta>, then
fetch GitHub's meta information and its REST API versions.

The tests that fetch contact GitHub without a token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Meta';

our $TODO;

my %implemented = (
	'meta/get'              => [ 'GET /meta',     'Ghojo::Type::Meta' ],
	'meta/get-all-versions' => [ 'GET /versions', 'Ghojo::Type::Value::Date' ],
	'meta/get-octocat'      => [ 'GET /octocat',  'Ghojo::Type::Value::Raw' ],
	'meta/get-zen'          => [ 'GET /zen',      'Ghojo::Type::Value::Raw' ],
	'meta/root'             => [ 'GET /',         'Ghojo::Type::Meta::Root' ],
	);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

my %listed = map { $_ => 1 } qw(
	meta/get-all-versions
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

The table has all 5 operations in GitHub's C<meta> category.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 5, 'has 5 operations';
	is scalar( grep { ! m{\Ameta/} } @operations ), 0, 'every one is a meta operation';
	};

=item * implemented

All five operations are implemented. Each has its method and path,
every key of a full entry, its type, and a C<meta> doc link pinned to
the API version. It succeeds with a 200, needs no scopes, has no path
parameters, and doesn't come in pages. Only the list of API versions
is a C<list>, which adds that key to the entry.

=cut

subtest 'implemented' => sub {
	is_deeply [ sort keys $class->endpoints->%* ], [ sort keys %implemented ], 'every operation is implemented';

	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		my( $method_path, $returns ) = $implemented{$id}->@*;

		is "$endpoint->{method} $endpoint->{path}", $method_path, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, ( $listed{$id} ? 'list' : () ) ], "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns a $returns";
		is !! $endpoint->{list}, !! $listed{$id}, "$id list";
		ok scalar( grep { $_ == 200 } $endpoint->{success}->@* ), "$id succeeds with 200";
		is_deeply $endpoint->{scopes}, [], "$id needs no scopes";
		ok ! $endpoint->{pages}, "$id has no pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/meta/\S+\?apiVersion=2026-03-10#}, "$id docs";
		is scalar( grep { $_->{in} eq 'path' } $endpoint->{parameters}->@* ), 0, "$id has no path parameters";
		}

	is_deeply $class->endpoints->{'meta/get-zen'}{media_types}, { 200 => [ 'text/plain' ] }, 'meta/get-zen is plain text';
	is_deeply
		[ map { $_->{name} } $class->endpoints->{'meta/get-octocat'}{parameters}->@* ],
		[ 's' ],
		'meta/get-octocat takes s';
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Meta';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}
	};

=item * get all API versions

Without a token, Ghojo gets the REST API versions, one
L<Ghojo::Type::Value::Date> for each, and C<2022-11-28> is one of them.

=cut

subtest 'get all API versions' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->can_call_ok( 'meta_get_all_versions' )
		->call_ok( 'meta_get_all_versions' )
		->success_isa_ok( 'Ghojo::Type::Value::Date' )
		->interstitial( sub ( $ghojo, $result ) {
			$result->objects->first( sub { $_->as_string eq '2022-11-28' } );
			}, 'the list includes 2022-11-28' );
	};

=item * get meta information

Without a token, Ghojo gets GitHub's meta information, which has lists of
the IP address ranges for webhooks and for the API.

=cut

subtest 'get meta information' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->can_call_ok( 'meta_get' )
		->call_ok( 'meta_get' )
		->success_isa_ok( 'Ghojo::Type::Meta' )
		->interstitial( sub ( $ghojo, $result ) {
			my $meta = $result->objects->first;
			ref $meta->hooks eq ref [] and ref $meta->api eq ref [];
			}, 'has the hooks and api lists' );
	};

=item * get the API root

Without a token, Ghojo gets the URL templates at the root of the API.

=cut

subtest 'get the API root' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->can_call_ok( 'meta_root' )
		->call_ok( 'meta_root' )
		->success_isa_ok( 'Ghojo::Type::Meta::Root' )
		->interstitial( sub ( $ghojo, $result ) {
			my $root = $result->objects->first;
			$root->repository_url eq 'https://api.github.com/repos/{owner}/{repo}';
			}, 'has the repository URL template' );
	};

=item * plain text

Without a token, Ghojo gets the Zen of GitHub and the octocat. This is a
TODO test: the engine only handles a JSON object response yet.

=cut

subtest 'plain text' => sub {
	TODO: {
		local $TODO = 'the engine does not handle a plain text response yet';

		Local::Test::Ghojo->new
			->ghojo_ok

			->can_call_ok( 'meta_get_zen' )
			->call_ok( 'meta_get_zen' )
			->success_isa_ok( 'Ghojo::Type::Value::Raw' )

			->can_call_ok( 'meta_get_octocat' )
			->call_ok( 'meta_get_octocat' )
			->success_isa_ok( 'Ghojo::Type::Value::Raw' );
		}
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Meta>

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
