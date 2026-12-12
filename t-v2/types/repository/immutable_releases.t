#!perl

=encoding utf8

=head1 NAME

immutable_releases.t - test Ghojo::Type::Repository::ImmutableReleases

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::ImmutableReleases>, which
says whether a repository has immutable releases.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::ImmutableReleases';

my %immutable = (
	enabled           => true,
	enforced_by_owner => false,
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
	my $object = $class->new( { %immutable } );
	isa_ok $object, $class;
	is_deeply [ sort keys $object->%* ], [ qw(enabled enforced_by_owner) ], 'keeps every field';
	};

=item * required fields

With no argument, or without C<enforced_by_owner>, C<new> warns and
returns nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key <enabled>/, 'warning names enabled';

	@warnings = ();
	my $missing = $class->new( { enabled => true } );
	ok ! defined $missing, 'missing enforced_by_owner returns nothing';
	is scalar @warnings, 1, 'missing enforced_by_owner warns once';
	like $warnings[0], qr/\Q$class\E is missing required key <enforced_by_owner>/, 'warning names the class and enforced_by_owner';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $object = $class->new( { %immutable } );
	ok $object->enabled, 'enabled';
	ok ! $object->enforced_by_owner, 'enforced_by_owner';
	};

=item * unknown keys

A key that is not one of its fields is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $object = $class->new( { %immutable, bogus => 1 } );
	is_deeply [ sort keys $object->%* ], [ qw(enabled enforced_by_owner) ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::ImmutableReleases>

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
