#!perl

=encoding utf8

=head1 NAME

code_scanning.t - test Ghojo::Plumbing::CodeScanning

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::CodeScanning>, check that Ghojo refuses calls that
leave out what an operation needs, then ask GitHub to do code
scanning work in a repository or organization that doesn't exist.

The tests that ask GitHub change nothing, since their target doesn't
exist. They use the token from L<Local::TestUtils/api_token>, and fail
if there is no token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::CodeScanning';

my $owner        = 'briandfoy';
my $missing_repo = 'ghojo-no-such-repo';
my $missing_org  = 'ghojo-no-such-org';

my %implemented = (
	'code-scanning/commit-autofix'                    => [ 'POST /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/autofix/commits', 'Ghojo::Type::Repository::CodeScanningAlert::AutofixCommits' ],
	'code-scanning/create-autofix'                    => [ 'POST /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/autofix',         'Ghojo::Type::Repository::CodeScanningAlert::Autofix' ],
	'code-scanning/create-variant-analysis'           => [ 'POST /repos/{owner}/{repo}/code-scanning/codeql/variant-analyses',               'Ghojo::Type::Repository::VariantAnalysis' ],
	'code-scanning/delete-analysis'                   => [ 'DELETE /repos/{owner}/{repo}/code-scanning/analyses/{analysis_id}',              'Ghojo::Type::Repository::CodeScanningAnalysis::Deletion' ],
	'code-scanning/delete-codeql-database'            => [ 'DELETE /repos/{owner}/{repo}/code-scanning/codeql/databases/{language}',         undef ],
	'code-scanning/update-ai-scan-enablement'         => [ 'PATCH /repos/{owner}/{repo}/code-scanning/ai-scan',                              'Ghojo::Type::CodeScanning::AiScanEnablement' ],
	'code-scanning/update-ai-scan-enablement-for-org' => [ 'PATCH /orgs/{org}/code-scanning/ai-scan',                                        'Ghojo::Type::CodeScanning::AiScanOrgSettings' ],
	'code-scanning/update-alert'                      => [ 'PATCH /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}',                'Ghojo::Type::Repository::CodeScanningAlert' ],
	'code-scanning/update-default-setup'              => [ 'PATCH /repos/{owner}/{repo}/code-scanning/default-setup',                        'Ghojo::Type::Repository::CodeScanningDefaultSetup::UpdateResponse' ],
	'code-scanning/upload-sarif'                      => [ 'POST /repos/{owner}/{repo}/code-scanning/sarifs',                                'Ghojo::Type::Repository::CodeScanningSarifsReceipt' ],
	);

my %query = (
	'code-scanning/delete-analysis' => [ 'confirm_delete' ],
	);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

my %any_of = (
	'code-scanning/update-ai-scan-enablement'         => [ [ 'pr_scan' ], [ 'repository_scan' ] ],
	'code-scanning/update-ai-scan-enablement-for-org' => [ [ 'pr_scan' ], [ 'repository_scan' ] ],
	'code-scanning/update-alert'                      => [ [ 'state' ], [ 'assignees' ] ],
	);

my %one_of = (
	'code-scanning/create-variant-analysis' => [ [ 'repositories' ], [ 'repository_lists' ], [ 'repository_owners' ] ],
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

The table has all 25 operations whose C<operationId> starts with
C<code-scanning/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 25, 'has 25 operations';
	is scalar( grep { ! m{\Acode-scanning/} } @operations ), 0, 'every one is a code-scanning operation';
	};

=item * implemented

Each of the ten implemented operations has its method and path,
every key of a full entry, the type it returns (if any), and a
C<code-scanning> doc link pinned to the API version. It lists each
placeholder in its path as a required path parameter, and every
parameter goes in the path, the query or the body. Only deleting an
analysis takes a query parameter, C<confirm_delete>. Only creating a
variant analysis has C<one_of>, and only updating an alert and the two
AI Scan updates have C<any_of>, which add those keys to the entry.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		my( $method_path, $returns ) = $implemented{$id}->@*;

		is "$endpoint->{method} $endpoint->{path}", $method_path, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, ( $any_of{$id} ? 'any_of' : () ), ( $one_of{$id} ? 'one_of' : () ) ], "$id has every key";
		is_deeply $endpoint->{any_of}, $any_of{$id}, "$id any_of";
		is_deeply $endpoint->{one_of}, $one_of{$id}, "$id one_of";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		is $endpoint->{list_key}, undef, "$id list_key";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/code-scanning/code-scanning\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'query' } $endpoint->{parameters}->@* ],
			$query{$id} // [],
			"$id query parameters";
		is scalar( grep { $_->{in} ne 'path' and $_->{in} ne 'query' and $_->{in} ne 'body' } $endpoint->{parameters}->@* ), 0,
			"$id parameters go in the path, the query or the body";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a C<code-scanning> doc link pinned to the API version, and
it lists each placeholder in its path as a required path parameter.
No stub has C<any_of> or C<one_of>.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 15, 'has 15 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub', ( $any_of{$id} ? 'any_of' : () ), ( $one_of{$id} ? 'one_of' : () ) ], "$id has every key and stub";
		is_deeply $endpoint->{any_of}, $any_of{$id}, "$id any_of";
		is_deeply $endpoint->{one_of}, $one_of{$id}, "$id one_of";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/code-scanning/code-scanning\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Committing an autofix and creating a variant analysis succeed with a
201. Creating an autofix succeeds with a 200 when the alert already
has one, or a 202 when GitHub makes it later. Uploading SARIF succeeds
with a 202, since GitHub processes it later. Deleting an analysis,
updating an alert and the two AI Scan updates succeed with a 200.
Updating the default setup succeeds with a 200, or a 202 when GitHub
starts a run to apply it later. Every success holds JSON, except
deleting a CodeQL database, which succeeds with a 204 and no body.

=cut

subtest 'success' => sub {
	my %success = (
		'code-scanning/commit-autofix'                    => [ 201 ],
		'code-scanning/create-autofix'                    => [ 200, 202 ],
		'code-scanning/create-variant-analysis'           => [ 201 ],
		'code-scanning/delete-analysis'                   => [ 200 ],
		'code-scanning/delete-codeql-database'            => [ 204 ],
		'code-scanning/update-ai-scan-enablement'         => [ 200 ],
		'code-scanning/update-ai-scan-enablement-for-org' => [ 200 ],
		'code-scanning/update-alert'                      => [ 200 ],
		'code-scanning/update-default-setup'              => [ 200, 202 ],
		'code-scanning/upload-sarif'                      => [ 202 ],
		);

	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply $endpoint->{success}, $success{$id}, "$id success";
		is_deeply $endpoint->{media_types}, { map { $_ => ( $_ == 204 ? [] : [ 'application/json' ] ) } $success{$id}->@* }, "$id media types";
		}
	};

=item * body parameters

Each implemented operation lists what goes in its body, and requires
the values GitHub requires. Creating an autofix and the two deletes
send no body. The four updates require no single body value; updating
an alert and the two AI Scan updates need at least one of their
C<any_of> sets instead.

=cut

subtest 'body parameters' => sub {
	my %body = (
		'code-scanning/commit-autofix'                    => [ qw(target_ref message) ],
		'code-scanning/create-autofix'                    => [],
		'code-scanning/create-variant-analysis'           => [ qw(language query_pack repositories repository_lists repository_owners) ],
		'code-scanning/delete-analysis'                   => [],
		'code-scanning/delete-codeql-database'            => [],
		'code-scanning/update-ai-scan-enablement'         => [ qw(pr_scan repository_scan) ],
		'code-scanning/update-ai-scan-enablement-for-org' => [ qw(pr_scan repository_scan) ],
		'code-scanning/update-alert'                      => [ qw(state dismissed_reason dismissed_comment create_request assignees) ],
		'code-scanning/update-default-setup'              => [ qw(state runner_type runner_label query_suite threat_model languages) ],
		'code-scanning/upload-sarif'                      => [ qw(commit_sha ref sarif checkout_uri started_at tool_name validate) ],
		);

	my %required = (
		'code-scanning/commit-autofix'                    => [],
		'code-scanning/create-autofix'                    => [],
		'code-scanning/create-variant-analysis'           => [ qw(language query_pack) ],
		'code-scanning/delete-analysis'                   => [],
		'code-scanning/delete-codeql-database'            => [],
		'code-scanning/update-ai-scan-enablement'         => [],
		'code-scanning/update-ai-scan-enablement-for-org' => [],
		'code-scanning/update-alert'                      => [],
		'code-scanning/update-default-setup'              => [],
		'code-scanning/upload-sarif'                      => [ qw(commit_sha ref sarif) ],
		);

	foreach my $id ( sort keys %implemented ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id}, "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $required{$id}, "$id required body parameters";
		}
	};

=item * scopes

Committing an autofix, creating a variant analysis, deleting an
analysis, deleting a CodeQL database, updating a repository's AI Scan
setting and updating the default setup need C<repo>. Creating an
autofix, updating an alert and uploading SARIF need
C<security_events>. Updating an organization's AI Scan setting needs
C<admin:org>, C<repo> and C<write:org>.

=cut

subtest 'scopes' => sub {
	my %scopes = (
		'code-scanning/commit-autofix'                    => [ 'repo' ],
		'code-scanning/create-autofix'                    => [ 'security_events' ],
		'code-scanning/create-variant-analysis'           => [ 'repo' ],
		'code-scanning/delete-analysis'                   => [ 'repo' ],
		'code-scanning/delete-codeql-database'            => [ 'repo' ],
		'code-scanning/update-ai-scan-enablement'         => [ 'repo' ],
		'code-scanning/update-ai-scan-enablement-for-org' => [ 'admin:org', 'repo', 'write:org' ],
		'code-scanning/update-alert'                      => [ 'security_events' ],
		'code-scanning/update-default-setup'              => [ 'repo' ],
		'code-scanning/upload-sarif'                      => [ 'security_events' ],
		);

	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, $scopes{$id}, "$id scopes";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::CodeScanning';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( code_scanning_get_alert => owner => 'briandfoy', repo => 'ghojo', alert_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * validation

Without sending anything, Ghojo refuses a call to an implemented
operation that leaves out a required path or body value, that gives
none of the sets in its C<any_of>, or that gives none or more than one
of the sets in its C<one_of>.

=cut

subtest 'validation' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( code_scanning_commit_autofix => owner => $owner, repo => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::Validation', 'commit-autofix without alert_number' )

		->call_ok( code_scanning_create_autofix => owner => $owner, repo => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::Validation', 'create-autofix without alert_number' )

		->call_ok( code_scanning_create_variant_analysis => owner => $owner, repo => $missing_repo, query_pack => 'aGVsbG8=', repositories => [ 'octocat/Hello-World' ] )
		->error_isa_ok( 'Ghojo::Error::Validation', 'create-variant-analysis without language' )
		->call_ok( code_scanning_create_variant_analysis => owner => $owner, repo => $missing_repo, language => 'csharp', repositories => [ 'octocat/Hello-World' ] )
		->error_isa_ok( 'Ghojo::Error::Validation', 'create-variant-analysis without query_pack' )
		->call_ok( code_scanning_create_variant_analysis => owner => $owner, repo => $missing_repo, language => 'csharp', query_pack => 'aGVsbG8=' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'create-variant-analysis with no set' )
		->call_ok( code_scanning_create_variant_analysis => owner => $owner, repo => $missing_repo, language => 'csharp', query_pack => 'aGVsbG8=', repositories => [ 'octocat/Hello-World' ], repository_owners => [ 'octocat' ] )
		->error_isa_ok( 'Ghojo::Error::Validation', 'create-variant-analysis with two sets' )

		->call_ok( code_scanning_update_ai_scan_enablement => owner => $owner, repo => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::Validation', 'update-ai-scan-enablement with no set' )

		->call_ok( code_scanning_update_ai_scan_enablement_for_org => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation', 'update-ai-scan-enablement-for-org with no set' )

		->call_ok( code_scanning_update_alert => owner => $owner, repo => $missing_repo, alert_number => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation', 'update-alert with no set' )
		->call_ok( code_scanning_update_alert => owner => $owner, repo => $missing_repo, alert_number => 1, dismissed_reason => 'false positive' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'update-alert with dismissed_reason but no set' )

		->call_ok( code_scanning_upload_sarif => owner => $owner, repo => $missing_repo, ref => 'refs/heads/master', sarif => 'H4sI' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'upload-sarif without commit_sha' )
		->call_ok( code_scanning_upload_sarif => owner => $owner, repo => $missing_repo, commit_sha => '4b6472266afd7b471e86085a6659e8c7f2b119da', sarif => 'H4sI' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'upload-sarif without ref' )
		->call_ok( code_scanning_upload_sarif => owner => $owner, repo => $missing_repo, commit_sha => '4b6472266afd7b471e86085a6659e8c7f2b119da', ref => 'refs/heads/master' )
		->error_isa_ok( 'Ghojo::Error::Validation', 'upload-sarif without sarif' );
	};

=item * authenticated

With the token, Ghojo can't commit or create an autofix, create a
variant analysis, delete an analysis or a CodeQL database, update the
AI Scan setting, an alert or the default setup, or upload SARIF in a
repository that doesn't exist, and can't update the AI Scan setting of
an organization that doesn't exist.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'code_scanning_commit_autofix' )
		->call_ok( code_scanning_commit_autofix => owner => $owner, repo => $missing_repo, alert_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'code_scanning_create_autofix' )
		->call_ok( code_scanning_create_autofix => owner => $owner, repo => $missing_repo, alert_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'code_scanning_create_variant_analysis' )
		->call_ok( code_scanning_create_variant_analysis => owner => $owner, repo => $missing_repo, language => 'csharp', query_pack => 'aGVsbG8=', repositories => [ 'octocat/Hello-World' ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'code_scanning_delete_analysis' )
		->call_ok( code_scanning_delete_analysis => owner => $owner, repo => $missing_repo, analysis_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'code_scanning_delete_codeql_database' )
		->call_ok( code_scanning_delete_codeql_database => owner => $owner, repo => $missing_repo, language => 'java' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'code_scanning_update_ai_scan_enablement' )
		->call_ok( code_scanning_update_ai_scan_enablement => owner => $owner, repo => $missing_repo, pr_scan => 'disabled' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'code_scanning_update_ai_scan_enablement_for_org' )
		->call_ok( code_scanning_update_ai_scan_enablement_for_org => org => $missing_org, pr_scan => 'disabled' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'code_scanning_update_alert' )
		->call_ok( code_scanning_update_alert => owner => $owner, repo => $missing_repo, alert_number => 1, state => 'open' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'code_scanning_update_default_setup' )
		->call_ok( code_scanning_update_default_setup => owner => $owner, repo => $missing_repo, state => 'not-configured' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'code_scanning_upload_sarif' )
		->call_ok( code_scanning_upload_sarif => owner => $owner, repo => $missing_repo, commit_sha => '4b6472266afd7b471e86085a6659e8c7f2b119da', ref => 'refs/heads/master', sarif => 'H4sI' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::CodeScanning>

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
