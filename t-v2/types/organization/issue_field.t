#!perl

=encoding utf8

=head1 NAME

issue_field.t - test Ghojo::Type::Organization::IssueField

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::IssueField>, which
holds an organization's issue field.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::IssueField';

my %required = (
	id        => 512,
	node_id   => 'IF_kwDNAd3NAZr',
	name      => 'Priority',
	data_type => 'single_select',
	);

my %full = (
	%required,
	description => 'Level of importance for the issue',
	visibility  => 'all',
	options     => [
		{
			id          => 1,
			name        => 'High',
			description => 'High priority',
			color       => 'red',
			priority    => 1,
			created_at  => '2025-01-15T10:30:15Z',
			updated_at  => '2025-01-15T10:30:15Z',
			},
		{
			id          => 2,
			name        => 'Low',
			description => undef,
			color       => 'green',
			priority    => 2,
			},
		],
	created_at  => '2025-01-15T10:30:15Z',
	updated_at  => '2025-01-16T11:00:00Z',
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
		my $field = $class->new( { $hash->%* } );
		isa_ok $field, $class, $name;
		is_deeply [ sort keys $field->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, and C<created_at> and
C<updated_at> are L<Ghojo::Type::Value::DateTime> objects.

=cut

subtest 'fields' => sub {
	my $field = $class->new( { %full } );
	is $field->id, 512, 'id';
	is $field->node_id, 'IF_kwDNAd3NAZr', 'node_id';
	is $field->name, 'Priority', 'name';
	is $field->data_type, 'single_select', 'data_type';
	is $field->description, 'Level of importance for the issue', 'description';
	is $field->visibility, 'all', 'visibility';

	is scalar $field->options->@*, 2, 'two options';
	is $field->options->[0]{name}, 'High', 'first option name';
	is $field->options->[0]{color}, 'red', 'first option color';
	is $field->options->[0]{priority}, 1, 'first option priority';
	is $field->options->[0]{created_at}, '2025-01-15T10:30:15Z', 'option timestamp stays a string';
	is $field->options->[1]{id}, 2, 'second option id';
	ok ! defined $field->options->[1]{description}, 'second option has no description';

	isa_ok $field->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $field->created_at->moment, '2025-01-15T10:30:15Z', 'created_at keeps the moment';
	isa_ok $field->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $field->updated_at->moment, '2025-01-16T11:00:00Z', 'updated_at keeps the moment';

	my $text = $class->new( { %required, data_type => 'text', description => undef, options => undef } );
	isa_ok $text, $class, 'with undefined nullable fields';
	ok ! defined $text->description, 'undefined description stays undefined';
	ok ! defined $text->options, 'undefined options stays undefined';
	};

=item * missing required fields

Without one of its required fields, C<new> warns and returns nothing.

=cut

subtest 'missing required fields' => sub {
	foreach my $key ( sort keys %required ) {
		my %hash = %required;
		delete $hash{$key};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $field = $class->new( \%hash );
		ok ! defined $field, "no object without $key";
		is scalar @warnings, 1, "warns once without $key";
		like $warnings[0], qr/missing required key <\Q$key\E>/, "warning names $key";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not an issue field field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $field = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $field->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::IssueField>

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
