#!perl

=encoding utf8

=head1 NAME

autofix.t - test Ghojo::Type::Repository::CodeScanningAlert::Autofix

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::CodeScanningAlert::Autofix>,
which holds the autofix for a code scanning alert.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::CodeScanningAlert::Autofix';

my %required = (
	status      => 'success',
	description => 'This fixes an XSS vulnerability by escaping the user input.',
	started_at  => '2024-02-14T12:29:18Z',
	);

my %pending = (
	status      => 'pending',
	description => undef,
	started_at  => '2024-02-14T12:29:18Z',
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

The object keeps every field it is given, as a finished autofix and as
a pending one.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ success => \%required ], [ pending => \%pending ] ) {
		my( $name, $hash ) = $shape->@*;
		my $autofix = $class->new( { $hash->%* } );
		isa_ok $autofix, $class, $name;
		is_deeply [ sort keys $autofix->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, C<started_at> is a
L<Ghojo::Type::Value::DateTime>, and a pending autofix has no
description.

=cut

subtest 'fields' => sub {
	my $autofix = $class->new( { %required } );
	is $autofix->status, 'success', 'status';
	is $autofix->description, 'This fixes an XSS vulnerability by escaping the user input.', 'description';
	isa_ok $autofix->started_at, 'Ghojo::Type::Value::DateTime', 'started_at';
	is $autofix->started_at->moment, '2024-02-14T12:29:18Z', 'started_at keeps the moment';

	my $pending = $class->new( { %pending } );
	is $pending->status, 'pending', 'pending status';
	ok ! defined $pending->description, 'pending has no description';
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
		my $autofix = $class->new( \%hash );
		ok ! defined $autofix, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not an autofix field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $autofix = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $autofix->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::CodeScanningAlert::Autofix>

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
