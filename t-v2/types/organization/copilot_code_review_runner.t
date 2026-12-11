#!perl

=encoding utf8

=head1 NAME

copilot_code_review_runner.t - test Ghojo::Type::Organization::CopilotCodeReviewRunner

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::CopilotCodeReviewRunner>,
which holds the runner configuration that Copilot code review uses for
an organization.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::CopilotCodeReviewRunner';

my %required = (
	runner_type                    => 'labeled',
	runner_labels                  => [ 'copilot-review' ],
	runner_group_name              => 'copilot-runners',
	allow_repository_customization => false,
	configured_by                  => 'code_review',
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
	my $runner = $class->new( { %required } );
	isa_ok $runner, $class;
	is_deeply [ sort keys $runner->%* ], [ sort keys %required ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, and a standard runner
has no labels and no runner group.

=cut

subtest 'fields' => sub {
	my $runner = $class->new( { %required } );
	is $runner->runner_type, 'labeled', 'runner_type';
	is_deeply $runner->runner_labels, [ 'copilot-review' ], 'runner_labels';
	is $runner->runner_group_name, 'copilot-runners', 'runner_group_name';
	ok ! $runner->allow_repository_customization, 'allow_repository_customization';
	is $runner->configured_by, 'code_review', 'configured_by';

	my $standard = $class->new( {
		runner_type                    => 'standard',
		runner_labels                  => [],
		runner_group_name              => undef,
		allow_repository_customization => true,
		configured_by                  => 'coding_agent',
		} );
	isa_ok $standard, $class, 'standard runner';
	is $standard->runner_type, 'standard', 'standard runner_type';
	is_deeply $standard->runner_labels, [], 'standard has no labels';
	ok ! defined $standard->runner_group_name, 'null runner_group_name stays undefined';
	ok $standard->allow_repository_customization, 'standard allow_repository_customization';
	is $standard->configured_by, 'coding_agent', 'standard configured_by';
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

A key that is not a runner configuration field is left out, with a
warning.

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

L<Ghojo::Type::Organization::CopilotCodeReviewRunner>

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
