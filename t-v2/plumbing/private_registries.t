#!perl

=encoding utf8

=head1 NAME

private_registries.t - test Ghojo::Plumbing::PrivateRegistries

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::PrivateRegistries>, then send each implemented
operation to an organization that doesn't exist.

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

my $class = 'Ghojo::Plumbing::PrivateRegistries';

my $missing_org = 'ghojo-no-such-org';

my %implemented = (
	'private-registries/create-org-private-registry' => [ 'POST /orgs/{org}/private-registries', 'Ghojo::Type::Organization::PrivateRegistry' ],
	'private-registries/delete-org-private-registry' => [ 'DELETE /orgs/{org}/private-registries/{secret_name}', undef ],
	'private-registries/update-org-private-registry' => [ 'PATCH /orgs/{org}/private-registries/{secret_name}', undef ],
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

The table has all 6 operations whose C<operationId> starts with
C<private-registries/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 6, 'has 6 operations';
	is scalar( grep { ! m{\Aprivate-registries/} } @operations ), 0, 'every one is a private-registries operation';
	};

=item * implemented

Each of the 3 implemented operations has its method and path, every
key of a full entry, what it returns, and a C<private-registries> doc link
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
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/private-registries/organization-configurations\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Creating a private registry succeeds with a 201 and a JSON body, and
updating or deleting one with a 204 and no body.

=cut

subtest 'success' => sub {
	my $endpoint = $class->endpoints->{'private-registries/create-org-private-registry'};
	is_deeply $endpoint->{success}, [ 201 ], 'private-registries/create-org-private-registry success statuses';
	is_deeply $endpoint->{media_types}, { 201 => [ 'application/json' ] }, 'private-registries/create-org-private-registry media types';

	my $delete = $class->endpoints->{'private-registries/delete-org-private-registry'};
	is_deeply $delete->{success}, [ 204 ], 'private-registries/delete-org-private-registry success statuses';
	is_deeply $delete->{media_types}, { 204 => [] }, 'private-registries/delete-org-private-registry media types';

	my $update = $class->endpoints->{'private-registries/update-org-private-registry'};
	is_deeply $update->{success}, [ 204 ], 'private-registries/update-org-private-registry success statuses';
	is_deeply $update->{media_types}, { 204 => [] }, 'private-registries/update-org-private-registry media types';
	};

=item * body parameters

Creating a private registry sends the registry's settings in the body,
and requires C<registry_type>, C<url> and C<visibility>. Updating one
sends the same settings and requires none of them. Deleting a private
registry sends no body.

=cut

subtest 'body parameters' => sub {
	my @settings = qw(
		registry_type url username replaces_base encrypted_value key_id
		visibility selected_repository_ids auth_type tenant_id client_id
		aws_region account_id role_name domain domain_owner
		jfrog_oidc_provider_name audience identity_mapping_name namespace
		service_slug api_host workload_identity_provider service_account
		);

	my @body = grep { $_->{in} eq 'body' } $class->endpoints->{'private-registries/create-org-private-registry'}{parameters}->@*;

	is_deeply
		[ map { $_->{name} } @body ],
		\@settings,
		'private-registries/create-org-private-registry body parameters';

	is_deeply
		[ map { $_->{name} } grep { $_->{required} } @body ],
		[ qw(registry_type url visibility) ],
		'private-registries/create-org-private-registry required body parameters';

	my @update = grep { $_->{in} eq 'body' } $class->endpoints->{'private-registries/update-org-private-registry'}{parameters}->@*;

	is_deeply
		[ map { $_->{name} } @update ],
		\@settings,
		'private-registries/update-org-private-registry body parameters';

	is_deeply
		[ map { $_->{name} } grep { $_->{required} } @update ],
		[],
		'private-registries/update-org-private-registry required body parameters';

	is_deeply
		[ map { $_->{name} } grep { $_->{in} eq 'body' } $class->endpoints->{'private-registries/delete-org-private-registry'}{parameters}->@* ],
		[],
		'private-registries/delete-org-private-registry body parameters';
	};

=item * scopes

A classic token needs C<admin:org> to create, update or delete a
private registry.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, [ 'admin:org' ], "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a C<private-registries> doc link pinned to the API version,
and it lists each placeholder in its path as a required path
parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 3, 'has 3 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/private-registries/organization-configurations\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * list keys

The list that GitHub wraps in an object comes in pages and names the
key that holds the list.

=cut

subtest 'list keys' => sub {
	my %list_keys = (
		'private-registries/list-org-private-registries' => 'configurations',
		);

	foreach my $id ( sort keys %list_keys ) {
		my $endpoint = $class->endpoints->{$id};
		ok $endpoint->{pages}, "$id pages";
		is $endpoint->{list_key}, $list_keys{$id}, "$id list_key";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::PrivateRegistries';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( private_registries_get_org_private_registry => org => 'octo-org', secret_name => 'MAVEN_REPOSITORY_SECRET' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing values

Creating a private registry without C<visibility> returns a
L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing values' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( private_registries_create_org_private_registry => org => $missing_org, registry_type => 'npm_registry', url => 'https://npm.example.com/' )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, creating, updating or deleting a private registry for
an organization that doesn't exist gets a 404, and changes nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'private_registries_create_org_private_registry' )
		->call_ok( private_registries_create_org_private_registry => org => $missing_org, registry_type => 'npm_registry', url => 'https://npm.example.com/', visibility => 'private', auth_type => 'anonymous' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'private_registries_delete_org_private_registry' )
		->call_ok( private_registries_delete_org_private_registry => org => $missing_org, secret_name => 'GHOJO_NO_SUCH_REGISTRY' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'private_registries_update_org_private_registry' )
		->call_ok( private_registries_update_org_private_registry => org => $missing_org, secret_name => 'GHOJO_NO_SUCH_REGISTRY', visibility => 'private' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::PrivateRegistries>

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
