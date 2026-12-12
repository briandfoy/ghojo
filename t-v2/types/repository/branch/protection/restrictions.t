#!perl

=encoding utf8

=head1 NAME

restrictions.t - test Ghojo::Type::Repository::Branch::Protection::Restrictions

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Branch::Protection::Restrictions>,
which holds the users, teams, and apps that may push to a protected
branch.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Branch::Protection::Restrictions';

my $base = 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection/restrictions';

my %restrictions = (
	url       => $base,
	users_url => "$base/users",
	teams_url => "$base/teams",
	apps_url  => "$base/apps",
	users     => [ { login => 'octocat', id => 1, type => 'User', site_admin => false } ],
	teams     => [ { id => 1, slug => 'justice-league', name => 'Justice League', privacy => 'closed' } ],
	apps      => [ {
		id           => 1,
		slug         => 'octoapp',
		node_id      => 'MDExOkludGVncmF0aW9uMQ==',
		name         => 'Octocat App',
		description  => 'An app for the tests',
		owner        => { login => 'octocat', id => 1, type => 'User', site_admin => false },
		external_url => 'https://example.com',
		html_url     => 'https://github.com/apps/octoapp',
		permissions  => { contents => 'read' },
		events       => [ 'push' ],
		created_at   => '2017-07-08T16:18:44-04:00',
		updated_at   => '2017-07-08T16:18:44-04:00',
		} ],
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
	my $restrictions = $class->new( { %restrictions } );
	isa_ok $restrictions, $class;
	is_deeply [ sort keys $restrictions->%* ], [ sort keys %restrictions ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, and the users, teams,
and apps are objects.

=cut

subtest 'fields' => sub {
	my $restrictions = $class->new( { %restrictions } );
	is $restrictions->url, 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection/restrictions', 'url';
	is $restrictions->users_url, 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection/restrictions/users', 'users_url';
	is $restrictions->teams_url, 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection/restrictions/teams', 'teams_url';
	is $restrictions->apps_url, 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection/restrictions/apps', 'apps_url';

	is scalar $restrictions->users->@*, 1, 'one user';
	isa_ok $restrictions->users->[0], 'Ghojo::Type::User', 'user';
	is $restrictions->users->[0]->login, 'octocat', 'user login';

	is scalar $restrictions->teams->@*, 1, 'one team';
	isa_ok $restrictions->teams->[0], 'Ghojo::Type::Organization::Team', 'team';
	is $restrictions->teams->[0]->slug, 'justice-league', 'team slug';

	is scalar $restrictions->apps->@*, 1, 'one app';
	isa_ok $restrictions->apps->[0], 'Ghojo::Type::App', 'app';
	is $restrictions->apps->[0]->slug, 'octoapp', 'app slug';

	my $empty = $class->new( { %restrictions, users => [], teams => [], apps => [] } );
	is_deeply $empty->users, [], 'no users';
	is_deeply $empty->teams, [], 'no teams';
	is_deeply $empty->apps, [], 'no apps';
	};

=item * required fields

Without one of the required fields, or with no argument at all, C<new>
warns and returns nothing.

=cut

subtest 'required fields' => sub {
	{
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $restrictions = $class->new;
	ok ! defined $restrictions, 'no object with no argument';
	is scalar @warnings, 1, 'warns once with no argument';
	like $warnings[0], qr/\Q$class\E is missing required key/, 'warning names the class';
	}

	foreach my $field ( qw(url users_url teams_url apps_url users teams apps) ) {
		my %missing = %restrictions;
		delete $missing{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $restrictions = $class->new( { %missing } );
		ok ! defined $restrictions, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}
	};

=item * unknown keys

A key that is not a restrictions field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $restrictions = $class->new( { %restrictions, bogus => 1 } );
	is_deeply [ sort keys $restrictions->%* ], [ sort keys %restrictions ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Branch::Protection::Restrictions>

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
