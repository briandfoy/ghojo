#!perl

=encoding utf8

=head1 NAME

branch.t - test Ghojo::Type::Repository::Branch

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Branch>, which holds a
branch in a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Branch';

my %listed = (
	name           => 'main',
	commit         => {
		sha => '7fd1a60b01f91b314f59955a4e4d4e80d8edf11d',
		url => 'https://api.github.com/repos/octocat/Hello-World/commits/7fd1a60b01f91b314f59955a4e4d4e80d8edf11d',
		},
	protected      => true,
	protection     => { enabled => true },
	protection_url => 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection',
	);

my %full = (
	%listed,
	commit                          => {
		sha     => '7fd1a60b01f91b314f59955a4e4d4e80d8edf11d',
		url     => 'https://api.github.com/repos/octocat/Hello-World/commits/7fd1a60b01f91b314f59955a4e4d4e80d8edf11d',
		node_id => 'MDY6Q29tbWl0N2ZkMWE2MGIwMWY5MWIzMTRmNTk5NTVhNGU0ZDRlODBkOGVkZjExZA==',
		},
	_links                          => {
		self => 'https://api.github.com/repos/octocat/Hello-World/branches/main',
		html => 'https://github.com/octocat/Hello-World/tree/main',
		},
	pattern                         => 'mas*',
	required_approving_review_count => 1,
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

The object keeps every field it is given, as a branch in a list and as
one branch.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ listed => \%listed ], [ full => \%full ] ) {
		my( $name, $hash ) = $shape->@*;
		my $branch = $class->new( { $hash->%* } );
		isa_ok $branch, $class, $name;
		is_deeply [ sort keys $branch->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, C<commit> is a
L<Ghojo::Type::Repository::Commit>, and C<protection> is a
L<Ghojo::Type::Repository::Branch::Protection>.

=cut

subtest 'fields' => sub {
	my $branch = $class->new( { %full } );
	is $branch->name, 'main', 'name';
	ok $branch->protected, 'protected';
	is $branch->protection_url, 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection', 'protection_url';
	is $branch->pattern, 'mas*', 'pattern';
	is $branch->required_approving_review_count, 1, 'required_approving_review_count';
	is $branch->{_links}{html}, 'https://github.com/octocat/Hello-World/tree/main', '_links html';

	isa_ok $branch->commit, 'Ghojo::Type::Repository::Commit', 'commit';
	is $branch->commit->sha, '7fd1a60b01f91b314f59955a4e4d4e80d8edf11d', 'commit sha';
	is $branch->commit->node_id, 'MDY6Q29tbWl0N2ZkMWE2MGIwMWY5MWIzMTRmNTk5NTVhNGU0ZDRlODBkOGVkZjExZA==', 'commit node_id';

	isa_ok $branch->protection, 'Ghojo::Type::Repository::Branch::Protection', 'protection';
	ok $branch->protection->enabled, 'protection enabled';

	my $listed = $class->new( { %listed } );
	isa_ok $listed->commit, 'Ghojo::Type::Repository::Commit', 'listed commit';
	is $listed->commit->url, 'https://api.github.com/repos/octocat/Hello-World/commits/7fd1a60b01f91b314f59955a4e4d4e80d8edf11d', 'listed commit url';
	ok ! defined $listed->pattern, 'listed has no pattern';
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
		my %missing = %full;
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

A key that is not a branch field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $branch = $class->new( { %listed, bogus => 1 } );
	is_deeply [ sort keys $branch->%* ], [ sort keys %listed ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Branch>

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
