#!perl

=encoding utf8

=head1 NAME

hosted_runner.t - test Ghojo::Type::Organization::HostedRunner

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::HostedRunner>, which
holds a GitHub-hosted runner for an organization.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::HostedRunner';

my %required = (
	id                   => 5,
	name                 => 'my-github-hosted-runner',
	image_details        => {
		id           => 'ubuntu-20.04',
		size_gb      => 86,
		display_name => '20.04',
		source       => 'github',
		},
	machine_size_details => {
		id         => '4-core',
		cpu_cores  => 4,
		memory_gb  => 16,
		storage_gb => 150,
		},
	status               => 'Ready',
	platform             => 'linux-x64',
	public_ip_enabled    => true,
	);

my %full = (
	%required,
	runner_group_id => 2,
	maximum_runners => 10,
	public_ips      => [ { enabled => true, prefix => '20.80.208.150', length => 31 } ],
	last_active_on  => '2022-10-09T23:39:01Z',
	image_gen       => false,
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
		my $runner = $class->new( { $hash->%* } );
		isa_ok $runner, $class, $name;
		is_deeply [ sort keys $runner->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, and C<last_active_on>
is a L<Ghojo::Type::Value::DateTime>.

=cut

subtest 'fields' => sub {
	my $runner = $class->new( { %full } );
	is $runner->id, 5, 'id';
	is $runner->name, 'my-github-hosted-runner', 'name';
	is $runner->status, 'Ready', 'status';
	is $runner->platform, 'linux-x64', 'platform';
	ok $runner->public_ip_enabled, 'public_ip_enabled';
	is $runner->runner_group_id, 2, 'runner_group_id';
	is $runner->maximum_runners, 10, 'maximum_runners';
	ok ! $runner->image_gen, 'image_gen';

	is $runner->image_details->{id}, 'ubuntu-20.04', 'image_details id';
	is $runner->image_details->{source}, 'github', 'image_details source';
	is $runner->machine_size_details->{id}, '4-core', 'machine_size_details id';
	is $runner->machine_size_details->{cpu_cores}, 4, 'machine_size_details cpu_cores';

	is scalar $runner->public_ips->@*, 1, 'one public IP range';
	is $runner->public_ips->[0]{prefix}, '20.80.208.150', 'public_ips prefix';
	is $runner->public_ips->[0]{length}, 31, 'public_ips length';

	isa_ok $runner->last_active_on, 'Ghojo::Type::Value::DateTime', 'last_active_on';
	is $runner->last_active_on->moment, '2022-10-09T23:39:01Z', 'last_active_on keeps the moment';

	my $never = $class->new( { %required, image_details => undef, last_active_on => undef } );
	isa_ok $never, $class, 'with undefined nullable fields';
	ok ! defined $never->image_details, 'undefined image_details stays undefined';
	ok ! defined $never->last_active_on, 'undefined last_active_on stays undefined';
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
		my $runner = $class->new( \%hash );
		ok ! defined $runner, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a hosted runner field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $runner = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $runner->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::HostedRunner>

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
