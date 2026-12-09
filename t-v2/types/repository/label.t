#!perl

=encoding utf8

=head1 NAME

label.t - test Ghojo::Type::Repository::Label

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Label>, which holds a label
in a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Label';

my %label = (
	id          => 208045946,
	node_id     => 'MDU6TGFiZWwyMDgwNDU5NDY=',
	url         => 'https://api.github.com/repos/octocat/Hello-World/labels/bug',
	name        => 'bug',
	description => "Something isn't working",
	color       => 'f29513',
	default     => true,
	archived_at => undef,
	archived_by => undef,
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has C<new>.

=cut

subtest 'sanity' => sub {
	use_ok( $class );
	isa_ok( $class, 'Ghojo::Type::Base' );
	isa_ok( $class, 'Hash::AsObject' );
	can_ok( $class, qw(new) );
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

The object keeps every label field it is given, and has no fields when
it is given nothing.

=cut

subtest 'new' => sub {
	my $label = $class->new( { %label } );
	isa_ok( $label, $class );
	is_deeply( [ sort keys $label->%* ], [ sort keys %label ], 'keeps every field' );

	my $empty = $class->new;
	isa_ok( $empty, $class, 'with no argument' );
	is_deeply( [ keys $empty->%* ], [], 'no argument has no fields' );
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $label = $class->new( { %label } );
	foreach my $field ( sort keys %label ) {
		is( $label->$field(), $label{$field}, "$field" );
		}
	};

=item * unknown keys

A key that is not a label field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $label = $class->new( { name => 'bug', bogus => 1 } );
	is_deeply( [ keys $label->%* ], [ 'name' ], 'leaves out the unknown key' );
	is( scalar @warnings, 1, 'warns once' );
	like( $warnings[0], qr/does not accept key <bogus>/, 'warning names the key' );
	};

=item * archived_at

An archived label's C<archived_at> is a L<Ghojo::Type::Value::DateTime>
object, and an undefined one stays undefined.

=cut

subtest 'archived_at' => sub {
	my $archived = $class->new( { %label, archived_at => '2024-05-01T12:00:00Z' } );
	isa_ok( $archived->archived_at, 'Ghojo::Type::Value::DateTime', 'archived_at' );
	is( $archived->archived_at->moment, '2024-05-01T12:00:00Z', 'keeps the moment' );

	my $label = $class->new( { %label } );
	ok( ! defined $label->archived_at, 'undefined archived_at stays undefined' );
	};

done_testing();

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Label>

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
