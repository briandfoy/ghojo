#!perl

=encoding utf8

=head1 NAME

agent_merge.t - test Ghojo::Plumbing::AgentMerge

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::AgentMerge>, check that a call missing a body value
sends nothing, then send the implemented operations to a repository
that doesn't exist.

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

my $class = 'Ghojo::Plumbing::AgentMerge';

my $owner        = 'briandfoy';
my $missing_repo = 'ghojo-no-such-repo';

my %implemented = (
	'agent-merge/delete-agent-merge-enrollment' => [ 'DELETE /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge', undef ],
	'agent-merge/put-agent-merge-enrollment'    => [ 'PUT /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge', 'Ghojo::Type::Repository::PullRequest::AgentMerge' ],
	);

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

=item * implemented

Each implemented operation has its method and path, every key of a
full entry and C<private_scopes>, what it returns, and a
C<pulls/agent-merge> doc link pinned to the API version. It doesn't
come in pages, and it lists each placeholder in its path as a required
path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, ( $private_scopes{$id} ? 'private_scopes' : () ) ], "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{stub}, "$id isn't a stub";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/pulls/agent-merge\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Disabling Agent Merge succeeds with a 204 and no body. Turning it on
succeeds with a 201, and changing it with a 200, both with a JSON
body.

=cut

subtest 'success' => sub {
	my %success = (
		'agent-merge/delete-agent-merge-enrollment' => [ 204 ],
		'agent-merge/put-agent-merge-enrollment'    => [ 200, 201 ],
		);

	my %media_types = (
		'agent-merge/delete-agent-merge-enrollment' => { 204 => [] },
		'agent-merge/put-agent-merge-enrollment'    => { 200 => [ 'application/json' ], 201 => [ 'application/json' ] },
		);

	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply $endpoint->{success}, $success{$id}, "$id success statuses";
		is_deeply $endpoint->{media_types}, $media_types{$id}, "$id media types";
		}
	};

=item * body parameters

Disabling Agent Merge sends no body. Turning it on or changing it
sends C<allowed_actions>, which it requires.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'agent-merge/put-agent-merge-enrollment' => [ qw(allowed_actions) ],
		);

	foreach my $id ( sort keys %implemented ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id} // [], "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $body{$id} // [], "$id required body parameters";
		}
	};

=item * scopes

Every operation needs C<public_repo>, and C<repo> as well for a
private repository.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply $endpoint->{scopes}, [ 'public_repo' ], "$id scopes";
		is_deeply $endpoint->{private_scopes}, $private_scopes{$id}, "$id private_scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a C<pulls/agent-merge> doc link pinned to the API version,
and it lists each placeholder in its path as a required path
parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 1, 'has 1 stub';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub', ( $private_scopes{$id} ? 'private_scopes' : () ) ], "$id has every key and stub";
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

=item * missing body values

Without C<allowed_actions>, turning on Agent Merge fails with
L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing body values' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( agent_merge_put_agent_merge_enrollment => owner => $owner, repo => $missing_repo, pull_number => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, turning on or disabling Agent Merge for a pull request
in a repository that doesn't exist gets a 404, and changes nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'agent_merge_put_agent_merge_enrollment' )
		->call_ok( agent_merge_put_agent_merge_enrollment => owner => $owner, repo => $missing_repo, pull_number => 1, allowed_actions => [ 'fix_ci' ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'agent_merge_delete_agent_merge_enrollment' )
		->call_ok( agent_merge_delete_agent_merge_enrollment => owner => $owner, repo => $missing_repo, pull_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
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
