#!perl

=encoding utf8

=head1 NAME

field_value.t - test Ghojo::Type::Repository::Issue::FieldValue

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Issue::FieldValue>, which
holds the value of an issue field on an issue.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Issue::FieldValue';

my %required = (
	issue_field_id => 2,
	node_id        => 'IFSS_SADMS',
	data_type      => 'single_select',
	value          => 1,
	);

my %full = (
	%required,
	issue_field_name     => 'Priority',
	single_select_option => { id => 1, name => 'High', color => 'red' },
	multi_select_options => [
		{ id => 3, name => 'Frontend', color => 'blue' },
		{ id => 4, name => 'Backend',  color => 'green' },
		],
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
		my $value = $class->new( { $hash->%* } );
		isa_ok $value, $class, $name;
		is_deeply [ sort keys $value->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $value = $class->new( { %full } );
	is $value->issue_field_id, 2, 'issue_field_id';
	is $value->issue_field_name, 'Priority', 'issue_field_name';
	is $value->node_id, 'IFSS_SADMS', 'node_id';
	is $value->data_type, 'single_select', 'data_type';
	is $value->value, 1, 'value';

	is $value->single_select_option->{id}, 1, 'single_select_option id';
	is $value->single_select_option->{name}, 'High', 'single_select_option name';
	is $value->single_select_option->{color}, 'red', 'single_select_option color';

	is scalar $value->multi_select_options->@*, 2, 'two multi_select_options';
	is $value->multi_select_options->[0]{name}, 'Frontend', 'first multi_select_options name';
	is $value->multi_select_options->[1]{color}, 'green', 'second multi_select_options color';

	my $date = $class->new( { %required, data_type => 'date', value => '2025-12-25' } );
	is $date->value, '2025-12-25', 'date value';
	ok ! defined $date->single_select_option, 'no single_select_option';

	my $empty = $class->new( {
		%required,
		value                => undef,
		single_select_option => undef,
		multi_select_options => undef,
		} );
	isa_ok $empty, $class, 'with undefined nullable fields';
	ok ! defined $empty->value, 'undefined value stays undefined';
	ok ! defined $empty->single_select_option, 'undefined single_select_option stays undefined';
	ok ! defined $empty->multi_select_options, 'undefined multi_select_options stays undefined';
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
		my $value = $class->new( \%hash );
		ok ! defined $value, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not an issue field value field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $value = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $value->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Issue::FieldValue>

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
