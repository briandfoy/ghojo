#!perl

=encoding utf8

=head1 NAME

base.t - test Ghojo::Type::Base

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Base>, the class every type inherits
from.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Base';

=item * sanity

The module loads, inherits from L<Hash::AsObject>, and has C<new>.

=cut

subtest 'sanity' => sub {
	use_ok( $class );
	isa_ok( $class, 'Hash::AsObject' );
	can_ok( $class, qw(new) );
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * accepts nothing

The base class accepts no fields, so it leaves out every key, with a
warning for each.

=cut

subtest 'accepts nothing' => sub {
	my $empty = $class->new;
	isa_ok( $empty, $class, 'with no argument' );
	is_deeply( [ keys $empty->%* ], [], 'no argument has no fields' );

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $object = $class->new( { name => 'x' } );
	is_deeply( [ keys $object->%* ], [], 'leaves out the key' );
	is( scalar @warnings, 1, 'warns once' );
	like( $warnings[0], qr/does not accept key <name>/, 'warning names the key' );
	};

=item * invalid

A subclass whose data is not valid makes C<new> return nothing.

=cut

package Local::Invalid {
	use parent -norequire, 'Ghojo::Type::Base';
	sub _accepts ( $class ) { qw(name) }
	sub _validate ( $self ) { false }
	}

subtest 'invalid' => sub {
	my @got = Local::Invalid->new( { name => 'x' } );
	is( scalar @got, 0, 'returns nothing' );
	};

done_testing();

=back

=head1 SEE ALSO

L<Ghojo::Type::Base>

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
