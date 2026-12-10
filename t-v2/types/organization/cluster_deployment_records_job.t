#!perl

=encoding utf8

=head1 NAME

cluster_deployment_records_job.t - test Ghojo::Type::Organization::ClusterDeploymentRecordsJob

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::ClusterDeploymentRecordsJob>,
which holds a background job that records the deployments in a
cluster.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::ClusterDeploymentRecordsJob';

my %required = (
	job_id => 123,
	);

my %full = (
	%required,
	errors => [ { name => 'awesome-image', message => 'not authorized' } ],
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
		my $job = $class->new( { $hash->%* } );
		isa_ok $job, $class, $name;
		is_deeply [ sort keys $job->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, and a job with only
the required fields has no errors.

=cut

subtest 'fields' => sub {
	my $job = $class->new( { %full } );
	is $job->job_id, 123, 'job_id';
	is scalar $job->errors->@*, 1, 'one error';
	is $job->errors->[0]{name}, 'awesome-image', 'errors name';
	is $job->errors->[0]{message}, 'not authorized', 'errors message';

	my $clean = $class->new( { %required } );
	ok ! defined $clean->errors, 'required only has no errors';

	my $none = $class->new( { %required, errors => [] } );
	is scalar $none->errors->@*, 0, 'empty errors stays empty';
	};

=item * missing required fields

Without one of its required fields, C<new> warns and returns nothing.

=cut

subtest 'missing required fields' => sub {
	foreach my $field ( sort keys %required ) {
		my %hash = %full;
		delete $hash{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $job = $class->new( \%hash );
		ok ! defined $job, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a job field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $job = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $job->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::ClusterDeploymentRecordsJob>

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
