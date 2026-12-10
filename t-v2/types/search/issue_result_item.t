#!perl

=encoding utf8

=head1 NAME

issue_result_item.t - test Ghojo::Type::Search::IssueResultItem

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Search::IssueResultItem>, which holds
an issue or pull request that matched an issue search.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Search::IssueResultItem';

my %item = (
	id                 => 1,
	node_id            => 'MDU6SXNzdWUx',
	url                => 'https://api.github.com/repos/batterseapower/pinyin-toolkit/issues/132',
	repository_url     => 'https://api.github.com/repos/batterseapower/pinyin-toolkit',
	labels_url         => 'https://api.github.com/repos/batterseapower/pinyin-toolkit/issues/132/labels{/name}',
	comments_url       => 'https://api.github.com/repos/batterseapower/pinyin-toolkit/issues/132/comments',
	events_url         => 'https://api.github.com/repos/batterseapower/pinyin-toolkit/issues/132/events',
	html_url           => 'https://github.com/batterseapower/pinyin-toolkit/issues/132',
	number             => 132,
	state              => 'open',
	title              => 'Line Number Indexes Beyond 20 Not Displayed',
	body               => 'Line numbers beyond 20 are not displayed.',
	labels             => [ { id => 4, name => 'bug', color => 'ff0000' } ],
	assignees          => [ { login => 'octocat', id => 1 } ],
	milestone          => undef,
	locked             => true,
	comments           => 15,
	author_association => 'COLLABORATOR',
	score              => 1,
	pull_request       => {
		url       => 'https://api/github.com/repos/octocat/Hello-World/pull/1347',
		html_url  => 'https://github.com/octocat/Hello-World/pull/1347',
		diff_url  => 'https://github.com/octocat/Hello-World/pull/1347.diff',
		patch_url => 'https://api.github.com/repos/octocat/Hello-World/pulls/1347',
		},
	);

my %user       = ( login => 'Nick3C', id => 90254 );
my %repository = ( id => 1296269, name => 'Hello-World', full_name => 'octocat/Hello-World' );

my %timestamps = (
	created_at => '2009-07-12T20:10:41Z',
	updated_at => '2009-07-19T09:23:43Z',
	closed_at  => '2009-07-20T09:23:43Z',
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
	my %all = ( %item, %timestamps, user => { %user }, assignee => { %user }, repository => { %repository } );
	my $issue = $class->new( { %all } );
	isa_ok $issue, $class;
	is_deeply [ sort keys $issue->%* ], [ sort keys %all ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $issue = $class->new( { %item } );
	foreach my $field ( sort keys %item ) {
		is_deeply $issue->$field(), $item{$field}, $field;
		}
	};

=item * unknown keys

A key that is not an issue search result field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $issue = $class->new( { number => 132, bogus => 1 } );
	is_deeply [ keys $issue->%* ], [ 'number' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

=item * user

C<user> is a L<Ghojo::Type::User> object, and an undefined one stays
undefined.

=cut

subtest 'user' => sub {
	my $issue = $class->new( { %item, user => { %user } } );
	isa_ok $issue->user, 'Ghojo::Type::User', 'user';
	is $issue->user->login, 'Nick3C', 'keeps the login';

	my $none = $class->new( { %item, user => undef } );
	ok ! defined $none->user, 'undefined user stays undefined';
	};

=item * repository

C<repository> is a L<Ghojo::Type::Repository> object.

=cut

subtest 'repository' => sub {
	my $issue = $class->new( { %item, repository => { %repository } } );
	isa_ok $issue->repository, 'Ghojo::Type::Repository', 'repository';
	is $issue->repository->full_name, 'octocat/Hello-World', 'keeps the full name';
	};

=item * timestamps

C<created_at>, C<updated_at>, and C<closed_at> are
L<Ghojo::Type::Value::DateTime> objects, and an undefined one stays
undefined.

=cut

subtest 'timestamps' => sub {
	my $issue = $class->new( { %item, %timestamps } );
	foreach my $field ( sort keys %timestamps ) {
		isa_ok $issue->$field(), 'Ghojo::Type::Value::DateTime', $field;
		is $issue->$field()->moment, $timestamps{$field}, "$field keeps the moment";
		}

	my $open = $class->new( { %item, closed_at => undef } );
	ok ! defined $open->closed_at, 'undefined closed_at stays undefined';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Search::IssueResultItem>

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
