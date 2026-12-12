#!perl

=encoding utf8

=head1 NAME

short.t - test Ghojo::Type::Repository::Branch::Short

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Branch::Short>, which
holds a branch with only its name and head commit.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Branch::Short';

my %branch = (
	name      => 'main',
	commit    => {
		sha => 'c5b97d5ae6c19d5c5df71a34c7fbeeda2479ccbc',
		url => 'https://api.github.com/repos/octocat/Hello-World/commits/c5b97d5ae6c19d5c5df71a34c7fbeeda2479ccbc',
		},
	protected => true,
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
	my $branch = $class->new( { %branch } );
	isa_ok $branch, $class;
	is_deeply [ sort keys $branch->%* ], [ sort keys %branch ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, and the commit is a
plain hash.

=cut

subtest 'fields' => sub {
	my $branch = $class->new( { %branch } );
	is $branch->name, 'main', 'name';
	ok $branch->protected, 'protected';
	is ref $branch->commit, 'HASH', 'commit is a plain hash';
	is $branch->commit->{sha}, 'c5b97d5ae6c19d5c5df71a34c7fbeeda2479ccbc', 'commit sha';
	is $branch->commit->{url}, 'https://api.github.com/repos/octocat/Hello-World/commits/c5b97d5ae6c19d5c5df71a34c7fbeeda2479ccbc', 'commit url';

	my $open = $class->new( { %branch, protected => false } );
	ok ! $open->protected, 'not protected';
	};

=item * required fields

Without one of the required fields, or with no argument at all, C<new>
warns and returns nothing.

=cut

subtest 'required fields' => sub {
	{
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $branch = $class->new;
	ok ! defined $branch, 'no object with no argument';
	is scalar @warnings, 1, 'warns once with no argument';
	like $warnings[0], qr/\Q$class\E is missing required key/, 'warning names the class';
	}

	foreach my $field ( qw(name commit protected) ) {
		my %missing = %branch;
		delete $missing{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $branch = $class->new( { %missing } );
		ok ! defined $branch, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}
	};

=item * unknown keys

A key that is not a short branch field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $branch = $class->new( { %branch, bogus => 1 } );
	is_deeply [ sort keys $branch->%* ], [ sort keys %branch ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Branch::Short>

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
