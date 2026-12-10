#!perl

=encoding utf8

=head1 NAME

language.t - test Ghojo::Type::Repository::Language

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Language>, one language
GitHub detected in a repository and its byte count.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Language';

my %python = ( key => 'Python', value => 7769 );

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has its methods.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	isa_ok $class, 'Ghojo::Type::Base';
	isa_ok $class, 'Hash::AsObject';
	can_ok $class, qw(new key value name bytes);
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

	my $hash = { %python };
	my $language = $class->new( $hash );
	isa_ok $language, $class;
	is_deeply [ sort keys $language->%* ], [ qw(key value) ], 'keeps key and value';
	is scalar @warnings, 0, 'does not warn';
	is ref $hash, 'HASH', 'leaves the hash unblessed';
	};

=item * name and bytes

C<name> is the key and C<bytes> is the value, even when it is 0.

=cut

subtest 'name and bytes' => sub {
	my $language = $class->new( { %python } );
	is $language->name, 'Python', 'name';
	is $language->bytes, 7769, 'bytes';

	is $class->new( { key => 'Perl', value => 0 } )->bytes, 0, 'zero bytes';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Language>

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
