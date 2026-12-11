#!perl

=encoding utf8

=head1 NAME

checks.t - test Ghojo::Plumbing::Checks

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Checks>,
then send the implemented operations to a repository that doesn't
exist.

The tests that contact GitHub change nothing, since the repository
isn't there. They use the token from L<Local::TestUtils/api_token>,
and fail if there is no token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Checks';

my $missing_owner = 'briandfoy';
my $missing_repo  = 'ghojo-no-such-repo';

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

my %implemented = (
	'checks/create'                 => 'POST /repos/{owner}/{repo}/check-runs',
	'checks/create-suite'           => 'POST /repos/{owner}/{repo}/check-suites',
	'checks/rerequest-run'          => 'POST /repos/{owner}/{repo}/check-runs/{check_run_id}/rerequest',
	'checks/rerequest-suite'        => 'POST /repos/{owner}/{repo}/check-suites/{check_suite_id}/rerequest',
	'checks/set-suites-preferences' => 'PATCH /repos/{owner}/{repo}/check-suites/preferences',
	'checks/update'                 => 'PATCH /repos/{owner}/{repo}/check-runs/{check_run_id}',
	);

my %returns = (
	'checks/create'                 => 'Ghojo::Type::Repository::CheckSuite::Run',
	'checks/create-suite'           => 'Ghojo::Type::Repository::CheckSuite',
	'checks/rerequest-run'          => 'empty_object',
	'checks/rerequest-suite'        => 'empty_object',
	'checks/set-suites-preferences' => 'Ghojo::Type::Repository::CheckSuite::Preference',
	'checks/update'                 => 'Ghojo::Type::Repository::CheckSuite::Run',
	);

my %private_scopes = map { $_ => [ 'repo' ] } qw(
	checks/get
	checks/get-suite
	checks/list-annotations
	checks/list-for-ref
	checks/list-for-suite
	checks/list-suites-for-ref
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

The table has all 12 operations whose C<operationId> starts with
C<checks/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 12, 'has 12 operations';
	is scalar( grep { ! m{\Achecks/} } @operations ), 0, 'every one is a checks operation';
	is scalar( grep { $class->endpoints->{$_}{stub} } @operations ), 6, '6 are stubs';
	};

=item * implemented

The four POST and two PATCH operations are implemented. Each has its
method and path, every key of a full entry and no C<stub>, the type it
returns, and a C<checks> doc link pinned to the API version. It lists
each placeholder in its path as a required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $implemented{$id}, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key and no stub";
		is $endpoint->{returns}, $returns{$id}, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/checks/\w+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * stubs

The other operations are stubs. Each has every key of a full entry
and C<stub>, a C<checks> doc link pinned to the API version, and it
lists each placeholder in its path as a required path parameter. An
operation that needs C<repo> only for a private repository has
C<private_scopes>.

=cut

subtest 'stubs' => sub {
	foreach my $id ( sort grep { ! exists $implemented{$_} } keys $class->endpoints->%* ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub', ( $private_scopes{$id} ? 'private_scopes' : () ) ], "$id has every key and stub";
		is_deeply $endpoint->{private_scopes}, $private_scopes{$id}, "$id private_scopes";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/checks/\w+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * list keys

The three lists that GitHub wraps in an object come in pages and name
the key that holds the list.

=cut

subtest 'list keys' => sub {
	my %list_keys = (
		'checks/list-for-ref'        => 'check_runs',
		'checks/list-for-suite'      => 'check_runs',
		'checks/list-suites-for-ref' => 'check_suites',
		);

	foreach my $id ( sort keys %list_keys ) {
		my $endpoint = $class->endpoints->{$id};
		ok $endpoint->{pages}, "$id pages";
		is $endpoint->{list_key}, $list_keys{$id}, "$id list_key";
		}
	};

=item * success

Creating a check run and rerequesting a run or a suite succeed with a
201. Creating a check suite succeeds with a 200 when the suite already
exists, and a 201 when it's new. The other operations succeed with a
200.

=cut

subtest 'success' => sub {
	my %success = (
		'checks/create'          => [ 201 ],
		'checks/create-suite'    => [ 200, 201 ],
		'checks/rerequest-run'   => [ 201 ],
		'checks/rerequest-suite' => [ 201 ],
		);

	foreach my $id ( sort keys $class->endpoints->%* ) {
		is_deeply $class->endpoints->{$id}{success}, $success{$id} // [ 200 ], "$id success";
		}
	};

=item * body parameters

The operations that send a body list what goes in it, in GitHub's
order. Creating a check run requires C<name> and C<head_sha>, and
creating a check suite requires C<head_sha>.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'checks/create'                 => [ qw(name head_sha details_url external_id status started_at conclusion completed_at output actions) ],
		'checks/create-suite'           => [ qw(head_sha) ],
		'checks/set-suites-preferences' => [ qw(auto_trigger_checks) ],
		'checks/update'                 => [ qw(name details_url external_id started_at status conclusion completed_at output actions) ],
		);

	my %required = (
		'checks/create'       => [ qw(name head_sha) ],
		'checks/create-suite' => [ qw(head_sha) ],
		);

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id} // [], "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $required{$id} // [], "$id required body parameters";
		}
	};

=item * scopes

GitHub names no scope that every call of a checks operation needs.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys $class->endpoints->%* ) {
		is_deeply $class->endpoints->{$id}{scopes}, [], "$id scopes";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Checks';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( checks_list_for_ref => owner => 'briandfoy', repo => 'ghojo', ref => 'master' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing body values

Without a body value GitHub requires, creating a check run or a check
suite fails with L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing body values' => sub {
	my %where = ( owner => $missing_owner, repo => $missing_repo );
	my $sha   = '0' x 40;

	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( checks_create => %where, head_sha => $sha )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( checks_create => %where, name => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( checks_create_suite => %where )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, GitHub can't find the repository, so each POST and
PATCH fails with L<Ghojo::Error::NotFound> and changes nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	my %where = ( owner => $missing_owner, repo => $missing_repo );
	my $sha   = '0' x 40;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'checks_create' )
		->call_ok( checks_create => %where, name => 'ghojo', head_sha => $sha )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'checks_create_suite' )
		->call_ok( checks_create_suite => %where, head_sha => $sha )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'checks_rerequest_run' )
		->call_ok( checks_rerequest_run => %where, check_run_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'checks_rerequest_suite' )
		->call_ok( checks_rerequest_suite => %where, check_suite_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'checks_set_suites_preferences' )
		->call_ok( checks_set_suites_preferences => %where, auto_trigger_checks => [ { app_id => 1, setting => true } ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'checks_update' )
		->call_ok( checks_update => %where, check_run_id => 1, name => 'ghojo' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Checks>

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
