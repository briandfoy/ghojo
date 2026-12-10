#!perl

=encoding utf8

=head1 NAME

emoji.t - test Ghojo::Type::Emoji

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Emoji>, one emoji GitHub knows and
the URL of its image.

=head1 TESTS

=over 4

=cut

use v5.40;
use utf8;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Emoji';

my %thumbs_up = (
	key   => '+1',
	value => 'https://github.githubassets.com/images/icons/emoji/unicode/1f44d.png?v8',
	);

my %flag = (
	key   => 'us',
	value => 'https://github.githubassets.com/images/icons/emoji/unicode/1f1fa-1f1f8.png?v8',
	);

my %octocat = (
	key   => 'octocat',
	value => 'https://github.githubassets.com/images/icons/emoji/octocat.png?v8',
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has its methods.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	isa_ok $class, 'Ghojo::Type::Base';
	isa_ok $class, 'Hash::AsObject';
	can_ok $class, qw(new key value name url character chr ord);
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

The object keeps C<key> and C<value> without a warning and without
changing the hash it is given.

=cut

subtest 'new' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $hash = { %thumbs_up };
	my $emoji = $class->new( $hash );
	isa_ok $emoji, $class;
	is_deeply [ sort keys $emoji->%* ], [ qw(key value) ], 'keeps key and value';
	is scalar @warnings, 0, 'does not warn';
	is ref $hash, 'HASH', 'leaves the hash unblessed';
	};

=item * name and url

C<name> is the key and C<url> is the value.

=cut

subtest 'name and url' => sub {
	my $emoji = $class->new( { %thumbs_up } );
	is $emoji->name, '+1', 'name';
	is $emoji->url, 'https://github.githubassets.com/images/icons/emoji/unicode/1f44d.png?v8', 'url';
	};

=item * character

C<character> is the emoji's character, all of its code points for an
emoji made of several, and C<undef> without a warning for one of
GitHub's own images.

=cut

subtest 'character' => sub {
	is $class->new( { %thumbs_up } )->character, '👍', 'one code point';
	is $class->new( { %flag } )->character, '🇺🇸', 'two code points';

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new( { %octocat } )->character, 'GitHub image is undef';
	is scalar @warnings, 0, 'GitHub image does not warn';
	};

=item * chr

C<chr> is the same as C<character>.

=cut

subtest 'chr' => sub {
	is $class->new( { %thumbs_up } )->chr, '👍', 'one code point';
	is $class->new( { %flag } )->chr, '🇺🇸', 'two code points';
	ok ! defined $class->new( { %octocat } )->chr, 'GitHub image is undef';
	};

=item * ord

In list context, C<ord> is every code point of the emoji's character.
In scalar context, it is the first. A GitHub image has none, and its
scalar C<ord> is C<undef>, without a warning.

=cut

subtest 'ord' => sub {
	is_deeply [ $class->new( { %thumbs_up } )->ord ], [ 0x1f44d ], 'one code point';
	is_deeply [ $class->new( { %flag } )->ord ], [ 0x1f1fa, 0x1f1f8 ], 'two code points';

	is scalar $class->new( { %thumbs_up } )->ord, 0x1f44d, 'scalar, one code point';
	is scalar $class->new( { %flag } )->ord, 0x1f1fa, 'scalar, first of two code points';

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	is_deeply [ $class->new( { %octocat } )->ord ], [], 'GitHub image has no code points';
	ok ! defined scalar $class->new( { %octocat } )->ord, 'GitHub image scalar is undef';
	is scalar @warnings, 0, 'GitHub image does not warn';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Emoji>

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
