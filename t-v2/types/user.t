#!perl

=encoding utf8

=head1 NAME

user.t - test Ghojo::Type::User

=head1 DESCRIPTION

These tests check L<Ghojo::Type::User>, a GitHub user account in any of
the shapes GitHub sends.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::User';

my %simple = (
	login               => 'octocat',
	id                  => 1,
	node_id             => 'MDQ6VXNlcjE=',
	avatar_url          => 'https://github.com/images/error/octocat_happy.gif',
	gravatar_id         => '',
	url                 => 'https://api.github.com/users/octocat',
	html_url            => 'https://github.com/octocat',
	followers_url       => 'https://api.github.com/users/octocat/followers',
	following_url       => 'https://api.github.com/users/octocat/following{/other_user}',
	gists_url           => 'https://api.github.com/users/octocat/gists{/gist_id}',
	starred_url         => 'https://api.github.com/users/octocat/starred{/owner}{/repo}',
	subscriptions_url   => 'https://api.github.com/users/octocat/subscriptions',
	organizations_url   => 'https://api.github.com/users/octocat/orgs',
	repos_url           => 'https://api.github.com/users/octocat/repos',
	events_url          => 'https://api.github.com/users/octocat/events{/privacy}',
	received_events_url => 'https://api.github.com/users/octocat/received_events',
	type                => 'User',
	site_admin          => false,
	);

my %private = (
	%simple,
	name                      => 'monalisa octocat',
	company                   => 'GitHub',
	blog                      => 'https://github.com/blog',
	location                  => 'San Francisco',
	email                     => 'octocat@github.com',
	hireable                  => false,
	bio                       => 'There once was...',
	twitter_username          => 'monatheoctocat',
	public_repos              => 2,
	public_gists              => 1,
	followers                 => 20,
	following                 => 0,
	private_gists             => 81,
	total_private_repos       => 100,
	owned_private_repos       => 100,
	disk_usage                => 10000,
	collaborators             => 8,
	two_factor_authentication => true,
	plan                      => { name => 'Medium', space => 400, private_repos => 20, collaborators => 0 },
	);

my %timestamps = (
	created_at => '2008-01-14T04:33:35Z',
	updated_at => '2008-01-14T04:33:35Z',
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Owner>,
L<Ghojo::Type::Base>, and L<Hash::AsObject>, and has C<new>.

=cut

subtest 'sanity' => sub {
	use_ok( $class );
	isa_ok( $class, 'Ghojo::Type::Owner' );
	isa_ok( $class, 'Ghojo::Type::Base' );
	isa_ok( $class, 'Hash::AsObject' );
	can_ok( $class, qw(new) );
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

The object keeps every user field it is given, in the short record and
in the full one, and has no fields when it is given nothing.

=cut

subtest 'new' => sub {
	foreach my $hash ( \%simple, { %private, %timestamps } ) {
		my $user = $class->new( { $hash->%* } );
		isa_ok( $user, $class );
		is_deeply( [ sort keys $user->%* ], [ sort keys $hash->%* ], 'keeps every field' );
		}

	my $empty = $class->new;
	isa_ok( $empty, $class, 'with no argument' );
	is_deeply( [ keys $empty->%* ], [], 'no argument has no fields' );
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $user = $class->new( { %private } );
	foreach my $field ( sort keys %private ) {
		is_deeply( $user->$field(), $private{$field}, "$field" );
		}
	};

=item * timestamps

C<created_at>, C<updated_at>, and C<starred_at> are
L<Ghojo::Type::Value::DateTime> objects, and an undefined one stays
undefined.

=cut

subtest 'timestamps' => sub {
	my $user = $class->new( { %simple, %timestamps, starred_at => '2011-01-16T19:06:43Z' } );
	foreach my $field ( qw(created_at updated_at starred_at) ) {
		isa_ok( $user->$field(), 'Ghojo::Type::Value::DateTime', $field );
		}
	is( $user->created_at->as_utc_string, '2008-01-14T04:33:35Z', 'created_at keeps the time' );
	is( $user->starred_at->as_utc_string, '2011-01-16T19:06:43Z', 'starred_at keeps the time' );

	my $undefined = $class->new( { %simple, created_at => undef } );
	ok( ! defined $undefined->created_at, 'undefined created_at stays undefined' );
	};

=item * collaborator

A collaborator keeps its C<permissions> and C<role_name>.

=cut

subtest 'collaborator' => sub {
	my %permissions = ( admin => false, maintain => false, push => true, triage => true, pull => true );
	my $user = $class->new( { %simple, permissions => { %permissions }, role_name => 'write' } );
	is_deeply( $user->permissions, \%permissions, 'permissions' );
	is( $user->role_name, 'write', 'role_name' );
	};

=item * stargazer

A stargazer's C<user> is a L<Ghojo::Type::User>, and an undefined one
stays undefined.

=cut

subtest 'stargazer' => sub {
	my $stargazer = $class->new( { starred_at => '2011-01-16T19:06:43Z', user => { %simple } } );
	isa_ok( $stargazer->user, $class, 'user' );
	is( $stargazer->user->login, 'octocat', 'user login' );

	my $nobody = $class->new( { starred_at => '2011-01-16T19:06:43Z', user => undef } );
	ok( ! defined $nobody->user, 'undefined user stays undefined' );
	};

=item * unknown keys

A key that is not a user field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $user = $class->new( { login => 'octocat', bogus => 1 } );
	is_deeply( [ keys $user->%* ], [ 'login' ], 'leaves out the unknown key' );
	is( scalar @warnings, 1, 'warns once' );
	like( $warnings[0], qr/does not accept key <bogus>/, 'warning names the key' );
	};

done_testing();

=back

=head1 SEE ALSO

L<Ghojo::Type::User>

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
