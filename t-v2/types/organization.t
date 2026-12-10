#!perl

=encoding utf8

=head1 NAME

organization.t - test Ghojo::Type::Organization

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization>, a GitHub organization in
any of the shapes GitHub sends.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization';

my %simple = (
	login              => 'github',
	id                 => 1,
	node_id            => 'MDEyOk9yZ2FuaXphdGlvbjE=',
	url                => 'https://api.github.com/orgs/github',
	repos_url          => 'https://api.github.com/orgs/github/repos',
	events_url         => 'https://api.github.com/orgs/github/events',
	hooks_url          => 'https://api.github.com/orgs/github/hooks',
	issues_url         => 'https://api.github.com/orgs/github/issues',
	members_url        => 'https://api.github.com/orgs/github/members{/member}',
	public_members_url => 'https://api.github.com/orgs/github/public_members{/member}',
	avatar_url         => 'https://github.com/images/error/octocat_happy.gif',
	description        => 'A great organization',
	);

my %full = (
	%simple,
	name                                     => 'github',
	company                                  => 'GitHub',
	blog                                     => 'https://github.com/blog',
	location                                 => 'San Francisco',
	email                                    => 'octocat@github.com',
	twitter_username                         => 'github',
	is_verified                              => true,
	has_organization_projects                => true,
	has_repository_projects                  => true,
	public_repos                             => 2,
	public_gists                             => 1,
	followers                                => 20,
	following                                => 0,
	html_url                                 => 'https://github.com/octocat',
	type                                     => 'Organization',
	total_private_repos                      => 100,
	owned_private_repos                      => 100,
	private_gists                            => 81,
	disk_usage                               => 10000,
	collaborators                            => 8,
	billing_email                            => 'mona@github.com',
	plan                                     => { name => 'Medium', space => 400, private_repos => 20, filled_seats => 4, seats => 5 },
	default_repository_permission            => 'read',
	members_can_create_repositories          => true,
	two_factor_requirement_enabled           => true,
	members_allowed_repository_creation_type => 'all',
	web_commit_signoff_required              => false,
	);

my %timestamps = (
	created_at  => '2008-01-14T04:33:35Z',
	updated_at  => '2014-03-03T18:58:10Z',
	archived_at => undef,
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Owner>,
L<Ghojo::Type::Base>, and L<Hash::AsObject>, and has C<new>.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	isa_ok $class, 'Ghojo::Type::Owner';
	isa_ok $class, 'Ghojo::Type::Base';
	isa_ok $class, 'Hash::AsObject';
	can_ok $class, qw(new);
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

The object keeps every organization field it is given, in the short
record and in the full one, and has no fields when it is given nothing.

=cut

subtest 'new' => sub {
	foreach my $hash ( \%simple, { %full, %timestamps } ) {
		my $org = $class->new( { $hash->%* } );
		isa_ok $org, $class;
		is_deeply [ sort keys $org->%* ], [ sort keys $hash->%* ], 'keeps every field';
		}

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $org = $class->new( { %full } );
	foreach my $field ( sort keys %full ) {
		is_deeply $org->$field(), $full{$field}, "$field";
		}
	};

=item * timestamps

C<created_at>, C<updated_at>, and C<archived_at> are
L<Ghojo::Type::Value::DateTime> objects, and an undefined one stays
undefined.

=cut

subtest 'timestamps' => sub {
	my $org = $class->new( { %simple, %timestamps, archived_at => '2020-06-01T00:00:00Z' } );
	foreach my $field ( qw(created_at updated_at archived_at) ) {
		isa_ok $org->$field(), 'Ghojo::Type::Value::DateTime', $field;
		}
	is $org->created_at->as_utc_string, '2008-01-14T04:33:35Z', 'created_at keeps the time';
	is $org->archived_at->as_utc_string, '2020-06-01T00:00:00Z', 'archived_at keeps the time';

	my $undefined = $class->new( { %simple, %timestamps } );
	ok ! defined $undefined->archived_at, 'undefined archived_at stays undefined';
	};

=item * unknown keys

A key that is not an organization field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $org = $class->new( { login => 'github', bogus => 1 } );
	is_deeply [ keys $org->%* ], [ 'login' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization>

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
