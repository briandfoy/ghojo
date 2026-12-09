#!perl

=encoding utf8

=head1 NAME

users.t - test Ghojo::Plumbing::Users

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Users>, then
fetch users from GitHub.

The tests that fetch contact GitHub. They look up the real test account
that C<GHOJO_TEST_OWNER> names (see F<t-v2/.env>). The authenticated
ones use the token from L<Local::TestUtils/api_token>, and fail if
there is no token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Ghojo;

my $class = 'Ghojo::Plumbing::Users';
my $owner = $ENV{GHOJO_TEST_OWNER};

my %implemented = (
	'users/get-authenticated' => 'GET /user',
	'users/get-by-id'         => 'GET /user/{account_id}',
	'users/get-by-username'   => 'GET /users/{username}',
	);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

sub check_owner ( $result ) {
	unless( ok $result->is_success, 'is a success' ) {
		diag "$result";
		return;
		}
	my $user = $result->objects->first;
	isa_ok $user, 'Ghojo::Type::User';
	is $user->login, $owner, 'login is the test account';
	ok $user->id > 0, 'has an id';
	isa_ok $user->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	return $user;
	}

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

The table has all 55 operations in GitHub's C<users> category.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 55, 'has 55 operations';
	is scalar( grep { ! m{\Ausers/} } @operations ), 0, 'every one is a users operation';
	};

=item * implemented

Each of the three implemented operations has its method and path, every
key of a full entry, and a C<users> doc link pinned to the API version.
It returns a L<Ghojo::Type::User>, succeeds with a 200, and lists each
placeholder in its path as a required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $implemented{$id}, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, 'Ghojo::Type::User', "$id returns a user";
		ok scalar( grep { $_ == 200 } $endpoint->{success}->@* ), "$id succeeds with 200";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/users/\S+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * stubs

Every other operation is a stub with only its method, path, summary,
and docs.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 52, 'has 52 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ qw(docs method path stub summary) ], "$id has the stub keys";
		ok $endpoint->{stub}, "$id is a stub";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	my $gh = Ghojo->new;
	unless( isa_ok $gh, 'Ghojo' ) {
		diag "$gh";
		return;
		}
	my $result = $gh->users_block( username => 'octocat' );
	ok $result->is_failure, 'users_block is a failure';
	isa_ok $result->errors->first, 'Ghojo::Error::NoMethod';
	};

=item * unauthenticated

Without a token, Ghojo gets the test account by username and by id,
can't find a user that doesn't exist, and can't get the authenticated
user.

=cut

subtest 'unauthenticated' => sub {
	my $gh = Ghojo->new;
	unless( isa_ok $gh, 'Ghojo' ) {
		diag "$gh";
		return;
		}

	my $user = check_owner $gh->users_get_by_username( username => $owner ) or return;
	check_owner $gh->users_get_by_id( account_id => $user->id );

	my $missing = $gh->users_get_by_username( username => 'ghojo-no-such-user-' . time );
	ok $missing->is_failure, 'a missing user is a failure';
	isa_ok $missing->errors->first, 'Ghojo::Error::NotFound';

	my $me = $gh->users_get_authenticated;
	ok $me->is_failure, 'getting the authenticated user is a failure';
	isa_ok $me->errors->first, 'Ghojo::Error::NeedsAuth';
	};

=item * authenticated

With the token, Ghojo gets the authenticated user, which is the test
account, and gets the test account by username and by id.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	my $gh = Ghojo->new( { token => $token } );
	unless( isa_ok $gh, 'Ghojo' ) {
		diag "$gh";
		return;
		}

	my $user = check_owner $gh->users_get_authenticated or return;
	check_owner $gh->users_get_by_username( username => $owner );
	check_owner $gh->users_get_by_id( account_id => $user->id );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Users>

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
