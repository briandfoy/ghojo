#!perl

=encoding utf8

=head1 NAME

security_advisories.t - test Ghojo::Plumbing::SecurityAdvisories

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::SecurityAdvisories>, then send each implemented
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

my $class = 'Ghojo::Plumbing::SecurityAdvisories';

my $owner        = 'briandfoy';
my $missing_repo = 'ghojo-no-such-repo';
my $ghsa_id      = 'GHSA-xxxx-xxxx-xxxx';

my $advisory = 'Ghojo::Type::Repository::Advisory';

my %implemented = (
	'security-advisories/create-fork'                            => [ 'POST /repos/{owner}/{repo}/security-advisories/{ghsa_id}/forks', 'Ghojo::Type::Repository' ],
	'security-advisories/create-private-vulnerability-report'    => [ 'POST /repos/{owner}/{repo}/security-advisories/reports', $advisory ],
	'security-advisories/create-repository-advisory'             => [ 'POST /repos/{owner}/{repo}/security-advisories', $advisory ],
	'security-advisories/create-repository-advisory-comment'     => [ 'POST /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments', 'Ghojo::Type::Repository::Advisory::Comment' ],
	'security-advisories/create-repository-advisory-cve-request' => [ 'POST /repos/{owner}/{repo}/security-advisories/{ghsa_id}/cve', 'empty_object' ],
	'security-advisories/update-repository-advisory'             => [ 'PATCH /repos/{owner}/{repo}/security-advisories/{ghsa_id}', $advisory ],
	'security-advisories/update-repository-advisory-comment'     => [ 'PATCH /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id}', 'Ghojo::Type::Repository::Advisory::Comment' ],
	);

my %private_scopes = (
	'security-advisories/get-repository-advisory'         => [ 'repo', 'repository_advisories:read' ],
	'security-advisories/get-repository-advisory-comment' => [ 'repo', 'repository_advisories:read' ],
	'security-advisories/list-repository-advisories'      => [ 'repo', 'repository_advisories:read' ],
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

The table has all 14 operations whose C<operationId> starts with
C<security-advisories/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 14, 'has 14 operations';
	is scalar( grep { ! m{\Asecurity-advisories/} } @operations ), 0, 'every one is a security-advisories operation';
	};

=item * implemented

Each of the 7 implemented operations has its method and path, every
key of a full entry, what it returns, and a doc link pinned to the API
version. It doesn't come in pages, its response is JSON, and it lists
each placeholder in its path as a required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		is_deeply $endpoint->{media_types}{ $endpoint->{success}[0] }, [ 'application/json' ], "$id media types";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/security-advisories/\S+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Making a fork and requesting a CVE succeed with a 202, since GitHub
does that work later. Creating an advisory, a report or a comment
succeeds with a 201. Updating an advisory or a comment succeeds with a
200.

=cut

subtest 'success' => sub {
	my %success = (
		'security-advisories/create-fork'                            => [ 202 ],
		'security-advisories/create-private-vulnerability-report'    => [ 201 ],
		'security-advisories/create-repository-advisory'             => [ 201 ],
		'security-advisories/create-repository-advisory-comment'     => [ 201 ],
		'security-advisories/create-repository-advisory-cve-request' => [ 202 ],
		'security-advisories/update-repository-advisory'             => [ 200 ],
		'security-advisories/update-repository-advisory-comment'     => [ 200 ],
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
		'security-advisories/create-fork'                            => [],
		'security-advisories/create-private-vulnerability-report'    => [ qw(summary description vulnerabilities cwe_ids severity cvss_vector_string start_private_fork) ],
		'security-advisories/create-repository-advisory'             => [ qw(summary description cve_id vulnerabilities cwe_ids credits severity cvss_vector_string start_private_fork) ],
		'security-advisories/create-repository-advisory-comment'     => [ qw(body) ],
		'security-advisories/create-repository-advisory-cve-request' => [],
		'security-advisories/update-repository-advisory'             => [ qw(summary description cve_id vulnerabilities cwe_ids credits severity cvss_vector_string state collaborating_users collaborating_teams) ],
		'security-advisories/update-repository-advisory-comment'     => [ qw(body) ],
		);

	my %required = (
		'security-advisories/create-fork'                            => [],
		'security-advisories/create-private-vulnerability-report'    => [ qw(summary description) ],
		'security-advisories/create-repository-advisory'             => [ qw(summary description vulnerabilities) ],
		'security-advisories/create-repository-advisory-comment'     => [ qw(body) ],
		'security-advisories/create-repository-advisory-cve-request' => [],
		'security-advisories/update-repository-advisory'             => [],
		'security-advisories/update-repository-advisory-comment'     => [ qw(body) ],
		);

	foreach my $id ( sort keys %body ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $body{$id}, "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $required{$id}, "$id required body parameters";
		}
	};

=item * scopes

Creating or updating an advisory, updating a comment, and requesting a
CVE list the classic scopes GitHub names for them. GitHub names no
scope for the others.

=cut

subtest 'scopes' => sub {
	my %scopes = (
		'security-advisories/create-fork'                            => [],
		'security-advisories/create-private-vulnerability-report'    => [],
		'security-advisories/create-repository-advisory'             => [ 'repo', 'repository_advisories:write' ],
		'security-advisories/create-repository-advisory-comment'     => [],
		'security-advisories/create-repository-advisory-cve-request' => [ 'repo', 'repository_advisories:write' ],
		'security-advisories/update-repository-advisory'             => [ 'repo', 'repository_advisories:write' ],
		'security-advisories/update-repository-advisory-comment'     => [ 'repo', 'repository_advisories:write' ],
		);

	foreach my $id ( sort keys %scopes ) {
		is_deeply $class->endpoints->{$id}{scopes}, $scopes{$id}, "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a doc link pinned to the API version, and it lists each
placeholder in its path as a required path parameter. Only getting or
listing a repository's advisories and getting an advisory comment have
C<private_scopes>, which adds that key to the entry.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 7, 'has 7 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub', ( $private_scopes{$id} ? 'private_scopes' : () ) ], "$id has every key and stub";
		is_deeply $endpoint->{private_scopes}, $private_scopes{$id}, "$id private_scopes";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/\S+\?apiVersion=2026-03-10#}, "$id docs";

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
	require_ok 'Ghojo::Porcelain::SecurityAdvisories';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( security_advisories_get_repository_advisory => owner => 'briandfoy', repo => 'ghojo', ghsa_id => $ghsa_id )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing values

Each implemented operation that requires a body value, called without
one of them, returns a L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing values' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( security_advisories_create_private_vulnerability_report => owner => $owner, repo => $missing_repo, summary => 'no description' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( security_advisories_create_repository_advisory => owner => $owner, repo => $missing_repo, summary => 'no vulnerabilities', description => 'no vulnerabilities' )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( security_advisories_create_repository_advisory_comment => owner => $owner, repo => $missing_repo, ghsa_id => $ghsa_id )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( security_advisories_update_repository_advisory_comment => owner => $owner, repo => $missing_repo, ghsa_id => $ghsa_id, comment_id => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, each implemented operation sent to a repository that
doesn't exist gets a 404, and changes nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	my @vulnerabilities = ( { package => { ecosystem => 'npm', name => 'ghojo-no-such-package' } } );

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'security_advisories_create_fork' )
		->call_ok( security_advisories_create_fork => owner => $owner, repo => $missing_repo, ghsa_id => $ghsa_id )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'security_advisories_create_private_vulnerability_report' )
		->call_ok( security_advisories_create_private_vulnerability_report => owner => $owner, repo => $missing_repo, summary => 'Ghojo test report', description => 'Ghojo test report' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'security_advisories_create_repository_advisory' )
		->call_ok( security_advisories_create_repository_advisory => owner => $owner, repo => $missing_repo, summary => 'Ghojo test advisory', description => 'Ghojo test advisory', vulnerabilities => \@vulnerabilities )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'security_advisories_create_repository_advisory_comment' )
		->call_ok( security_advisories_create_repository_advisory_comment => owner => $owner, repo => $missing_repo, ghsa_id => $ghsa_id, body => 'Ghojo test comment' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'security_advisories_create_repository_advisory_cve_request' )
		->call_ok( security_advisories_create_repository_advisory_cve_request => owner => $owner, repo => $missing_repo, ghsa_id => $ghsa_id )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'security_advisories_update_repository_advisory' )
		->call_ok( security_advisories_update_repository_advisory => owner => $owner, repo => $missing_repo, ghsa_id => $ghsa_id, summary => 'Ghojo test advisory' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'security_advisories_update_repository_advisory_comment' )
		->call_ok( security_advisories_update_repository_advisory_comment => owner => $owner, repo => $missing_repo, ghsa_id => $ghsa_id, comment_id => 1, body => 'Ghojo test comment' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::SecurityAdvisories>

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
