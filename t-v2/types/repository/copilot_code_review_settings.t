#!perl

=encoding utf8

=head1 NAME

copilot_code_review_settings.t - test Ghojo::Type::Repository::CopilotCodeReviewSettings

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::CopilotCodeReviewSettings>,
which holds a repository's Copilot code review settings.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::CopilotCodeReviewSettings';

my @fields = qw(
	available_review_efforts
	cross_repo_context_enabled
	custom_instructions_enabled
	mcp_enabled
	review_effort
	severity_filter
	);

my %settings = (
	review_effort => {
		configured => undef,
		effective  => 'balanced',
		},
	available_review_efforts    => [ 'lite', 'balanced' ],
	severity_filter             => 'low_and_medium',
	custom_instructions_enabled => true,
	mcp_enabled                 => false,
	cross_repo_context_enabled  => true,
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
	my $object = $class->new( { %settings } );
	isa_ok $object, $class;
	is_deeply [ sort keys $object->%* ], [ @fields ], 'keeps every field';
	};

=item * required fields

With no argument, or without any one of the six fields, C<new> warns
and returns nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/\QGhojo::Type::Repository::CopilotCodeReviewSettings\E/, 'warning names the class';

	foreach my $field ( @fields ) {
		@warnings = ();
		my %hash = %settings;
		delete $hash{$field};
		my $missing = $class->new( { %hash } );
		ok ! defined $missing, "missing $field returns nothing";
		is scalar @warnings, 1, "missing $field warns once";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $object = $class->new( { %settings } );

	is_deeply $object->available_review_efforts, [ 'lite', 'balanced' ], 'available_review_efforts';
	is $object->severity_filter, 'low_and_medium', 'severity_filter';
	ok $object->custom_instructions_enabled, 'custom_instructions_enabled';
	ok ! $object->mcp_enabled, 'mcp_enabled';
	ok $object->cross_repo_context_enabled, 'cross_repo_context_enabled';

	my $effort = $object->review_effort;
	ok ! defined $effort->{configured}, 'configured can be undef';
	is $effort->{effective}, 'balanced', 'effective';

	my $stored = $class->new( { %settings, review_effort => { configured => 'lite', effective => 'lite' } } );
	is $stored->review_effort->{configured}, 'lite', 'configured can be a string';

	my $none = $class->new( { %settings, available_review_efforts => [] } );
	isa_ok $none, $class, 'no available efforts';
	is_deeply $none->available_review_efforts, [], 'available_review_efforts can be empty';
	};

=item * unknown keys

A key that is not a settings field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $object = $class->new( { %settings, bogus => 1 } );
	is_deeply [ sort keys $object->%* ], [ @fields ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::CopilotCodeReviewSettings>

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
