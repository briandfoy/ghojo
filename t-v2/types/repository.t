#!perl

=encoding utf8

=head1 NAME

repository.t - test Ghojo::Type::Repository

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository>, a repository in any of
the shapes GitHub sends.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository';

my %owner = (
	login => 'octocat',
	id    => 1,
	type  => 'User',
	);

my %simple = (
	id          => 1296269,
	node_id     => 'MDEwOlJlcG9zaXRvcnkxMjk2MjY5',
	name        => 'Hello-World',
	full_name   => 'octocat/Hello-World',
	private     => false,
	html_url    => 'https://github.com/octocat/Hello-World',
	description => 'This your first repo!',
	fork        => false,
	url         => 'https://api.github.com/repos/octocat/Hello-World',
	);

my %full = (
	%simple,
	default_branch     => 'master',
	topics             => [ qw(octocat atom electron api) ],
	visibility         => 'public',
	forks_count        => 9,
	stargazers_count   => 80,
	allow_squash_merge => true,
	permissions        => { admin => false, push => false, pull => true },
	);

my %timestamps = (
	created_at => '2011-01-26T19:01:12Z',
	updated_at => '2011-01-26T19:14:43Z',
	pushed_at  => '2011-01-26T19:06:43Z',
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

The object keeps every repository field it is given, in the short
record and the full one, and has no fields when it is given nothing.

=cut

subtest 'new' => sub {
	foreach my $hash ( \%simple, { %full, %timestamps, owner => { %owner } } ) {
		my $repository = $class->new( { $hash->%* } );
		isa_ok $repository, $class;
		is_deeply [ sort keys $repository->%* ], [ sort keys $hash->%* ], 'keeps every field';
		}

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $repository = $class->new( { %full } );
	foreach my $field ( sort keys %full ) {
		is_deeply $repository->$field(), $full{$field}, "$field";
		}
	};

=item * users

C<owner> and C<organization> are L<Ghojo::Type::User> objects, and an
undefined one stays undefined.

=cut

subtest 'users' => sub {
	my $repository = $class->new( { %simple, owner => { %owner }, organization => { login => 'github', type => 'Organization' } } );
	isa_ok $repository->owner, 'Ghojo::Type::User', 'owner';
	is $repository->owner->login, 'octocat', 'owner login';
	isa_ok $repository->organization, 'Ghojo::Type::User', 'organization';
	is $repository->organization->login, 'github', 'organization login';

	my $no_org = $class->new( { %simple, organization => undef } );
	ok ! defined $no_org->organization, 'undefined organization stays undefined';
	};

=item * repositories

C<parent>, C<source>, C<template_repository>, and a starred
repository's C<repo> are L<Ghojo::Type::Repository> objects, and an
undefined one stays undefined.

=cut

subtest 'repositories' => sub {
	my $fork = $class->new( {
		%simple,
		fork                => true,
		parent              => { name => 'Hello-World', full_name => 'mom/Hello-World', owner => { login => 'mom' } },
		source              => { name => 'Hello-World', full_name => 'grandma/Hello-World' },
		template_repository => undef,
		} );
	isa_ok $fork->parent, $class, 'parent';
	is $fork->parent->full_name, 'mom/Hello-World', 'parent full_name';
	isa_ok $fork->parent->owner, 'Ghojo::Type::User', 'parent owner';
	isa_ok $fork->source, $class, 'source';
	is $fork->source->full_name, 'grandma/Hello-World', 'source full_name';
	ok ! defined $fork->template_repository, 'undefined template_repository stays undefined';

	my $starred = $class->new( { starred_at => '2011-01-16T19:06:43Z', repo => { %simple } } );
	isa_ok $starred->repo, $class, 'repo';
	is $starred->repo->name, 'Hello-World', 'repo name';
	};

=item * timestamps

C<created_at>, C<updated_at>, C<pushed_at>, and C<starred_at> are
L<Ghojo::Type::Value::DateTime> objects, and an undefined one stays
undefined.

=cut

subtest 'timestamps' => sub {
	my $repository = $class->new( { %simple, %timestamps, starred_at => '2011-01-16T19:06:43Z' } );
	foreach my $field ( qw(created_at updated_at pushed_at starred_at) ) {
		isa_ok $repository->$field(), 'Ghojo::Type::Value::DateTime', $field;
		}
	is $repository->created_at->as_utc_string, '2011-01-26T19:01:12Z', 'created_at keeps the time';
	is $repository->pushed_at->as_utc_string, '2011-01-26T19:06:43Z', 'pushed_at keeps the time';

	my $undefined = $class->new( { %simple, pushed_at => undef } );
	ok ! defined $undefined->pushed_at, 'undefined pushed_at stays undefined';
	};

=item * unknown keys

A key that is not a repository field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $repository = $class->new( { name => 'Hello-World', bogus => 1 } );
	is_deeply [ keys $repository->%* ], [ 'name' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository>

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
