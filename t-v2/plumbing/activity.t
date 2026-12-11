#!perl

=encoding utf8

=head1 NAME

activity.t - test Ghojo::Plumbing::Activity

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Activity>,
then send the delete operations that name a repository to a repository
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

my $class = 'Ghojo::Plumbing::Activity';

my $missing_owner = 'briandfoy';
my $missing_repo  = 'ghojo-no-such-repo';

my %implemented = (
	'activity/delete-repo-subscription'           => 'DELETE /repos/{owner}/{repo}/subscription',
	'activity/delete-thread-subscription'         => 'DELETE /notifications/threads/{thread_id}/subscription',
	'activity/mark-thread-as-done'                => 'DELETE /notifications/threads/{thread_id}',
	'activity/unstar-repo-for-authenticated-user' => 'DELETE /user/starred/{owner}/{repo}',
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

The table has all 34 operations whose C<operationId> starts with
C<activity/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 34, 'has 34 operations';
	is scalar( grep { ! m{\Aactivity/} } @operations ), 0, 'every one is an activity operation';
	};

=item * implemented

The four delete operations are implemented. Each has its method and
path, every key of a full entry and no C<stub>, returns no type, has
an C<activity> doc link pinned to the API version, and lists each
placeholder in its path as a required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $implemented{$id}, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		ok ! $endpoint->{stub}, "$id isn't a stub";
		ok ! defined $endpoint->{returns}, "$id returns no type";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/activity/\w+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * stubs

The other 30 operations are stubs. Each has every key of a full entry
and C<stub>, an C<activity> doc link pinned to the API version, and it
lists each placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 30, 'has 30 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/activity/\w+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * starred check

Checking whether the token user starred a repository answers yes or
no with its status, so a 404 is a success.

=cut

subtest 'starred check' => sub {
	my $endpoint = $class->endpoints->{'activity/check-repo-is-starred-by-authenticated-user'};
	is $endpoint->{returns}, 'boolean', 'returns a boolean';
	is_deeply $endpoint->{success}, [ 204, 304, 404 ], 'success statuses';
	};

=item * success

Each delete operation succeeds with a 204 and no body. Deleting a
thread subscription and unstarring a repository may also answer 304
with no body.

=cut

subtest 'success' => sub {
	my %success = (
		'activity/delete-repo-subscription'           => [ 204 ],
		'activity/delete-thread-subscription'         => [ 204, 304 ],
		'activity/mark-thread-as-done'                => [ 204 ],
		'activity/unstar-repo-for-authenticated-user' => [ 204, 304 ],
		);

	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply $endpoint->{success}, $success{$id}, "$id success statuses";
		is_deeply
			$endpoint->{media_types},
			{ map { $_ => [] } $success{$id}->@* },
			"$id media types";
		}
	};

=item * body parameters

No delete operation sends a body.

=cut

subtest 'body parameters' => sub {
	foreach my $id ( sort keys %implemented ) {
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@* ],
			[],
			"$id body parameters";
		}
	};

=item * scopes

GitHub names no scope for any delete operation, so none lists one.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, [], "$id scopes";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Activity';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( activity_list_repo_events => owner => 'briandfoy', repo => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * authenticated

With the token, stopping watching and unstarring a repository that
doesn't exist gets a L<Ghojo::Error::NotFound>, so each reaches GitHub
and changes nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	my %where = ( owner => $missing_owner, repo => $missing_repo );

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'activity_delete_repo_subscription' )
		->call_ok( activity_delete_repo_subscription => %where )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'activity_unstar_repo_for_authenticated_user' )
		->call_ok( activity_unstar_repo_for_authenticated_user => %where )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Activity>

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
