#!perl

=encoding utf8

=head1 NAME

code_security.t - test Ghojo::Plumbing::CodeSecurity

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::CodeSecurity>, then send each implemented operation
to an organization or enterprise that doesn't exist.

The authenticated tests use the token from
L<Local::TestUtils/api_token>, and fail if there is no token. They
change nothing on GitHub: every request goes to a missing target, and
GitHub answers 404.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::CodeSecurity';

my $configuration = 'Ghojo::Type::CodeSecurity::Configuration';
my $default       = 'Ghojo::Type::CodeSecurity::DefaultConfiguration';

my $missing_org        = 'ghojo-no-such-org';
my $missing_enterprise = 'ghojo-no-such-enterprise';

my %implemented = (
	'code-security/attach-configuration'                        => [ 'POST /orgs/{org}/code-security/configurations/{configuration_id}/attach', 'empty_object' ],
	'code-security/attach-enterprise-configuration'             => [ 'POST /enterprises/{enterprise}/code-security/configurations/{configuration_id}/attach', 'empty_object' ],
	'code-security/create-configuration'                        => [ 'POST /orgs/{org}/code-security/configurations', $configuration ],
	'code-security/create-configuration-for-enterprise'         => [ 'POST /enterprises/{enterprise}/code-security/configurations', $configuration ],
	'code-security/delete-configuration'                        => [ 'DELETE /orgs/{org}/code-security/configurations/{configuration_id}', undef ],
	'code-security/delete-configuration-for-enterprise'         => [ 'DELETE /enterprises/{enterprise}/code-security/configurations/{configuration_id}', undef ],
	'code-security/detach-configuration'                        => [ 'DELETE /orgs/{org}/code-security/configurations/detach', undef ],
	'code-security/set-configuration-as-default'                => [ 'PUT /orgs/{org}/code-security/configurations/{configuration_id}/defaults', $default ],
	'code-security/set-configuration-as-default-for-enterprise' => [ 'PUT /enterprises/{enterprise}/code-security/configurations/{configuration_id}/defaults', $default ],
	'code-security/update-configuration'                        => [ 'PATCH /orgs/{org}/code-security/configurations/{configuration_id}', $configuration ],
	'code-security/update-enterprise-configuration'             => [ 'PATCH /enterprises/{enterprise}/code-security/configurations/{configuration_id}', $configuration ],
	);

my %writes = (
	'code-security/attach-configuration' => {
		success  => [ 202 ],
		body     => [ qw(scope selected_repository_ids) ],
		required => [ qw(scope) ],
		scopes   => [ 'write:org' ],
		},
	'code-security/attach-enterprise-configuration' => {
		success  => [ 202 ],
		body     => [ qw(scope) ],
		required => [ qw(scope) ],
		scopes   => [ 'admin:enterprise' ],
		},
	'code-security/create-configuration' => {
		success  => [ 201 ],
		body     => [ qw(
			name description advanced_security code_security
			dependency_graph dependency_graph_autosubmit_action
			dependency_graph_autosubmit_action_options dependabot_alerts
			dependabot_reachability dependabot_security_updates
			dependabot_delegated_alert_dismissal code_scanning_options
			code_scanning_default_setup code_scanning_default_setup_options
			code_scanning_delegated_alert_dismissal secret_protection
			secret_scanning secret_scanning_push_protection
			secret_scanning_delegated_bypass
			secret_scanning_delegated_bypass_options
			secret_scanning_validity_checks
			secret_scanning_non_provider_patterns
			secret_scanning_generic_secrets
			secret_scanning_generic_secrets_push_protection
			secret_scanning_delegated_alert_dismissal
			secret_scanning_extended_metadata
			private_vulnerability_reporting enforcement
			) ],
		required => [ qw(name) ],
		scopes   => [ 'write:org' ],
		},
	'code-security/create-configuration-for-enterprise' => {
		success  => [ 201 ],
		body     => [ qw(
			name description advanced_security code_security
			dependency_graph dependency_graph_autosubmit_action
			dependency_graph_autosubmit_action_options dependabot_alerts
			dependabot_reachability dependabot_security_updates
			code_scanning_options code_scanning_default_setup
			code_scanning_default_setup_options
			code_scanning_delegated_alert_dismissal secret_protection
			secret_scanning secret_scanning_push_protection
			secret_scanning_validity_checks
			secret_scanning_non_provider_patterns
			secret_scanning_generic_secrets
			secret_scanning_generic_secrets_push_protection
			secret_scanning_delegated_alert_dismissal
			secret_scanning_extended_metadata
			private_vulnerability_reporting enforcement
			) ],
		required => [ qw(name) ],
		scopes   => [ 'admin:enterprise' ],
		},
	'code-security/delete-configuration' => {
		success  => [ 204 ],
		body     => [],
		required => [],
		scopes   => [ 'write:org' ],
		},
	'code-security/delete-configuration-for-enterprise' => {
		success  => [ 204 ],
		body     => [],
		required => [],
		scopes   => [ 'admin:enterprise' ],
		},
	'code-security/detach-configuration' => {
		success  => [ 204 ],
		body     => [ qw(selected_repository_ids) ],
		required => [ qw(selected_repository_ids) ],
		scopes   => [ 'write:org' ],
		},
	'code-security/set-configuration-as-default' => {
		success  => [ 200 ],
		body     => [ qw(default_for_new_repos) ],
		required => [],
		scopes   => [ 'write:org' ],
		},
	'code-security/set-configuration-as-default-for-enterprise' => {
		success  => [ 200 ],
		body     => [ qw(default_for_new_repos) ],
		required => [],
		scopes   => [ 'admin:enterprise' ],
		},
	'code-security/update-configuration' => {
		success  => [ 200, 204 ],
		body     => [ qw(
			name description advanced_security code_security
			dependency_graph dependency_graph_autosubmit_action
			dependency_graph_autosubmit_action_options dependabot_alerts
			dependabot_reachability dependabot_security_updates
			dependabot_delegated_alert_dismissal code_scanning_default_setup
			code_scanning_default_setup_options code_scanning_options
			code_scanning_delegated_alert_dismissal secret_protection
			secret_scanning secret_scanning_push_protection
			secret_scanning_delegated_bypass
			secret_scanning_delegated_bypass_options
			secret_scanning_validity_checks
			secret_scanning_non_provider_patterns
			secret_scanning_generic_secrets
			secret_scanning_generic_secrets_push_protection
			secret_scanning_delegated_alert_dismissal
			secret_scanning_extended_metadata
			private_vulnerability_reporting enforcement
			) ],
		required => [],
		scopes   => [ 'write:org' ],
		},
	'code-security/update-enterprise-configuration' => {
		success  => [ 200, 304 ],
		body     => [ qw(
			name description advanced_security code_security
			dependency_graph dependency_graph_autosubmit_action
			dependency_graph_autosubmit_action_options dependabot_alerts
			dependabot_reachability dependabot_security_updates
			code_scanning_default_setup code_scanning_default_setup_options
			code_scanning_options code_scanning_delegated_alert_dismissal
			secret_protection secret_scanning
			secret_scanning_push_protection
			secret_scanning_validity_checks
			secret_scanning_non_provider_patterns
			secret_scanning_generic_secrets
			secret_scanning_generic_secrets_push_protection
			secret_scanning_delegated_alert_dismissal
			secret_scanning_extended_metadata
			private_vulnerability_reporting enforcement
			) ],
		required => [],
		scopes   => [ 'admin:enterprise' ],
		},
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

The table has all 20 operations whose C<operationId> starts with
C<code-security/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 20, 'has 20 operations';
	is scalar( grep { ! m{\Acode-security/} } @operations ), 0, 'every one is a code-security operation';
	};

=item * implemented

Each of the eleven implemented operations has its method and path,
every key of a full entry, the type it returns, and a C<code-security>
doc link pinned to the API version. It lists each placeholder in its
path as a required path parameter. The two that attach a configuration
return C<empty_object>, since GitHub's 202 body is C<{}>, the four
that create or update one return a
L<Ghojo::Type::CodeSecurity::Configuration>, the two that make one a
default return a
L<Ghojo::Type::CodeSecurity::DefaultConfiguration>, and the three that
delete or detach one return nothing.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		my( $route, $returns ) = $implemented{$id}->@*;

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/code-security/configurations\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Attaching a configuration succeeds with a 202, because GitHub does
the work later, creating one succeeds with a 201, making one a default
succeeds with a 200, and deleting or detaching one succeeds with a
204. Updating an organization's configuration succeeds with a 200, or
a 204 when nothing changed, and updating an enterprise's succeeds with
a 200 or a 304.

=cut

subtest 'success' => sub {
	foreach my $id ( sort keys %writes ) {
		is_deeply $class->endpoints->{$id}{success}, $writes{$id}{success}, "$id success";
		}
	};

=item * body parameters

Each implemented operation lists what goes in its body, in GitHub's
order, and which of those values it requires.

=cut

subtest 'body parameters' => sub {
	foreach my $id ( sort keys %writes ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $writes{$id}{body}, "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $writes{$id}{required}, "$id required body parameters";
		}
	};

=item * scopes

The organization operations need C<write:org>, and the enterprise
operations need C<admin:enterprise>.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %writes ) {
		is_deeply $class->endpoints->{$id}{scopes}, $writes{$id}{scopes}, "$id scopes";
		}
	};

=item * validation

Without a token or the network, a call missing its required body
value, the C<scope> to attach, the C<name> to create, or the
C<selected_repository_ids> to detach, fails with
L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'validation' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( code_security_attach_configuration => org => $missing_org, configuration_id => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( code_security_attach_enterprise_configuration => enterprise => $missing_enterprise, configuration_id => 1 )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( code_security_create_configuration => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( code_security_create_configuration_for_enterprise => enterprise => $missing_enterprise )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( code_security_detach_configuration => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a C<code-security> doc link pinned to the API version, and it
lists each placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 9, 'has 9 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/code-security/configurations\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * cursor pages

The four lists come in pages as bare arrays, and page with the
C<before> and C<after> cursors rather than C<page>.

=cut

subtest 'cursor pages' => sub {
	my @ids = qw(
		code-security/get-configurations-for-enterprise
		code-security/get-configurations-for-org
		code-security/get-repositories-for-configuration
		code-security/get-repositories-for-enterprise-configuration
		);

	foreach my $id ( @ids ) {
		my $endpoint = $class->endpoints->{$id};
		ok $endpoint->{pages}, "$id pages";
		is $endpoint->{list_key}, undef, "$id has no list_key";

		my %query = map { $_->{name} => 1 } grep { $_->{in} eq 'query' } $endpoint->{parameters}->@*;
		ok $query{$_}, "$id takes $_" for qw(per_page before after);
		ok ! $query{page}, "$id does not take page";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::CodeSecurity';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( code_security_get_configuration => org => 'octo-org', configuration_id => 1325 )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * authenticated

With the token, each implemented operation goes to an organization or
enterprise that doesn't exist, and GitHub answers 404. None of them
can attach, create, delete, detach, set as a default or update a real
configuration.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->call_ok( code_security_attach_configuration => org => $missing_org, configuration_id => 1, scope => 'all' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( code_security_attach_enterprise_configuration => enterprise => $missing_enterprise, configuration_id => 1, scope => 'all' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( code_security_create_configuration => org => $missing_org, name => 'ghojo-no-such-configuration' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( code_security_create_configuration_for_enterprise => enterprise => $missing_enterprise, name => 'ghojo-no-such-configuration' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( code_security_delete_configuration => org => $missing_org, configuration_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( code_security_delete_configuration_for_enterprise => enterprise => $missing_enterprise, configuration_id => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( code_security_detach_configuration => org => $missing_org, selected_repository_ids => [ 1 ] )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( code_security_set_configuration_as_default => org => $missing_org, configuration_id => 1, default_for_new_repos => 'all' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( code_security_set_configuration_as_default_for_enterprise => enterprise => $missing_enterprise, configuration_id => 1, default_for_new_repos => 'all' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( code_security_update_configuration => org => $missing_org, configuration_id => 1, description => 'ghojo-no-such-configuration' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( code_security_update_enterprise_configuration => enterprise => $missing_enterprise, configuration_id => 1, description => 'ghojo-no-such-configuration' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::CodeSecurity>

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
