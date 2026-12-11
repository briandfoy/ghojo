#!perl

=encoding utf8

=head1 NAME

dependabot_runner_settings.t - test Ghojo::Type::Repository::DependabotRunnerSettings

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::DependabotRunnerSettings>,
which holds the runner Dependabot uses for a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::DependabotRunnerSettings';

my %labeled = (
	runner_type   => 'labeled',
	runner_labels => [ 'dependabot' ],
	runner_group  => 'dependabot-runners',
	);

my %standard = (
	runner_type   => 'standard',
	runner_labels => [],
	runner_group  => undef,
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

The object keeps every field it is given, for labeled runners and for
standard runners.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ labeled => \%labeled ], [ standard => \%standard ] ) {
		my( $name, $hash ) = $shape->@*;
		my $settings = $class->new( { $hash->%* } );
		isa_ok $settings, $class, $name;
		is_deeply [ sort keys $settings->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, and a standard runner
has no labels and no group.

=cut

subtest 'fields' => sub {
	my $labeled = $class->new( { %labeled } );
	is $labeled->runner_type, 'labeled', 'runner_type';
	is_deeply $labeled->runner_labels, [ 'dependabot' ], 'runner_labels';
	is $labeled->runner_group, 'dependabot-runners', 'runner_group';

	my $standard = $class->new( { %standard } );
	is $standard->runner_type, 'standard', 'standard runner_type';
	is_deeply $standard->runner_labels, [], 'standard has no runner_labels';
	ok ! defined $standard->runner_group, 'standard has no runner_group';
	};

=item * missing required fields

Without one of its required fields, C<new> warns and returns nothing.

=cut

subtest 'missing required fields' => sub {
	foreach my $field ( sort keys %labeled ) {
		my %hash = %labeled;
		delete $hash{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $settings = $class->new( \%hash );
		ok ! defined $settings, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a runner settings field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $settings = $class->new( { %labeled, bogus => 1 } );
	is_deeply [ sort keys $settings->%* ], [ sort keys %labeled ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::DependabotRunnerSettings>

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
