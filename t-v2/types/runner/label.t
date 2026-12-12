#!perl

=encoding utf8

=head1 NAME

label.t - test Ghojo::Type::Runner::Label

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Runner::Label>, which holds a label on
a self-hosted runner.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Runner::Label';

my %required = (
	name => 'self-hosted',
	);

my %full = (
	%required,
	id   => 5,
	type => 'read-only',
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
		my $label = $class->new( { $hash->%* } );
		isa_ok $label, $class, $name;
		is_deeply [ sort keys $label->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $label = $class->new( { %full } );
	is $label->id, 5, 'id';
	is $label->name, 'self-hosted', 'name';
	is $label->type, 'read-only', 'type';
	};

=item * missing required fields

Without C<name>, C<new> warns and returns nothing.

=cut

subtest 'missing required fields' => sub {
	my %hash = %full;
	delete $hash{name};

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new( \%hash ), 'no object without name';
	is scalar @warnings, 1, 'warns once without name';
	like $warnings[0], qr/missing required key <name>/, 'warning names name';

	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a runner label field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $label = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $label->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Runner::Label>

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
