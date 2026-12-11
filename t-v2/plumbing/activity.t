#!perl

=encoding utf8

=head1 NAME

activity.t - test Ghojo::Plumbing::Activity

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Activity>,
then send the delete and put operations that name a repository to a
repository that doesn't exist.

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
	'activity/mark-notifications-as-read'         => 'PUT /notifications',
	'activity/mark-repo-notifications-as-read'    => 'PUT /repos/{owner}/{repo}/notifications',
	'activity/mark-thread-as-done'                => 'DELETE /notifications/threads/{thread_id}',
	'activity/mark-thread-as-read'                => 'PATCH /notifications/threads/{thread_id}',
	'activity/set-repo-subscription'              => 'PUT /repos/{owner}/{repo}/subscription',
	'activity/set-thread-subscription'            => 'PUT /notifications/threads/{thread_id}/subscription',
	'activity/star-repo-for-authenticated-user'   => 'PUT /user/starred/{owner}/{repo}',
	'activity/unstar-repo-for-authenticated-user' => 'DELETE /user/starred/{owner}/{repo}',
	);

my %returns = (
	'activity/mark-notifications-as-read'      => 'Ghojo::Type::User::Notification::MarkAsReadResult',
	'activity/mark-repo-notifications-as-read' => 'Ghojo::Type::User::Notification::MarkAsReadResult',
	'activity/set-repo-subscription'           => 'Ghojo::Type::Repository::Subscription',
	'activity/set-thread-subscription'         => 'Ghojo::Type::User::Notification::Subscription',
	);

my %accept = (
	'activity/list-repos-starred-by-authenticated-user' => [ 'application/vnd.github.v3.star+json' ],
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

The four delete operations, five put operations, and one patch
operation are implemented.
Each has its method and path, every key of a full entry and no
C<stub>, and the type it returns, if any. Each has an C<activity> doc
link pinned to the API version, and lists each placeholder in its path
as a required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $implemented{$id}, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		ok ! $endpoint->{stub}, "$id isn't a stub";
		is $endpoint->{returns}, $returns{$id}, "$id returns";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/activity/\w+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * stubs

The other 24 operations are stubs. Each has every key of a full entry
and C<stub>, an C<activity> doc link pinned to the API version, and it
lists each placeholder in its path as a required path parameter. Only
listing the repositories the token user starred has C<accept>, which
adds that key to the entry.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 24, 'has 24 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub', ( $accept{$id} ? 'accept' : () ) ], "$id has every key and stub";
		is_deeply $endpoint->{accept}, $accept{$id}, "$id accept";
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

Each delete operation and starring a repository succeed with a 204
and no body. Setting a repository or thread subscription succeeds with
a 200 and a JSON body. Deleting or setting a thread subscription and
starring or unstarring a repository may also answer 304 with no body.
Marking notifications as read succeeds with a 202 and a JSON body when
GitHub marks them later, or a 205 with no body; marking all of them
may also answer 304 with no body. Marking a thread as read succeeds
with a 205 or a 304, both with no body.

=cut

subtest 'success' => sub {
	my %media_types = (
		'activity/delete-repo-subscription'           => { 204 => [] },
		'activity/delete-thread-subscription'         => { 204 => [], 304 => [] },
		'activity/mark-notifications-as-read'         => { 202 => [ 'application/json' ], 205 => [], 304 => [] },
		'activity/mark-repo-notifications-as-read'    => { 202 => [ 'application/json' ], 205 => [] },
		'activity/mark-thread-as-done'                => { 204 => [] },
		'activity/mark-thread-as-read'                => { 205 => [], 304 => [] },
		'activity/set-repo-subscription'              => { 200 => [ 'application/json' ] },
		'activity/set-thread-subscription'            => { 200 => [ 'application/json' ], 304 => [] },
		'activity/star-repo-for-authenticated-user'   => { 204 => [], 304 => [] },
		'activity/unstar-repo-for-authenticated-user' => { 204 => [], 304 => [] },
		);

	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply $endpoint->{success}, [ sort { $a <=> $b } keys $media_types{$id}->%* ], "$id success statuses";
		is_deeply $endpoint->{media_types}, $media_types{$id}, "$id media types";
		}
	};

=item * body parameters

Setting a repository subscription sends the optional C<subscribed>
and C<ignored>, and setting a thread subscription sends the optional
C<ignored>. Marking notifications as read sends the optional
C<last_read_at> and C<read>, and marking a repository's sends the
optional C<last_read_at>. No other implemented operation sends a body.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'activity/mark-notifications-as-read'      => [ qw(last_read_at read) ],
		'activity/mark-repo-notifications-as-read' => [ qw(last_read_at) ],
		'activity/set-repo-subscription'           => [ qw(subscribed ignored) ],
		'activity/set-thread-subscription'         => [ qw(ignored) ],
		);

	foreach my $id ( sort keys %implemented ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id} // [], "$id body parameters";
		is scalar( grep { $_->{required} } @body ), 0, "$id requires no body parameter";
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

With the token, watching, stopping watching, starring and unstarring a
repository that doesn't exist, and marking its notifications as read,
gets a L<Ghojo::Error::NotFound>, so each reaches GitHub and changes
nothing. Marking all the token user's notifications as read would
change them, so it has no live test. Neither has marking a thread as
read, since GitHub documents no 404 for a thread that doesn't exist.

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

		->can_call_ok( 'activity_mark_repo_notifications_as_read' )
		->call_ok( activity_mark_repo_notifications_as_read => %where )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'activity_set_repo_subscription' )
		->call_ok( activity_set_repo_subscription => %where, subscribed => true )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'activity_star_repo_for_authenticated_user' )
		->call_ok( activity_star_repo_for_authenticated_user => %where )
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
