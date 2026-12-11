#!perl

=encoding utf8

=head1 NAME

secret_scanning.t - test Ghojo::Plumbing::SecretScanning

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::SecretScanning>, then send each implemented
operation to an organization or repository that doesn't exist.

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

my $class = 'Ghojo::Plumbing::SecretScanning';

my $owner        = 'briandfoy';
my $missing_repo = 'ghojo-no-such-repo';
my $missing_org  = 'ghojo-no-such-org';

my $patterns = [ { name => 'Ghojo test pattern', pattern => 'ghojo_[a-z]{8}' } ];

my $doomed_patterns = [ { pattern_id => 1 } ];

my $pattern_version = 'ghojo0no0such0version';

my $custom_pattern = 'Ghojo::Type::SecretScanning::CustomPattern';

my %implemented = (
	'secret-scanning/bulk-create-org-custom-patterns'  => [ 'POST /orgs/{org}/secret-scanning/custom-patterns', $custom_pattern ],
	'secret-scanning/bulk-create-repo-custom-patterns' => [ 'POST /repos/{owner}/{repo}/secret-scanning/custom-patterns', $custom_pattern ],
	'secret-scanning/bulk-delete-org-custom-patterns'  => [ 'DELETE /orgs/{org}/secret-scanning/custom-patterns', undef ],
	'secret-scanning/bulk-delete-repo-custom-patterns' => [ 'DELETE /repos/{owner}/{repo}/secret-scanning/custom-patterns', undef ],
	'secret-scanning/create-push-protection-bypass'    => [ 'POST /repos/{owner}/{repo}/secret-scanning/push-protection-bypasses', 'Ghojo::Type::Repository::SecretScanningPushProtectionBypass' ],
	'secret-scanning/update-alert'                     => [ 'PATCH /repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}', 'Ghojo::Type::Repository::SecretScanningAlert' ],
	'secret-scanning/update-org-custom-pattern'        => [ 'PATCH /orgs/{org}/secret-scanning/custom-patterns/{pattern_id}', $custom_pattern ],
	'secret-scanning/update-org-pattern-configs'       => [ 'PATCH /orgs/{org}/secret-scanning/pattern-configurations', 'Ghojo::Type::Organization::SecretScanningPatternConfiguration' ],
	'secret-scanning/update-repo-custom-pattern'       => [ 'PATCH /repos/{owner}/{repo}/secret-scanning/custom-patterns/{pattern_id}', $custom_pattern ],
	);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

my %any_of = (
	'secret-scanning/update-alert'               => [ [ 'state' ], [ 'assignee' ], [ 'validity' ] ],
	'secret-scanning/update-org-custom-pattern'  => [ [ 'pattern' ], [ 'start_delimiter' ], [ 'end_delimiter' ], [ 'must_match' ], [ 'must_not_match' ] ],
	'secret-scanning/update-repo-custom-pattern' => [ [ 'pattern' ], [ 'start_delimiter' ], [ 'end_delimiter' ], [ 'must_match' ], [ 'must_not_match' ] ],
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

The table has all 17 operations whose C<operationId> starts with
C<secret-scanning/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 17, 'has 17 operations';
	is scalar( grep { ! m{\Asecret-scanning/} } @operations ), 0, 'every one is a secret-scanning operation';
	};

=item * implemented

Each of the 9 implemented operations has its method and path, every
key of a full entry, what it returns, and a C<secret-scanning> doc link
pinned to the API version. It doesn't come in pages, and it lists each
placeholder in its path as a required path parameter. Only updating an
alert and updating a custom pattern have C<any_of>, which adds that
key to the entry.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, ( $any_of{$id} ? 'any_of' : () ) ], "$id has every key";
		is_deeply $endpoint->{any_of}, $any_of{$id}, "$id any_of";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/secret-scanning/\S+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

The two bulk creates succeed with a 201, the two bulk deletes with a
204, and creating a push protection bypass and the updates with a 200.

=cut

subtest 'success' => sub {
	my %success = (
		'secret-scanning/bulk-create-org-custom-patterns'  => [ 201 ],
		'secret-scanning/bulk-create-repo-custom-patterns' => [ 201 ],
		'secret-scanning/bulk-delete-org-custom-patterns'  => [ 204 ],
		'secret-scanning/bulk-delete-repo-custom-patterns' => [ 204 ],
		'secret-scanning/create-push-protection-bypass'    => [ 200 ],
		'secret-scanning/update-alert'                     => [ 200 ],
		'secret-scanning/update-org-custom-pattern'        => [ 200 ],
		'secret-scanning/update-org-pattern-configs'       => [ 200 ],
		'secret-scanning/update-repo-custom-pattern'       => [ 200 ],
		);

	foreach my $id ( sort keys %success ) {
		is_deeply $class->endpoints->{$id}{success}, $success{$id}, "$id success statuses";
		}
	};

=item * body parameters

Each implemented operation lists what goes in its body, and which of
those it requires.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'secret-scanning/bulk-create-org-custom-patterns'  => [ qw(patterns) ],
		'secret-scanning/bulk-create-repo-custom-patterns' => [ qw(patterns) ],
		'secret-scanning/bulk-delete-org-custom-patterns'  => [ qw(patterns post_delete_action) ],
		'secret-scanning/bulk-delete-repo-custom-patterns' => [ qw(patterns post_delete_action) ],
		'secret-scanning/create-push-protection-bypass'    => [ qw(reason placeholder_id) ],
		'secret-scanning/update-alert'                     => [ qw(state resolution resolution_comment assignee validity) ],
		'secret-scanning/update-org-custom-pattern'        => [ qw(pattern start_delimiter end_delimiter must_match must_not_match custom_pattern_version) ],
		'secret-scanning/update-org-pattern-configs'       => [ qw(pattern_config_version provider_pattern_settings custom_pattern_settings) ],
		'secret-scanning/update-repo-custom-pattern'       => [ qw(pattern start_delimiter end_delimiter must_match must_not_match custom_pattern_version) ],
		);

	my %required = (
		'secret-scanning/bulk-create-org-custom-patterns'  => [ qw(patterns) ],
		'secret-scanning/bulk-create-repo-custom-patterns' => [ qw(patterns) ],
		'secret-scanning/bulk-delete-org-custom-patterns'  => [ qw(patterns) ],
		'secret-scanning/bulk-delete-repo-custom-patterns' => [ qw(patterns) ],
		'secret-scanning/create-push-protection-bypass'    => [ qw(reason placeholder_id) ],
		'secret-scanning/update-alert'                     => [],
		'secret-scanning/update-org-custom-pattern'        => [ qw(custom_pattern_version) ],
		'secret-scanning/update-org-pattern-configs'       => [],
		'secret-scanning/update-repo-custom-pattern'       => [ qw(custom_pattern_version) ],
		);

	foreach my $id ( sort keys %body ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id}, "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $required{$id}, "$id required body parameters";
		}
	};

=item * scopes

Each implemented operation needs the classic scope GitHub names for
it.

=cut

subtest 'scopes' => sub {
	my %scopes = (
		'secret-scanning/bulk-create-org-custom-patterns'  => [ 'write:org' ],
		'secret-scanning/bulk-create-repo-custom-patterns' => [ 'repo' ],
		'secret-scanning/bulk-delete-org-custom-patterns'  => [ 'write:org' ],
		'secret-scanning/bulk-delete-repo-custom-patterns' => [ 'repo' ],
		'secret-scanning/create-push-protection-bypass'    => [ 'repo' ],
		'secret-scanning/update-alert'                     => [ 'repo', 'security_events' ],
		'secret-scanning/update-org-custom-pattern'        => [ 'write:org' ],
		'secret-scanning/update-org-pattern-configs'       => [ 'write:org' ],
		'secret-scanning/update-repo-custom-pattern'       => [ 'repo' ],
		);

	foreach my $id ( sort keys %scopes ) {
		is_deeply $class->endpoints->{$id}{scopes}, $scopes{$id}, "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a C<secret-scanning> doc link pinned to the API version, and
it lists each placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 8, 'has 8 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/secret-scanning/\S+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * list keys

The two bulk creates wrap the created patterns in an object under
C<created_patterns>, and don't come in pages.

=cut

subtest 'list keys' => sub {
	my %list_keys = (
		'secret-scanning/bulk-create-org-custom-patterns'  => 'created_patterns',
		'secret-scanning/bulk-create-repo-custom-patterns' => 'created_patterns',
		);

	foreach my $id ( sort keys %list_keys ) {
		my $endpoint = $class->endpoints->{$id};
		ok ! $endpoint->{pages}, "$id does not page";
		is $endpoint->{list_key}, $list_keys{$id}, "$id list_key";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::SecretScanning';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( secret_scanning_get_alert => owner => 'briandfoy', repo => 'ghojo', alert_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing values

Each implemented operation called without one of its required body
values, or without one of its C<any_of> sets, returns a
L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing values' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( secret_scanning_bulk_create_org_custom_patterns => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( secret_scanning_bulk_create_repo_custom_patterns => owner => $owner, repo => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( secret_scanning_bulk_delete_org_custom_patterns => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( secret_scanning_bulk_delete_repo_custom_patterns => owner => $owner, repo => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( secret_scanning_create_push_protection_bypass => owner => $owner, repo => $missing_repo, placeholder_id => 'ghojo0no0such0placeholder' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( secret_scanning_create_push_protection_bypass => owner => $owner, repo => $missing_repo, reason => 'used_in_tests' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( secret_scanning_update_alert => owner => $owner, repo => $missing_repo, alert_number => 1, resolution_comment => 'Ghojo test' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( secret_scanning_update_org_custom_pattern => org => $missing_org, pattern_id => 1, pattern => 'ghojo_[a-z]{8}' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( secret_scanning_update_org_custom_pattern => org => $missing_org, pattern_id => 1, custom_pattern_version => $pattern_version )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( secret_scanning_update_repo_custom_pattern => owner => $owner, repo => $missing_repo, pattern_id => 1, pattern => 'ghojo_[a-z]{8}' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( secret_scanning_update_repo_custom_pattern => owner => $owner, repo => $missing_repo, pattern_id => 1, custom_pattern_version => $pattern_version )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, each implemented operation sent to an organization or
repository that doesn't exist gets a 404, and changes nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'secret_scanning_bulk_create_org_custom_patterns' )
		->call_ok( secret_scanning_bulk_create_org_custom_patterns => org => $missing_org, patterns => $patterns )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'secret_scanning_bulk_create_repo_custom_patterns' )
		->call_ok( secret_scanning_bulk_create_repo_custom_patterns => owner => $owner, repo => $missing_repo, patterns => $patterns )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'secret_scanning_bulk_delete_org_custom_patterns' )
		->call_ok( secret_scanning_bulk_delete_org_custom_patterns => org => $missing_org, patterns => $doomed_patterns )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'secret_scanning_bulk_delete_repo_custom_patterns' )
		->call_ok( secret_scanning_bulk_delete_repo_custom_patterns => owner => $owner, repo => $missing_repo, patterns => $doomed_patterns )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'secret_scanning_create_push_protection_bypass' )
		->call_ok( secret_scanning_create_push_protection_bypass => owner => $owner, repo => $missing_repo, reason => 'used_in_tests', placeholder_id => 'ghojo0no0such0placeholder' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'secret_scanning_update_alert' )
		->call_ok( secret_scanning_update_alert => owner => $owner, repo => $missing_repo, alert_number => 1, state => 'open' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'secret_scanning_update_org_custom_pattern' )
		->call_ok( secret_scanning_update_org_custom_pattern => org => $missing_org, pattern_id => 1, custom_pattern_version => $pattern_version, pattern => 'ghojo_[a-z]{8}' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'secret_scanning_update_org_pattern_configs' )
		->call_ok( secret_scanning_update_org_pattern_configs => org => $missing_org, pattern_config_version => $pattern_version )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'secret_scanning_update_repo_custom_pattern' )
		->call_ok( secret_scanning_update_repo_custom_pattern => owner => $owner, repo => $missing_repo, pattern_id => 1, custom_pattern_version => $pattern_version, pattern => 'ghojo_[a-z]{8}' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::SecretScanning>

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
