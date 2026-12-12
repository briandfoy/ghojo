#!perl

=encoding utf8

=head1 NAME

artifact.t - test Ghojo::Type::Repository::Workflow::Run::Artifact

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Workflow::Run::Artifact>,
which holds an artifact that a workflow run uploaded.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Workflow::Run::Artifact';

my %required = (
	id                   => 5,
	node_id              => 'MDEwOkNoZWNrU3VpdGU1',
	name                 => 'AdventureWorks.Framework',
	size_in_bytes        => 12345,
	url                  => 'https://api.github.com/repos/octo-org/octo-docs/actions/artifacts/5',
	archive_download_url => 'https://api.github.com/repos/octo-org/octo-docs/actions/artifacts/5/zip',
	expired              => false,
	created_at           => '2020-01-10T14:59:22Z',
	expires_at           => '2020-03-21T14:59:22Z',
	updated_at           => '2020-02-21T14:59:22Z',
	);

my %full = (
	%required,
	digest       => 'sha256:cfc3236bdad15b5898bca8408945c9e19e1917da8704adc20eaa618444290a8c',
	workflow_run => {
		id                 => 2332938,
		repository_id      => 1296269,
		head_repository_id => 1296269,
		head_branch        => 'main',
		head_sha           => '328faa0536e6fef19753d9d91dc96a9931694ce3',
		},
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
		my $artifact = $class->new( { $hash->%* } );
		isa_ok $artifact, $class, $name;
		is_deeply [ sort keys $artifact->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, and the timestamps are
L<Ghojo::Type::Value::DateTime> objects.

=cut

subtest 'fields' => sub {
	my $artifact = $class->new( { %full } );
	is $artifact->id, 5, 'id';
	is $artifact->node_id, 'MDEwOkNoZWNrU3VpdGU1', 'node_id';
	is $artifact->name, 'AdventureWorks.Framework', 'name';
	is $artifact->size_in_bytes, 12345, 'size_in_bytes';
	is $artifact->url, 'https://api.github.com/repos/octo-org/octo-docs/actions/artifacts/5', 'url';
	is $artifact->archive_download_url, 'https://api.github.com/repos/octo-org/octo-docs/actions/artifacts/5/zip', 'archive_download_url';
	ok ! $artifact->expired, 'expired';
	is $artifact->digest, 'sha256:cfc3236bdad15b5898bca8408945c9e19e1917da8704adc20eaa618444290a8c', 'digest';

	is $artifact->workflow_run->{id}, 2332938, 'workflow_run id';
	is $artifact->workflow_run->{head_branch}, 'main', 'workflow_run head_branch';
	is $artifact->workflow_run->{head_sha}, '328faa0536e6fef19753d9d91dc96a9931694ce3', 'workflow_run head_sha';

	isa_ok $artifact->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $artifact->created_at->moment, '2020-01-10T14:59:22Z', 'created_at keeps the moment';
	isa_ok $artifact->expires_at, 'Ghojo::Type::Value::DateTime', 'expires_at';
	is $artifact->expires_at->moment, '2020-03-21T14:59:22Z', 'expires_at keeps the moment';
	isa_ok $artifact->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $artifact->updated_at->moment, '2020-02-21T14:59:22Z', 'updated_at keeps the moment';

	my $nulls = $class->new( {
		%required,
		created_at   => undef,
		expires_at   => undef,
		updated_at   => undef,
		digest       => undef,
		workflow_run => undef,
		} );
	isa_ok $nulls, $class, 'with undefined nullable fields';
	ok ! defined $nulls->created_at, 'undefined created_at stays undefined';
	ok ! defined $nulls->expires_at, 'undefined expires_at stays undefined';
	ok ! defined $nulls->updated_at, 'undefined updated_at stays undefined';
	ok ! defined $nulls->digest, 'undefined digest stays undefined';
	ok ! defined $nulls->workflow_run, 'undefined workflow_run stays undefined';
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
		my $artifact = $class->new( \%hash );
		ok ! defined $artifact, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/\Q$class\E is missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not an artifact field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $artifact = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $artifact->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Workflow::Run::Artifact>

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
