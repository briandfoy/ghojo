#!perl

=encoding utf8

=head1 NAME

tag_membership.t - test Ghojo::Type::Repository::Automation::TagMembership

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Automation::TagMembership>,
which holds the tags an automation belongs to.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Automation::TagMembership';

my %membership = (
	automation_id       => 'automation-1',
	tag_ids             => [ 'tag-1' ],
	unavailable_tag_ids => [ 'tag-old' ],
	version             => '2',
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
	my $membership = $class->new( { %membership } );
	isa_ok $membership, $class;
	is_deeply [ sort keys $membership->%* ], [ sort keys %membership ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, and the tag lists are
array references of tag IDs, which may be empty.

=cut

subtest 'fields' => sub {
	my $membership = $class->new( { %membership } );
	is $membership->automation_id, 'automation-1', 'automation_id';
	is_deeply $membership->tag_ids, [ 'tag-1' ], 'tag_ids';
	is_deeply $membership->unavailable_tag_ids, [ 'tag-old' ], 'unavailable_tag_ids';
	is $membership->version, '2', 'version';

	my $detached = $class->new( { %membership, tag_ids => [], unavailable_tag_ids => [] } );
	is_deeply $detached->tag_ids, [], 'empty tag_ids';
	is_deeply $detached->unavailable_tag_ids, [], 'empty unavailable_tag_ids';
	};

=item * required fields

Without one of the required fields, or with no argument at all, C<new>
warns and returns nothing.

=cut

subtest 'required fields' => sub {
	{
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $membership = $class->new;
	ok ! defined $membership, 'no object with no argument';
	is scalar @warnings, 1, 'warns once with no argument';
	like $warnings[0], qr/\Q$class\E is missing required key/, 'warning names the class';
	}

	foreach my $field ( qw(automation_id tag_ids unavailable_tag_ids version) ) {
		my %missing = %membership;
		delete $missing{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $membership = $class->new( { %missing } );
		ok ! defined $membership, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}
	};

=item * unknown keys

A key that is not a tag membership field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $membership = $class->new( { %membership, bogus => 1 } );
	is_deeply [ sort keys $membership->%* ], [ sort keys %membership ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Automation::TagMembership>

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
