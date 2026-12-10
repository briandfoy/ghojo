#!perl

=encoding utf8

=head1 NAME

custom_property.t - test Ghojo::Type::Organization::CustomProperty

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::CustomProperty>, which
holds the definition of an organization's custom property.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::CustomProperty';

my %property = (
	property_name           => 'environment',
	url                     => 'https://api.github.com/orgs/github/properties/schema/environment',
	source_type             => 'organization',
	value_type              => 'single_select',
	required                => true,
	default_value           => 'production',
	description             => 'Prod or dev environment',
	allowed_values          => [ 'production', 'development' ],
	values_editable_by      => 'org_actors',
	regex                   => undef,
	require_explicit_values => false,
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

The object keeps every custom property field it is given, and has no
fields when it is given nothing.

=cut

subtest 'new' => sub {
	my $property = $class->new( { %property } );
	isa_ok $property, $class;
	is_deeply [ sort keys $property->%* ], [ sort keys %property ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $property = $class->new( { %property } );
	foreach my $field ( sort keys %property ) {
		is_deeply $property->$field(), $property{$field}, "$field";
		}
	};

=item * multi_select

A C<multi_select> property keeps a list as its default value.

=cut

subtest 'multi_select' => sub {
	my $property = $class->new( { %property, value_type => 'multi_select', default_value => [ 'production' ] } );
	is_deeply $property->default_value, [ 'production' ], 'default_value';
	};

=item * unknown keys

A key that is not a custom property field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $property = $class->new( { property_name => 'environment', bogus => 1 } );
	is_deeply [ keys $property->%* ], [ 'property_name' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::CustomProperty>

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
