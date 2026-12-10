#!perl

=encoding utf8

=head1 NAME

pull_request.t - test Ghojo::Type::Repository::PullRequest

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::PullRequest>, which holds a
pull request.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::PullRequest';

my $api  = 'https://api.github.com/repos/octocat/Hello-World';
my $web  = 'https://github.com/octocat/Hello-World';
my $sha  = '6dcb09b5b57875f334f61aebed695e2e4193db5e';
my %user = ( login => 'octocat', id => 1, type => 'User' );
my %repo = ( id => 1296269, name => 'Hello-World', full_name => 'octocat/Hello-World' );

my %pull = (
	url                   => "$api/pulls/1347",
	id                    => 1,
	node_id               => 'MDExOlB1bGxSZXF1ZXN0MQ==',
	html_url              => "$web/pull/1347",
	diff_url              => "$web/pull/1347.diff",
	patch_url             => "$web/pull/1347.patch",
	issue_url             => "$api/issues/1347",
	commits_url           => "$api/pulls/1347/commits",
	review_comments_url   => "$api/pulls/1347/comments",
	review_comment_url    => "$api/pulls/comments{/number}",
	comments_url          => "$api/issues/1347/comments",
	statuses_url          => "$api/statuses/$sha",
	number                => 1347,
	state                 => 'open',
	locked                => true,
	title                 => 'Amazing new feature',
	user                  => { %user },
	body                  => 'Please pull these awesome changes in!',
	labels                => [
		{
		id          => 208045946,
		node_id     => 'MDU6TGFiZWwyMDgwNDU5NDY=',
		url         => "$api/labels/bug",
		name        => 'bug',
		description => "Something isn't working",
		color       => 'f29513',
		default     => true,
		},
		],
	milestone             => { id => 1002604, number => 1, state => 'open', title => 'v1.0' },
	active_lock_reason    => 'too heated',
	created_at            => '2011-01-26T19:01:12Z',
	updated_at            => '2011-01-26T19:01:12Z',
	closed_at             => undef,
	merged_at             => undef,
	merge_commit_sha      => 'e5bd3914e2e596debea16f433f57875b5b90bcd6',
	assignee              => { %user },
	assignees             => [ { %user } ],
	requested_reviewers   => [ { login => 'other_user', id => 2, type => 'User' } ],
	requested_teams       => [ { id => 1, slug => 'justice-league', name => 'Justice League' } ],
	head                  => { label => 'octocat:new-topic', ref => 'new-topic', sha => $sha, user => { %user }, repo => { %repo } },
	base                  => { label => 'octocat:master',    ref => 'master',    sha => $sha, user => { %user }, repo => { %repo } },
	_links                => { self => { href => "$api/pulls/1347" } },
	author_association    => 'OWNER',
	auto_merge            => undef,
	stack                 => undef,
	draft                 => false,
	merged                => false,
	mergeable             => true,
	rebaseable            => true,
	mergeable_state       => 'clean',
	merged_by             => undef,
	comments              => 10,
	review_comments       => 0,
	maintainer_can_modify => true,
	commits               => 3,
	additions             => 100,
	deletions             => 3,
	changed_files         => 5,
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

The object keeps every pull request field it is given, without
warnings, and has no fields when it is given nothing.

=cut

subtest 'new' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $pull = $class->new( { %pull } );
	isa_ok $pull, $class;
	is_deeply [ sort keys $pull->%* ], [ sort keys %pull ], 'keeps every field';
	is scalar @warnings, 0, 'does not warn';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field that holds a plain value is a method that returns it.

=cut

subtest 'fields' => sub {
	my $pull = $class->new( { %pull } );
	my %typed = map { $_ => 1 } qw(
		assignee assignees base closed_at created_at head labels merged_at
		merged_by milestone requested_reviewers requested_teams updated_at user
		);
	foreach my $field ( sort grep { ! $typed{$_} } keys %pull ) {
		is_deeply $pull->$field(), $pull{$field}, "$field";
		}
	};

=item * sub-types

The fields that hold other things come back as their types, and the
hash given to C<new> is not changed.

=cut

subtest 'sub-types' => sub {
	my %given = %pull;
	my $pull = $class->new( \%given );

	isa_ok $pull->user,     'Ghojo::Type::User', 'user';
	isa_ok $pull->assignee, 'Ghojo::Type::User', 'assignee';
	is $pull->user->login, 'octocat', 'user keeps its fields';

	is scalar $pull->assignees->@*, 1, 'one assignee';
	isa_ok $pull->assignees->[0], 'Ghojo::Type::User', 'each of assignees';
	is scalar $pull->requested_reviewers->@*, 1, 'one requested reviewer';
	isa_ok $pull->requested_reviewers->[0], 'Ghojo::Type::User', 'each of requested_reviewers';
	is $pull->requested_reviewers->[0]->login, 'other_user', 'requested reviewer keeps its fields';

	is scalar $pull->labels->@*, 1, 'one label';
	isa_ok $pull->labels->[0], 'Ghojo::Type::Repository::Label', 'each of labels';
	is $pull->labels->[0]->name, 'bug', 'label keeps its fields';

	is scalar $pull->requested_teams->@*, 1, 'one requested team';
	isa_ok $pull->requested_teams->[0], 'Ghojo::Type::Organization::Team', 'each of requested_teams';
	is $pull->requested_teams->[0]->slug, 'justice-league', 'team keeps its fields';

	isa_ok $pull->milestone, 'Ghojo::Type::Repository::Milestone', 'milestone';
	is $pull->milestone->title, 'v1.0', 'milestone keeps its fields';

	foreach my $end ( qw(head base) ) {
		isa_ok $pull->$end()->{repo}, 'Ghojo::Type::Repository', "$end repo";
		isa_ok $pull->$end()->{user}, 'Ghojo::Type::User',       "$end user";
		is $pull->$end()->{repo}->full_name, 'octocat/Hello-World', "$end repo keeps its fields";
		is $pull->$end()->{sha}, $sha, "$end keeps its sha";
		}
	is $pull->head->{ref}, 'new-topic', 'head ref';
	is $pull->base->{ref}, 'master',    'base ref';

	isa_ok $pull->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	isa_ok $pull->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $pull->created_at->moment, '2011-01-26T19:01:12Z', 'created_at keeps the moment';

	is ref $given{user},          'HASH', 'given user is still a hash';
	is ref $given{labels}[0],     'HASH', 'given label is still a hash';
	is ref $given{milestone},     'HASH', 'given milestone is still a hash';
	is ref $given{head}{repo},    'HASH', 'given head repo is still a hash';
	is ref $given{base}{user},    'HASH', 'given base user is still a hash';
	is ref $given{assignees}[0],  'HASH', 'given assignee is still a hash';
	};

=item * merged

A merged pull request's C<merged_at> and C<closed_at> are
L<Ghojo::Type::Value::DateTime> objects and C<merged_by> is a
L<Ghojo::Type::User>.

=cut

subtest 'merged' => sub {
	my $pull = $class->new( {
		%pull,
		state     => 'closed',
		merged    => true,
		closed_at => '2011-01-27T08:00:00Z',
		merged_at => '2011-01-27T08:00:00Z',
		merged_by => { %user },
		} );

	isa_ok $pull->closed_at, 'Ghojo::Type::Value::DateTime', 'closed_at';
	isa_ok $pull->merged_at, 'Ghojo::Type::Value::DateTime', 'merged_at';
	is $pull->merged_at->moment, '2011-01-27T08:00:00Z', 'merged_at keeps the moment';
	isa_ok $pull->merged_by, 'Ghojo::Type::User', 'merged_by';
	is $pull->merged_by->login, 'octocat', 'merged_by keeps its fields';
	};

=item * undefined fields

A field that is C<undef> stays C<undef>, and a field that isn't given
isn't added.

=cut

subtest 'undefined fields' => sub {
	my $pull = $class->new( { %pull } );
	ok ! defined $pull->closed_at,  'undef closed_at stays undef';
	ok ! defined $pull->merged_at,  'undef merged_at stays undef';
	ok ! defined $pull->merged_by,  'undef merged_by stays undef';
	ok ! defined $pull->auto_merge, 'undef auto_merge stays undef';

	my $null = $class->new( { number => 1347, milestone => undef, labels => undef, head => undef } );
	ok ! defined $null->milestone, 'undef milestone stays undef';
	ok ! defined $null->labels,    'undef labels stays undef';
	ok ! defined $null->head,      'undef head stays undef';
	ok ! exists $null->{user},     'missing user is not added';
	};

=item * minimal shape

A pull request with only the minimal fields, as a workflow run holds
it, makes an object without warnings, and its head and base repos are
repositories.

=cut

subtest 'minimal shape' => sub {
	my %minimal = (
		id     => 1934,
		number => 3956,
		url    => "$api/pulls/3956",
		head   => { ref => 'feature', sha => $sha, repo => { id => 42, url => $api, name => 'Hello-World' } },
		base   => { ref => 'main',    sha => $sha, repo => { id => 42, url => $api, name => 'Hello-World' } },
		);

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $pull = $class->new( { %minimal } );
	is scalar @warnings, 0, 'does not warn';
	is_deeply [ sort keys $pull->%* ], [ sort keys %minimal ], 'keeps every field';
	isa_ok $pull->head->{repo}, 'Ghojo::Type::Repository', 'head repo';
	is $pull->head->{repo}->name, 'Hello-World', 'head repo keeps its fields';
	ok ! exists $pull->head->{user}, 'missing head user is not added';
	};

=item * unknown keys

A key that is not a pull request field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $pull = $class->new( { number => 1347, bogus => 1 } );
	is_deeply [ keys $pull->%* ], [ 'number' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::PullRequest>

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
