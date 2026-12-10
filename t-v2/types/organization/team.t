#!perl

=encoding utf8

=head1 NAME

team.t - test Ghojo::Type::Organization::Team

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::Team>, a team in an
organization in any of the shapes GitHub sends.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::Team';

my %simple = (
	id                   => 1,
	node_id              => 'MDQ6VGVhbTE=',
	url                  => 'https://api.github.com/teams/1',
	html_url             => 'https://github.com/orgs/github/teams/justice-league',
	name                 => 'Justice League',
	slug                 => 'justice-league',
	description          => 'A great team.',
	privacy              => 'closed',
	notification_setting => 'notifications_enabled',
	permission           => 'admin',
	members_url          => 'https://api.github.com/teams/1/members{/member}',
	repositories_url     => 'https://api.github.com/teams/1/repos',
	type                 => 'organization',
	organization_id      => 37,
	);

my %full = (
	%simple,
	members_count => 3,
	repos_count   => 10,
	ldap_dn       => 'uid=asdf,ou=users,dc=github,dc=com',
	);

my %timestamps = (
	created_at => '2017-07-14T16:53:42Z',
	updated_at => '2017-08-17T12:37:15Z',
	);

my %parent = (
	id   => 2,
	name => 'Heroes',
	slug => 'heroes',
	);

my %organization = (
	login => 'github',
	id    => 1,
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and
L<Hash::AsObject>, and has C<new>.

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

The object keeps every team field it is given, in the small record and
in the full one, and has no fields when it is given nothing.

=cut

subtest 'new' => sub {
	my %hash = ( %full, %timestamps, parent => { %parent }, organization => { %organization } );
	foreach my $hash ( \%simple, \%hash ) {
		my $team = $class->new( { $hash->%* } );
		isa_ok $team, $class;
		is_deeply [ sort keys $team->%* ], [ sort keys $hash->%* ], 'keeps every field';
		}

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $team = $class->new( { %full } );
	foreach my $field ( sort keys %full ) {
		is $team->$field(), $full{$field}, "$field";
		}
	};

=item * timestamps

C<created_at> and C<updated_at> are L<Ghojo::Type::Value::DateTime>
objects.

=cut

subtest 'timestamps' => sub {
	my $team = $class->new( { %full, %timestamps } );
	foreach my $field ( qw(created_at updated_at) ) {
		isa_ok $team->$field(), 'Ghojo::Type::Value::DateTime', $field;
		}
	is $team->created_at->as_utc_string, '2017-07-14T16:53:42Z', 'created_at keeps the time';
	};

=item * parent and organization

C<parent> is a L<Ghojo::Type::Organization::Team> and C<organization> is
a L<Ghojo::Type::Organization>, and an undefined one stays undefined.

=cut

subtest 'parent and organization' => sub {
	my $team = $class->new( { %full, parent => { %parent }, organization => { %organization } } );
	isa_ok $team->parent, $class, 'parent';
	is $team->parent->slug, 'heroes', 'parent slug';
	isa_ok $team->organization, 'Ghojo::Type::Organization', 'organization';
	is $team->organization->login, 'github', 'organization login';

	my $orphan = $class->new( { %simple, parent => undef } );
	ok ! defined $orphan->parent, 'undefined parent stays undefined';
	};

=item * repository context

A team that a repository lists keeps its C<permissions> and
C<access_source>.

=cut

subtest 'repository context' => sub {
	my %permissions = ( pull => true, triage => true, push => true, maintain => false, admin => false );
	my $team = $class->new( { %simple, permissions => { %permissions }, access_source => 'direct' } );
	is_deeply $team->permissions, \%permissions, 'permissions';
	is $team->access_source, 'direct', 'access_source';
	};

=item * unknown keys

A key that is not a team field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $team = $class->new( { slug => 'heroes', bogus => 1 } );
	is_deeply [ keys $team->%* ], [ 'slug' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::Team>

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
