#!perl

=encoding utf8

=head1 NAME

dependency_snapshot_result.t - test Ghojo::Type::Repository::DependencySnapshotResult

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::DependencySnapshotResult>,
which holds the result of submitting a dependency snapshot.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::DependencySnapshotResult';

my %required = (
	id         => 12345,
	created_at => '2018-05-04T01:14:52Z',
	result     => 'SUCCESS',
	message    => 'Dependency results for the repo have been successfully updated.',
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

The object keeps every field it is given.

=cut

subtest 'new' => sub {
	my $snapshot = $class->new( { %required } );
	isa_ok $snapshot, $class;
	is_deeply [ sort keys $snapshot->%* ], [ sort keys %required ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, and C<created_at> is a
L<Ghojo::Type::Value::DateTime>.

=cut

subtest 'fields' => sub {
	my $snapshot = $class->new( { %required } );
	is $snapshot->id, 12345, 'id';
	is $snapshot->result, 'SUCCESS', 'result';
	is $snapshot->message, 'Dependency results for the repo have been successfully updated.', 'message';

	isa_ok $snapshot->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $snapshot->created_at->moment, '2018-05-04T01:14:52Z', 'created_at keeps the moment';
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
		my $snapshot = $class->new( \%hash );
		ok ! defined $snapshot, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a snapshot result field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $snapshot = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $snapshot->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::DependencySnapshotResult>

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
