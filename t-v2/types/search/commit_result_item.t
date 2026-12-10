#!perl

=encoding utf8

=head1 NAME

commit_result_item.t - test Ghojo::Type::Search::CommitResultItem

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Search::CommitResultItem>, which holds
a commit that matched a commit search.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Search::CommitResultItem';

my %item = (
	url          => 'https://api.github.com/repos/octocat/Spoon-Knife/commits/bb4cc8d3b2e14b3af5df699876dd4ff3acd00b7f',
	sha          => 'bb4cc8d3b2e14b3af5df699876dd4ff3acd00b7f',
	html_url     => 'https://github.com/octocat/Spoon-Knife/commit/bb4cc8d3b2e14b3af5df699876dd4ff3acd00b7f',
	comments_url => 'https://api.github.com/repos/octocat/Spoon-Knife/commits/bb4cc8d3b2e14b3af5df699876dd4ff3acd00b7f/comments',
	node_id      => 'MDY6Q29tbWl0YmI0Y2M4ZDNiMmUxNGIzYWY1ZGY2OTk4NzZkZDRmZjNhY2QwMGI3Zg==',
	score        => 1,
	commit       => {
		author        => { name => 'The Octocat', email => 'octocat@nowhere.com', date => '2014-02-04T14:38:36-08:00' },
		committer     => { name => 'The Octocat', email => 'octocat@nowhere.com', date => '2014-02-12T15:18:55-08:00' },
		message       => 'Create styles.css and updated README',
		tree          => { sha => 'a639e96f9038797fba6e0469f94a4b0cc459fa68', url => 'https://api.github.com/repos/octocat/Spoon-Knife/git/trees/a639e96f9038797fba6e0469f94a4b0cc459fa68' },
		comment_count => 8,
		url           => 'https://api.github.com/repos/octocat/Spoon-Knife/git/commits/bb4cc8d3b2e14b3af5df699876dd4ff3acd00b7f',
		},
	committer    => { name => 'The Octocat', email => 'octocat@nowhere.com', date => '2014-02-12T15:18:55-08:00' },
	parents      => [ {
		url      => 'https://api.github.com/repos/octocat/Spoon-Knife/commits/a30c19e3f13765a3b48829788bc1cb8b4e95cee4',
		html_url => 'https://github.com/octocat/Spoon-Knife/commit/a30c19e3f13765a3b48829788bc1cb8b4e95cee4',
		sha      => 'a30c19e3f13765a3b48829788bc1cb8b4e95cee4',
		} ],
	);

my %author     = ( login => 'octocat', id => 583231 );
my %repository = ( id => 1300192, name => 'Spoon-Knife', full_name => 'octocat/Spoon-Knife' );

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
	my %all = ( %item, author => { %author }, repository => { %repository } );
	my $commit = $class->new( { %all } );
	isa_ok $commit, $class;
	is_deeply [ sort keys $commit->%* ], [ sort keys %all ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $commit = $class->new( { %item } );
	foreach my $field ( sort keys %item ) {
		is_deeply $commit->$field(), $item{$field}, $field;
		}
	};

=item * unknown keys

A key that is not a commit search result field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $commit = $class->new( { sha => 'bb4cc8d', bogus => 1 } );
	is_deeply [ keys $commit->%* ], [ 'sha' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

=item * author

C<author> is a L<Ghojo::Type::User> object, and an undefined one stays
undefined.

=cut

subtest 'author' => sub {
	my $commit = $class->new( { %item, author => { %author } } );
	isa_ok $commit->author, 'Ghojo::Type::User', 'author';
	is $commit->author->login, 'octocat', 'keeps the login';

	my $none = $class->new( { %item, author => undef } );
	ok ! defined $none->author, 'undefined author stays undefined';
	};

=item * repository

C<repository> is a L<Ghojo::Type::Repository> object.

=cut

subtest 'repository' => sub {
	my $commit = $class->new( { %item, repository => { %repository } } );
	isa_ok $commit->repository, 'Ghojo::Type::Repository', 'repository';
	is $commit->repository->full_name, 'octocat/Spoon-Knife', 'keeps the full name';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Search::CommitResultItem>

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
