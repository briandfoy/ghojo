#!perl

=encoding utf8

=head1 NAME

runner.t - test Ghojo::Type::Runner

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Runner>, which holds a self-hosted
runner.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Runner';

my %required = (
	id     => 23,
	name   => 'MBP',
	os     => 'macos',
	status => 'online',
	busy   => true,
	labels => [
		{ id => 5,  name => 'self-hosted', type => 'read-only' },
		{ id => 21, name => 'no-gpu',      type => 'custom'    },
		],
	);

my %full = (
	%required,
	runner_group_id => 1,
	ephemeral       => false,
	version         => '2.323.0',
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

Each field is a method that returns its value, each label is a
L<Ghojo::Type::Runner::Label>, and an undefined C<version> stays
undefined.

=cut

subtest 'fields' => sub {
	my $runner = $class->new( { %full } );
	is $runner->id, 23, 'id';
	is $runner->name, 'MBP', 'name';
	is $runner->os, 'macos', 'os';
	is $runner->status, 'online', 'status';
	ok $runner->busy, 'busy';
	ok ! $runner->ephemeral, 'ephemeral';
	is $runner->runner_group_id, 1, 'runner_group_id';
	is $runner->version, '2.323.0', 'version';

	is scalar $runner->labels->@*, 2, 'two labels';
	isa_ok $runner->labels->[0], 'Ghojo::Type::Runner::Label', 'first label';
	is $runner->labels->[0]->name, 'self-hosted', 'first label name';
	is $runner->labels->[1]->type, 'custom', 'second label type';

	my $new = $class->new( { %required, version => undef } );
	isa_ok $new, $class, 'with undefined version';
	ok ! defined $new->version, 'undefined version stays undefined';

	my $bare = $class->new( { %required, labels => [] } );
	is_deeply $bare->labels, [], 'no labels is an empty array';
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

A key that is not a runner field is left out, with a warning.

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

L<Ghojo::Type::Runner>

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
