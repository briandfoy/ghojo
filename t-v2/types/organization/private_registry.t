#!perl

=encoding utf8

=head1 NAME

private_registry.t - test Ghojo::Type::Organization::PrivateRegistry

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::PrivateRegistry>, which
holds a private registry configuration for an organization.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::PrivateRegistry';

my %required = (
	name          => 'MAVEN_REPOSITORY_SECRET',
	registry_type => 'maven_repository',
	visibility    => 'selected',
	created_at    => '2019-08-10T14:59:22Z',
	updated_at    => '2020-01-10T14:59:22Z',
	);

my %full = (
	%required,
	auth_type                  => 'oidc_aws',
	url                        => 'https://maven.pkg.github.com/organization/',
	username                   => 'monalisa',
	replaces_base              => true,
	selected_repository_ids    => [ 1296269, 1296280 ],
	tenant_id                  => '12345678-1234-1234-1234-123456789012',
	client_id                  => '87654321-4321-4321-4321-210987654321',
	aws_region                 => 'us-east-1',
	account_id                 => '123456789012',
	role_name                  => 'dependabot-role',
	domain                     => 'my-domain',
	domain_owner               => '210987654321',
	jfrog_oidc_provider_name   => 'github-provider',
	audience                   => 'sts.amazonaws.com',
	identity_mapping_name      => 'dependabot-mapping',
	namespace                  => 'my-namespace',
	service_slug               => 'my-service',
	api_host                   => 'api.cloudsmith.io',
	workload_identity_provider => 'projects/1/locations/global/workloadIdentityPools/pool/providers/github',
	service_account            => 'dependabot@my-project.iam.gserviceaccount.com',
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has C<new>.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	isa_ok $class, 'Ghojo::Type::Base';
	isa_ok $class, 'Hash::AsObject';
	can_ok $class, qw(new);
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

The object keeps every field it is given, with only the required
fields and with every field.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ required => \%required ], [ full => \%full ] ) {
		my( $name, $hash ) = $shape->@*;
		my $registry = $class->new( { $hash->%* } );
		isa_ok $registry, $class, $name;
		is_deeply [ sort keys $registry->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, and C<created_at> and
C<updated_at> are L<Ghojo::Type::Value::DateTime> objects.

=cut

subtest 'fields' => sub {
	my $registry = $class->new( { %full } );
	is $registry->name, 'MAVEN_REPOSITORY_SECRET', 'name';
	is $registry->registry_type, 'maven_repository', 'registry_type';
	is $registry->visibility, 'selected', 'visibility';
	is $registry->auth_type, 'oidc_aws', 'auth_type';
	is $registry->url, 'https://maven.pkg.github.com/organization/', 'url';
	is $registry->username, 'monalisa', 'username';
	ok $registry->replaces_base, 'replaces_base';
	is_deeply $registry->selected_repository_ids, [ 1296269, 1296280 ], 'selected_repository_ids';
	is $registry->tenant_id, '12345678-1234-1234-1234-123456789012', 'tenant_id';
	is $registry->client_id, '87654321-4321-4321-4321-210987654321', 'client_id';
	is $registry->aws_region, 'us-east-1', 'aws_region';
	is $registry->account_id, '123456789012', 'account_id';
	is $registry->role_name, 'dependabot-role', 'role_name';
	is $registry->domain, 'my-domain', 'domain';
	is $registry->domain_owner, '210987654321', 'domain_owner';
	is $registry->jfrog_oidc_provider_name, 'github-provider', 'jfrog_oidc_provider_name';
	is $registry->audience, 'sts.amazonaws.com', 'audience';
	is $registry->identity_mapping_name, 'dependabot-mapping', 'identity_mapping_name';
	is $registry->namespace, 'my-namespace', 'namespace';
	is $registry->service_slug, 'my-service', 'service_slug';
	is $registry->api_host, 'api.cloudsmith.io', 'api_host';
	is $registry->workload_identity_provider, 'projects/1/locations/global/workloadIdentityPools/pool/providers/github', 'workload_identity_provider';
	is $registry->service_account, 'dependabot@my-project.iam.gserviceaccount.com', 'service_account';

	isa_ok $registry->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $registry->created_at->moment, '2019-08-10T14:59:22Z', 'created_at keeps the moment';
	isa_ok $registry->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $registry->updated_at->moment, '2020-01-10T14:59:22Z', 'updated_at keeps the moment';

	my $plain = $class->new( { %required } );
	ok ! defined $plain->url, 'url not sent stays undefined';
	ok ! defined $plain->selected_repository_ids, 'selected_repository_ids not sent stays undefined';
	};

=item * missing required fields

Without one of its required fields, C<new> warns and returns nothing.

=cut

subtest 'missing required fields' => sub {
	foreach my $field ( sort keys %required ) {
		my %hash = %required;
		delete $hash{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $registry = $class->new( \%hash );
		ok ! defined $registry, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a private registry field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $registry = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $registry->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::PrivateRegistry>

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
