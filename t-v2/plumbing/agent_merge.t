#!perl

=encoding utf8

=head1 NAME

agent_merge.t - test Ghojo::Plumbing::AgentMerge

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::AgentMerge>. Every operation is a stub, so nothing
contacts GitHub.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::AgentMerge';

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

my %private_scopes = map { $_ => [ 'repo' ] } qw(
	agent-merge/delete-agent-merge-enrollment
	agent-merge/get-agent-merge-enrollment
	agent-merge/put-agent-merge-enrollment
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

The table has all 3 operations whose C<operationId> starts with
C<agent-merge/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 3, 'has 3 operations';
	is scalar( grep { ! m{\Aagent-merge/} } @operations ), 0, 'every one is an agent-merge operation';
	};

=item * stubs

Every operation is a stub. It has every key of a full entry and
C<stub>, a C<pulls/agent-merge> doc link pinned to the API version,
and it lists each placeholder in its path as a required path
parameter. Every operation needs C<public_repo>, and C<repo> as well
for a private repository.

=cut

subtest 'stubs' => sub {
	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub', ( $private_scopes{$id} ? 'private_scopes' : () ) ], "$id has every key and stub";
		is_deeply $endpoint->{scopes}, [ 'public_repo' ], "$id scopes";
		is_deeply $endpoint->{private_scopes}, $private_scopes{$id}, "$id private_scopes";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/pulls/agent-merge\?apiVersion=2026-03-10#}, "$id docs";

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
	require_ok 'Ghojo::Porcelain::AgentMerge';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( agent_merge_get_agent_merge_enrollment => owner => 'briandfoy', repo => 'ghojo', pull_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::AgentMerge>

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
