#!perl

=encoding utf8

=head1 NAME

teams.t - test Ghojo::Plumbing::Teams

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Teams>, then
send the implemented operation to an organization that doesn't exist.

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

my $class = 'Ghojo::Plumbing::Teams';

my $missing_org = 'ghojo-no-such-org';

my %implemented = (
	'teams/create' => [ 'POST /orgs/{org}/teams', 'Ghojo::Type::Organization::Team' ],
	);

my %private_scopes = (
	'teams/check-permissions-for-repo-in-org' => [ 'repo', 'admin:org' ],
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

The table has all 32 operations whose C<operationId> starts with
C<teams/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 32, 'has 32 operations';
	is scalar( grep { ! m{\Ateams/} } @operations ), 0, 'every one is a teams operation';
	};

=item * implemented

The implemented operation has its method and path, every key of a
full entry, what it returns, and a C<teams> doc link pinned to the API
version. It doesn't come in pages, and it lists each placeholder in its
path as a required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/teams/\w+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Creating a team succeeds with a 201 and a JSON body.

=cut

subtest 'success' => sub {
	my $endpoint = $class->endpoints->{'teams/create'};
	is_deeply $endpoint->{success}, [ 201 ], 'teams/create success statuses';
	is_deeply $endpoint->{media_types}, { 201 => [ 'application/json' ] }, 'teams/create media types';
	};

=item * body parameters

Creating a team sends its settings in the body, and requires only
C<name>.

=cut

subtest 'body parameters' => sub {
	my @body = grep { $_->{in} eq 'body' } $class->endpoints->{'teams/create'}{parameters}->@*;

	is_deeply
		[ map { $_->{name} } @body ],
		[ qw(name description maintainers repo_names privacy notification_setting parent_team_id parent_team_slug) ],
		'teams/create body parameters';

	is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], [ qw(name) ], 'teams/create required body parameters';
	};

=item * scopes

GitHub names no scope for creating a team.

=cut

subtest 'scopes' => sub {
	is_deeply $class->endpoints->{'teams/create'}{scopes}, [], 'teams/create scopes';
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a C<teams> doc link pinned to the API version, and it lists
each placeholder in its path as a required path parameter. Only
checking a team's permissions for a repository has C<private_scopes>,
which adds that key to the entry.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 31, 'has 31 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub', ( $private_scopes{$id} ? 'private_scopes' : () ) ], "$id has every key and stub";
		is_deeply $endpoint->{private_scopes}, $private_scopes{$id}, "$id private_scopes";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/teams/\w+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * yes-or-no checks

The three checks answer yes or no with their status, so a 404 is a
success. The two permission checks can also answer with a 200 holding
the repository.

=cut

subtest 'yes-or-no checks' => sub {
	my %success = (
		'teams/check-permissions-for-repo-in-org' => [ 200, 204, 404 ],
		'teams/check-permissions-for-repo-legacy' => [ 200, 204, 404 ],
		'teams/get-member-legacy'                 => [ 204, 404 ],
		);

	foreach my $id ( sort keys %success ) {
		my $endpoint = $class->endpoints->{$id};
		is $endpoint->{returns}, 'boolean', "$id returns a boolean";
		is_deeply $endpoint->{success}, $success{$id}, "$id success statuses";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Teams';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( teams_get_by_name => org => 'github', team_slug => 'justice-league' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing values

Creating a team without a C<name> returns a L<Ghojo::Error::Validation>
and sends nothing.

=cut

subtest 'missing values' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( teams_create => org => $missing_org, description => 'no name' )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, creating a team in an organization that doesn't exist
gets a 404, and changes nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok
		->can_call_ok( 'teams_create' )
		->call_ok( teams_create => org => $missing_org, name => 'ghojo-no-such-team' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Teams>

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
