#!perl

=encoding utf8

=head1 NAME

pull_request_stacks.t - test Ghojo::Plumbing::PullRequestStacks

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::PullRequestStacks>, then send each implemented
operation to a repository that doesn't exist.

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

my $class = 'Ghojo::Plumbing::PullRequestStacks';

my $owner        = 'briandfoy';
my $missing_repo = 'ghojo-no-such-repo';

my $stack = 'Ghojo::Type::Repository::PullRequest::Stack';

my %implemented = (
	'pull-request-stacks/add'     => [ 'POST /repos/{owner}/{repo}/stacks/{stack_number}/add', $stack ],
	'pull-request-stacks/create'  => [ 'POST /repos/{owner}/{repo}/stacks', $stack ],
	'pull-request-stacks/unstack' => [ 'POST /repos/{owner}/{repo}/stacks/{stack_number}/unstack', $stack ],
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
C<pull-request-stacks/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 5, 'has 5 operations';
	is scalar( grep { ! m{\Apull-request-stacks/} } @operations ), 0, 'every one is a pull-request-stacks operation';
	};

=item * implemented

Each of the 3 implemented operations has its method and path, every
key of a full entry, what it returns, and a C<pulls/stacks> doc link
pinned to the API version. It doesn't come in pages, and it lists each
placeholder in its path as a required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/pulls/stacks\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Adding to a stack succeeds with a 200, and creating one with a 201.
Taking the pull requests out of a stack answers 200 with the stack
when some remain, or 204 with no body when none remain.

=cut

subtest 'success' => sub {
	my %success = (
		'pull-request-stacks/add'     => [ 200 ],
		'pull-request-stacks/create'  => [ 201 ],
		'pull-request-stacks/unstack' => [ 200, 204 ],
		);

	foreach my $id ( sort keys %success ) {
		is_deeply $class->endpoints->{$id}{success}, $success{$id}, "$id success statuses";
		}

	is_deeply $class->endpoints->{'pull-request-stacks/unstack'}{media_types}{204}, [], 'pull-request-stacks/unstack 204 has no media type';
	};

=item * body parameters

Adding to a stack and creating one require C<pull_requests> in the
body. Taking the pull requests out of a stack sends no body.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'pull-request-stacks/add'     => [ qw(pull_requests) ],
		'pull-request-stacks/create'  => [ qw(pull_requests) ],
		'pull-request-stacks/unstack' => [],
		);

	foreach my $id ( sort keys %body ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id}, "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $body{$id}, "$id required body parameters";
		}
	};

=item * scopes

GitHub names no scope for any implemented operation, so none lists
one.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, [], "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a C<pulls/stacks> doc link pinned to the API version, and it
lists each placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 2, 'has 2 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/pulls/stacks\?apiVersion=2026-03-10#}, "$id docs";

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
	require_ok 'Ghojo::Porcelain::PullRequestStacks';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( pull_request_stacks_list => owner => 'briandfoy', repo => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing values

Adding to a stack or creating one without C<pull_requests> returns a
L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing values' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( pull_request_stacks_add => owner => $owner, repo => $missing_repo, stack_number => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( pull_request_stacks_create => owner => $owner, repo => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, each implemented operation sent to a repository that
doesn't exist gets a 404, and changes nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'pull_request_stacks_add' )
		->call_ok( pull_request_stacks_add => owner => $owner, repo => $missing_repo, stack_number => 1, pull_requests => [ 2 ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'pull_request_stacks_create' )
		->call_ok( pull_request_stacks_create => owner => $owner, repo => $missing_repo, pull_requests => [ 1, 2 ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'pull_request_stacks_unstack' )
		->call_ok( pull_request_stacks_unstack => owner => $owner, repo => $missing_repo, stack_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::PullRequestStacks>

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
