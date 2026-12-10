#!perl

=encoding utf8

=head1 NAME

artifact_storage_record.t - test Ghojo::Type::Organization::ArtifactStorageRecord

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::ArtifactStorageRecord>,
which holds where an organization's artifact is stored.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::ArtifactStorageRecord';

my %record = (
	id           => 4021,
	name         => 'libfoo',
	digest       => 'sha256:1bb1e949e55dcefc6353e7b36c8897d2a107d8e8dca49d4e3c0ea8493fc0bc72',
	artifact_url => 'https://reg.example.com/artifactory/bar/libfoo-1.2.3',
	registry_url => 'https://reg.example.com/artifactory/',
	repository   => 'bar',
	status       => 'active',
	);

my %timestamps = (
	created_at => '2023-10-01T12:00:00Z',
	updated_at => '2023-10-02T08:30:00Z',
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and
L<Hash::AsObject>, and has C<new>.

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

The object keeps every storage record field it is given, and has no
fields when it is given nothing, since GitHub requires none of them.

=cut

subtest 'new' => sub {
	my %hash = ( %record, %timestamps );
	my $record = $class->new( { %hash } );
	isa_ok $record, $class;
	is_deeply [ sort keys $record->%* ], [ sort keys %hash ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value, and a null
C<artifact_url> or C<repository> stays undefined.

=cut

subtest 'fields' => sub {
	my $record = $class->new( { %record } );
	is $record->id, 4021, 'id';
	is $record->name, 'libfoo', 'name';
	is $record->digest, 'sha256:1bb1e949e55dcefc6353e7b36c8897d2a107d8e8dca49d4e3c0ea8493fc0bc72', 'digest';
	is $record->artifact_url, 'https://reg.example.com/artifactory/bar/libfoo-1.2.3', 'artifact_url';
	is $record->registry_url, 'https://reg.example.com/artifactory/', 'registry_url';
	is $record->repository, 'bar', 'repository';
	is $record->status, 'active', 'status';

	my $nulls = $class->new( { %record, artifact_url => undef, repository => undef } );
	ok ! defined $nulls->artifact_url, 'undefined artifact_url stays undefined';
	ok ! defined $nulls->repository, 'undefined repository stays undefined';
	};

=item * timestamps

C<created_at> and C<updated_at> are L<Ghojo::Type::Value::DateTime>
objects, and an undefined one stays undefined.

=cut

subtest 'timestamps' => sub {
	my $record = $class->new( { %record, %timestamps } );
	foreach my $field ( qw(created_at updated_at) ) {
		isa_ok $record->$field(), 'Ghojo::Type::Value::DateTime', $field;
		}
	is $record->created_at->as_utc_string, '2023-10-01T12:00:00Z', 'created_at keeps the time';
	is $record->updated_at->as_utc_string, '2023-10-02T08:30:00Z', 'updated_at keeps the time';

	my $undefined = $class->new( { %record, updated_at => undef } );
	ok ! defined $undefined->updated_at, 'undefined updated_at stays undefined';
	};

=item * unknown keys

A key that is not a storage record field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $record = $class->new( { name => 'libfoo', bogus => 1 } );
	is_deeply [ keys $record->%* ], [ 'name' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::ArtifactStorageRecord>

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
