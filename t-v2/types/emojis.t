#!perl

=encoding utf8

=head1 NAME

emojis.t - test Ghojo::Type::Emojis

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Emojis>, which holds the emojis GitHub
knows and the URLs of their images.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Emojis';

my %emojis = (
	'+1'  => 'https://github.githubassets.com/images/icons/emoji/unicode/1f44d.png?v8',
	'100' => 'https://github.githubassets.com/images/icons/emoji/unicode/1f4af.png?v8',
	smile => 'https://github.githubassets.com/images/icons/emoji/unicode/1f604.png?v8',
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has its methods.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	isa_ok $class, 'Ghojo::Type::Base';
	isa_ok $class, 'Hash::AsObject';
	can_ok $class, qw(new names url_for);
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

The object keeps every emoji it is given, without a warning and without
changing the hash it is given, and has no emojis when it is given
nothing.

=cut

subtest 'new' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $hash = { %emojis };
	my $emojis = $class->new( $hash );
	isa_ok $emojis, $class;
	is_deeply [ sort keys $emojis->%* ], [ qw(+1 100 smile) ], 'keeps every emoji';
	is scalar @warnings, 0, 'does not warn';
	is ref $hash, 'HASH', 'leaves the hash unblessed';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ $empty->names ], [], 'no argument has no emojis';
	};

=item * names

C<names> lists the emoji names, sorted.

=cut

subtest 'names' => sub {
	my $emojis = $class->new( { %emojis } );
	is_deeply [ $emojis->names ], [ qw(+1 100 smile) ], 'sorted names';
	};

=item * url_for

C<url_for> returns an emoji's image URL, even for a name that can't be
a method name, and C<undef> without a warning for a missing emoji.

=cut

subtest 'url_for' => sub {
	my $emojis = $class->new( { %emojis } );
	is $emojis->url_for( 'smile' ), 'https://github.githubassets.com/images/icons/emoji/unicode/1f604.png?v8', 'smile';
	is $emojis->url_for( '+1' ),    'https://github.githubassets.com/images/icons/emoji/unicode/1f44d.png?v8', '+1';
	is $emojis->url_for( '100' ),   'https://github.githubassets.com/images/icons/emoji/unicode/1f4af.png?v8', '100';

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $emojis->url_for( 'ghojo-no-such-emoji' ), 'missing emoji is undef';
	is scalar @warnings, 0, 'missing emoji does not warn';
	};

=item * no fixed fields

The emoji names are the keys, so there is no fixed list of fields.

=cut

subtest 'no fixed fields' => sub {
	is_deeply [ $class->_accepts ], [], 'accepts no fixed fields';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Emojis>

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
