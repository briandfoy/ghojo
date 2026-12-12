#!perl

=encoding utf8

=head1 NAME

hash_algorithm.t - test Ghojo::Type::Repository::HashAlgorithm

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::HashAlgorithm>, which
holds the Git hash algorithm a repository uses.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::HashAlgorithm';

my %algorithm = (
	hash_algorithm => 'sha1',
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

The object keeps every field it is given.

=cut

subtest 'new' => sub {
	my $object = $class->new( { %algorithm } );
	isa_ok $object, $class;
	is_deeply [ sort keys $object->%* ], [ 'hash_algorithm' ], 'keeps every field';
	};

=item * required fields

With no argument, or without C<hash_algorithm>, C<new> warns and
returns nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key <hash_algorithm>/, 'warning names hash_algorithm';

	@warnings = ();
	my $missing = $class->new( { } );
	ok ! defined $missing, 'missing hash_algorithm returns nothing';
	is scalar @warnings, 1, 'missing hash_algorithm warns once';
	like $warnings[0], qr/\Q$class\E/, 'warning names the class';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $sha1 = $class->new( { %algorithm } );
	is $sha1->hash_algorithm, 'sha1', 'hash_algorithm sha1';

	my $sha256 = $class->new( { hash_algorithm => 'sha256' } );
	is $sha256->hash_algorithm, 'sha256', 'hash_algorithm sha256';
	};

=item * unknown keys

A key that is not one of its fields is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $object = $class->new( { %algorithm, bogus => 1 } );
	is_deeply [ keys $object->%* ], [ 'hash_algorithm' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::HashAlgorithm>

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
