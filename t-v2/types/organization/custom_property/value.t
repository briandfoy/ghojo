#!perl

=encoding utf8

=head1 NAME

value.t - test Ghojo::Type::Organization::CustomProperty::Value

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::CustomProperty::Value>,
which holds a repository's value for a custom property.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::CustomProperty::Value';

my %value = (
	property_name => 'environment',
	value         => 'production',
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

The object keeps every field it is given, and has no fields when it is
given nothing.

=cut

subtest 'new' => sub {
	my $value = $class->new( { %value } );
	isa_ok $value, $class;
	is_deeply [ sort keys $value->%* ], [ sort keys %value ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value, which can be a string,
a list, or undefined.

=cut

subtest 'fields' => sub {
	my $value = $class->new( { %value } );
	is $value->property_name, 'environment', 'property_name';
	is $value->value, 'production', 'string value';

	my $list = $class->new( { %value, value => [ 'production', 'staging' ] } );
	is_deeply $list->value, [ 'production', 'staging' ], 'list value';

	my $unset = $class->new( { %value, value => undef } );
	ok ! defined $unset->value, 'undefined value stays undefined';
	};

=item * unknown keys

A key that is not a custom property value field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $value = $class->new( { property_name => 'environment', bogus => 1 } );
	is_deeply [ keys $value->%* ], [ 'property_name' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::CustomProperty::Value>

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
