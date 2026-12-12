#!perl

=encoding utf8

=head1 NAME

concurrency_group.t - test Ghojo::Type::Repository::ConcurrencyGroup

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::ConcurrencyGroup>, which
holds a GitHub Actions concurrency group in a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::ConcurrencyGroup';

my %group = (
	group_name    => 'deploy-production',
	group_url     => 'https://api.github.com/repos/octocat/hello-world/actions/concurrency_groups/deploy-production',
	total_count   => 2,
	group_members => [
		{
		run_id       => 30433642,
		run_name     => 'Deploy',
		run_url      => 'https://api.github.com/repos/octocat/hello-world/actions/runs/30433642',
		run_html_url => 'https://github.com/octocat/hello-world/actions/runs/30433642',
		status       => 'in_progress',
		},
		{
		run_id       => 30433643,
		run_name     => 'Deploy',
		run_url      => undef,
		run_html_url => undef,
		job_id       => 399444496,
		job_name     => 'deploy',
		status       => 'pending',
		},
		],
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
	my $group = $class->new( { %group } );
	isa_ok $group, $class;
	is_deeply [ sort keys $group->%* ], [ qw(group_members group_name group_url total_count) ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, and the members stay
hash references.

=cut

subtest 'fields' => sub {
	my $group = $class->new( { %group } );
	is $group->group_name, 'deploy-production', 'group_name';
	is $group->group_url, 'https://api.github.com/repos/octocat/hello-world/actions/concurrency_groups/deploy-production', 'group_url';
	is $group->total_count, 2, 'total_count';

	is scalar $group->group_members->@*, 2, 'two members';
	is ref $group->group_members->[0], 'HASH', 'member is a hash';
	is $group->group_members->[0]{run_id}, 30433642, 'first member run_id';
	is $group->group_members->[0]{status}, 'in_progress', 'first member status';
	is $group->group_members->[1]{job_name}, 'deploy', 'second member job_name';
	ok ! defined $group->group_members->[1]{run_url}, 'second member has no run_url';

	my $empty = $class->new( { %group, total_count => 0, group_members => [] } );
	isa_ok $empty, $class, 'with no members';
	is_deeply $empty->group_members, [], 'no members';
	};

=item * missing required fields

Without one of its fields, C<new> warns and returns nothing. With no
argument, it does the same.

=cut

subtest 'missing required fields' => sub {
	foreach my $field ( qw(group_members group_name group_url total_count) ) {
		my %hash = %group;
		delete $hash{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $group = $class->new( \%hash );
		ok ! defined $group, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/\Q$class\E is missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	is scalar @warnings, 1, 'no argument warns once';
	};

=item * unknown keys

A key that is not a concurrency group field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $group = $class->new( { %group, bogus => 1 } );
	is_deeply [ sort keys $group->%* ], [ qw(group_members group_name group_url total_count) ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::ConcurrencyGroup>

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
