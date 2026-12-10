#!perl

=encoding utf8

=head1 NAME

repo_result_item.t - test Ghojo::Type::Search::RepoResultItem

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Search::RepoResultItem>, which holds a
repository that matched a repository search.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Search::RepoResultItem';

my %item = (
	id                => 3081286,
	node_id           => 'MDEwOlJlcG9zaXRvcnkzMDgxMjg2',
	name              => 'Tetris',
	full_name         => 'dtrupenn/Tetris',
	private           => false,
	html_url          => 'https://github.com/dtrupenn/Tetris',
	description       => 'A C implementation of Tetris using Pennsim through LC4',
	fork              => false,
	url               => 'https://api.github.com/repos/dtrupenn/Tetris',
	homepage          => 'https://github.com',
	size              => 524,
	stargazers_count  => 1,
	watchers_count    => 1,
	language          => 'Assembly',
	forks_count       => 0,
	open_issues_count => 0,
	default_branch    => 'master',
	score             => 1,
	topics            => [ qw(tetris lc4) ],
	permissions       => { admin => false, push => false, pull => true },
	archived          => false,
	disabled          => false,
	visibility        => 'public',
	);

my %owner   = ( login => 'dtrupenn', id => 872147 );
my %license = ( key => 'mit', name => 'MIT License', spdx_id => 'MIT' );

my %timestamps = (
	created_at => '2012-01-01T00:31:50Z',
	updated_at => '2013-01-05T17:58:47Z',
	pushed_at  => '2012-01-01T00:37:02Z',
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

The object keeps every field it is given, and has no fields when it is
given nothing.

=cut

subtest 'new' => sub {
	my %all = ( %item, %timestamps, owner => { %owner }, license => { %license } );
	my $repo = $class->new( { %all } );
	isa_ok $repo, $class;
	is_deeply [ sort keys $repo->%* ], [ sort keys %all ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $repo = $class->new( { %item } );
	foreach my $field ( sort keys %item ) {
		is_deeply $repo->$field(), $item{$field}, $field;
		}
	};

=item * unknown keys

A key that is not a repository search result field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $repo = $class->new( { name => 'Tetris', bogus => 1 } );
	is_deeply [ keys $repo->%* ], [ 'name' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

=item * owner

C<owner> is a L<Ghojo::Type::User> object, and an undefined one stays
undefined.

=cut

subtest 'owner' => sub {
	my $repo = $class->new( { %item, owner => { %owner } } );
	isa_ok $repo->owner, 'Ghojo::Type::User', 'owner';
	is $repo->owner->login, 'dtrupenn', 'keeps the login';

	my $none = $class->new( { %item, owner => undef } );
	ok ! defined $none->owner, 'undefined owner stays undefined';
	};

=item * license

C<license> is a L<Ghojo::Type::License> object, and an undefined one
stays undefined.

=cut

subtest 'license' => sub {
	my $repo = $class->new( { %item, license => { %license } } );
	isa_ok $repo->license, 'Ghojo::Type::License', 'license';
	is $repo->license->spdx_id, 'MIT', 'keeps the spdx_id';

	my $none = $class->new( { %item, license => undef } );
	ok ! defined $none->license, 'undefined license stays undefined';
	};

=item * timestamps

C<created_at>, C<updated_at>, and C<pushed_at> are
L<Ghojo::Type::Value::DateTime> objects.

=cut

subtest 'timestamps' => sub {
	my $repo = $class->new( { %item, %timestamps } );
	foreach my $field ( sort keys %timestamps ) {
		isa_ok $repo->$field(), 'Ghojo::Type::Value::DateTime', $field;
		is $repo->$field()->moment, $timestamps{$field}, "$field keeps the moment";
		}
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Search::RepoResultItem>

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
