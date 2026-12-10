#!perl

=encoding utf8

=head1 NAME

dependency_graph.t - test Ghojo::Plumbing::DependencyGraph

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::DependencyGraph>. Every operation is a stub, so
nothing contacts GitHub.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::DependencyGraph';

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

=item * stubs

Every operation is a stub. It has every key of a full entry and
C<stub>, a C<dependency-graph> doc link pinned to the API version, and
it lists each placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	foreach my $id ( sort keys $class->endpoints->%* ) {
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
	is_deeply $endpoint->{media_types}, [], 'no media types';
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
