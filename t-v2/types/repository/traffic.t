#!perl

=encoding utf8

=head1 NAME

traffic.t - test Ghojo::Type::Repository::Traffic

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Traffic>, which holds a
repository's views or clones over time.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Traffic';

my %required = (
	count   => 14850,
	uniques => 3782,
	);

my %views = (
	%required,
	views => [
		{ timestamp => '2016-10-10T00:00:00Z', count => 440, uniques => 143 },
		{ timestamp => '2016-10-11T00:00:00Z', count => 1308, uniques => 414 },
		],
	);

my %clones = (
	count   => 173,
	uniques => 128,
	clones  => [
		{ timestamp => '2016-10-10T00:00:00Z', count => 2, uniques => 1 },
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
fields, as views, and as clones.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ required => \%required ], [ views => \%views ], [ clones => \%clones ] ) {
		my( $name, $hash ) = $shape->@*;
		my $traffic = $class->new( { $hash->%* } );
		isa_ok $traffic, $class, $name;
		is_deeply [ sort keys $traffic->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value. Each entry in C<views>
and C<clones> is a L<Ghojo::Type::Repository::Traffic>, and its
C<timestamp> is a L<Ghojo::Type::Value::DateTime>.

=cut

subtest 'fields' => sub {
	my $views = $class->new( { %views } );
	is $views->count, 14850, 'count';
	is $views->uniques, 3782, 'uniques';
	ok ! defined $views->clones, 'views has no clones';
	ok ! defined $views->timestamp, 'views has no timestamp';

	is scalar $views->views->@*, 2, 'two views';
	my $day = $views->views->[1];
	isa_ok $day, $class, 'a view';
	is $day->count, 1308, 'view count';
	is $day->uniques, 414, 'view uniques';
	isa_ok $day->timestamp, 'Ghojo::Type::Value::DateTime', 'view timestamp';
	is $day->timestamp->moment, '2016-10-11T00:00:00Z', 'view timestamp keeps the moment';

	my $clones = $class->new( { %clones } );
	is $clones->count, 173, 'clones count';
	is $clones->uniques, 128, 'clones uniques';
	ok ! defined $clones->views, 'clones has no views';
	is scalar $clones->clones->@*, 1, 'one clone';
	isa_ok $clones->clones->[0], $class, 'a clone';
	is $clones->clones->[0]->count, 2, 'clone count';

	my $none = $class->new( { %required, views => [] } );
	is_deeply $none->views, [], 'empty views stays empty';

	is ref $views{views}[0], 'HASH', 'does not change the hash it is given';
	};

=item * missing required fields

Without one of its required fields, C<new> warns and returns nothing.
An entry in C<views> without one is left out, with a warning.

=cut

subtest 'missing required fields' => sub {
	foreach my $field ( sort keys %required ) {
		my %hash = %required;
		delete $hash{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $traffic = $class->new( \%hash );
		ok ! defined $traffic, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	subtest 'no argument' => sub {
		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		ok ! defined $class->new, 'no object with no argument';
		};

	subtest 'entry without uniques' => sub {
		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $traffic = $class->new( { %required, views => [
			{ timestamp => '2016-10-10T00:00:00Z', count => 440 },
			{ timestamp => '2016-10-11T00:00:00Z', count => 1308, uniques => 414 },
			] } );
		isa_ok $traffic, $class;
		is scalar $traffic->views->@*, 1, 'leaves out the entry';
		is $traffic->views->[0]->count, 1308, 'keeps the good entry';
		is scalar @warnings, 1, 'warns once';
		like $warnings[0], qr/missing required key <uniques>/, 'warning names uniques';
		};
	};

=item * unknown keys

A key that is not a traffic field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $traffic = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $traffic->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Traffic>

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
