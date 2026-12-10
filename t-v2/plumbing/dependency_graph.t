#!perl

=encoding utf8

=head1 NAME

dependency_graph.t - test Ghojo::Plumbing::DependencyGraph

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::DependencyGraph>, then send a snapshot to a
repository that doesn't exist.

The authenticated test uses the token from
L<Local::TestUtils/api_token>, and fails if there is no token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::DependencyGraph';

my $missing_owner = 'briandfoy';
my $missing_repo  = 'ghojo-no-such-repo';

my %implemented = (
	'dependency-graph/create-repository-snapshot' => [ 'POST /repos/{owner}/{repo}/dependency-graph/snapshots', 'Ghojo::Type::Repository::DependencySnapshotResult' ],
	);

my %posts = (
	'dependency-graph/create-repository-snapshot' => {
		success  => [ 201 ],
		body     => [ qw(version job sha ref detector metadata manifests scanned) ],
		required => [ qw(version job sha ref detector scanned) ],
		scopes   => [ 'repo' ],
		},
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

The table has all 5 operations whose C<operationId> starts with
C<dependency-graph/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 5, 'has 5 operations';
	is scalar( grep { ! m{\Adependency-graph/} } @operations ), 0, 'every one is a dependency-graph operation';
	};

=item * implemented

The implemented operation has its method and path, every key of a full
entry, the type it returns, and a C<dependency-graph> doc link pinned
to the API version. It lists each placeholder in its path as a
required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		my( $route, $returns ) = $implemented{$id}->@*;

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/dependency-graph/dependency-submission\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Creating a snapshot succeeds with a 201.

=cut

subtest 'success' => sub {
	foreach my $id ( sort keys %posts ) {
		is_deeply $class->endpoints->{$id}{success}, $posts{$id}{success}, "$id success";
		}
	};

=item * body parameters

The implemented operation lists what goes in its body, in GitHub's
order, and which of those values it requires.

=cut

subtest 'body parameters' => sub {
	foreach my $id ( sort keys %posts ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $posts{$id}{body}, "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $posts{$id}{required}, "$id required body parameters";
		}
	};

=item * scopes

Creating a snapshot needs C<repo>.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %posts ) {
		is_deeply $class->endpoints->{$id}{scopes}, $posts{$id}{scopes}, "$id scopes";
		}
	};

=item * validation

Without a token or the network, a call missing its required body
values fails with L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'validation' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( dependency_graph_create_repository_snapshot => owner => $missing_owner, repo => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a C<dependency-graph> doc link pinned to the API version, and
it lists each placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 4, 'has 4 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/dependency-graph/[\w-]+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * SBOM report fetch

Fetching an SBOM report answers with a redirect to the download or a
202 while GitHub is still making it. Neither response has a body.

=cut

subtest 'SBOM report fetch' => sub {
	my $endpoint = $class->endpoints->{'dependency-graph/fetch-sbom-report'};
	is_deeply $endpoint->{success}, [ 202, 302 ], 'success statuses';
	is_deeply $endpoint->{media_types}, { 202 => [], 302 => [] }, 'no media types';
	is $endpoint->{returns}, undef, 'returns nothing';
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::DependencyGraph';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( dependency_graph_diff_range => owner => 'briandfoy', repo => 'ghojo', basehead => 'master...v2' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * authenticated

With the token, a snapshot sent to a repository that doesn't exist
gets a 404, so nothing changes.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok
		->call_ok( dependency_graph_create_repository_snapshot =>
			owner    => $missing_owner,
			repo     => $missing_repo,
			version  => 0,
			job      => { id => 'ghojo-test', correlator => 'ghojo-test' },
			sha      => 'ddc951f4b1293222421f2c8df679786153acf689',
			ref      => 'refs/heads/main',
			detector => { name => 'ghojo', version => '0.0.1', url => 'https://github.com/briandfoy/ghojo' },
			scanned  => '2026-12-10T00:00:00Z',
			)
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::DependencyGraph>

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
