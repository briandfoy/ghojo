#!perl

=encoding utf8

=head1 NAME

artifact_deployment_record.t - test Ghojo::Type::Organization::ArtifactDeploymentRecord

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::ArtifactDeploymentRecord>,
which holds one deployment record of an artifact in an organization.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::ArtifactDeploymentRecord';

my %full = (
	id                   => 123,
	digest               => 'sha256:1bb1e949e55dcefc6353e7b36c8897d2a107d8e8dca49d4e3c0ea8493fc0bc72',
	logical_environment  => 'prod',
	physical_environment => 'pacific-east',
	cluster              => 'moda-1',
	deployment_name      => 'prod-deployment',
	tags                 => { data => 'sensitive' },
	runtime_risks        => [ 'internet-exposed', 'sensitive-data' ],
	created_at           => '2011-01-26T19:14:43Z',
	updated_at           => '2011-01-27T08:01:12Z',
	attestation_id       => 456,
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

The object keeps every field it is given, and has no fields when it is
given nothing, since the schema requires no field.

=cut

subtest 'new' => sub {
	my $record = $class->new( { %full } );
	isa_ok $record, $class;
	is_deeply [ sort keys $record->%* ], [ sort keys %full ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value, and C<created_at> and
C<updated_at> are L<Ghojo::Type::Value::DateTime> objects.

=cut

subtest 'fields' => sub {
	my $record = $class->new( { %full } );
	is $record->id, 123, 'id';
	is $record->digest, 'sha256:1bb1e949e55dcefc6353e7b36c8897d2a107d8e8dca49d4e3c0ea8493fc0bc72', 'digest';
	is $record->logical_environment, 'prod', 'logical_environment';
	is $record->physical_environment, 'pacific-east', 'physical_environment';
	is $record->cluster, 'moda-1', 'cluster';
	is $record->deployment_name, 'prod-deployment', 'deployment_name';
	is $record->tags->{data}, 'sensitive', 'tags';
	is_deeply $record->runtime_risks, [ 'internet-exposed', 'sensitive-data' ], 'runtime_risks';
	is $record->attestation_id, 456, 'attestation_id';

	isa_ok $record->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $record->created_at->moment, '2011-01-26T19:14:43Z', 'created_at keeps the moment';
	isa_ok $record->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $record->updated_at->moment, '2011-01-27T08:01:12Z', 'updated_at keeps the moment';

	my $unattested = $class->new( { %full, attestation_id => undef } );
	ok ! defined $unattested->attestation_id, 'undefined attestation_id stays undefined';
	};

=item * unknown keys

A key that is not a deployment record field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $record = $class->new( { id => 123, bogus => 1 } );
	is_deeply [ keys $record->%* ], [ 'id' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::ArtifactDeploymentRecord>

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
