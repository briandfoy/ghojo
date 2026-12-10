#!perl

=encoding utf8

=head1 NAME

issue.t - test Ghojo::Type::Repository::Issue

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Issue>, which holds an
issue or pull request in a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Issue';

my %issue = (
	id                 => 1,
	node_id            => 'MDU6SXNzdWUx',
	url                => 'https://api.github.com/repos/octocat/Hello-World/issues/1347',
	repository_url     => 'https://api.github.com/repos/octocat/Hello-World',
	labels_url         => 'https://api.github.com/repos/octocat/Hello-World/issues/1347/labels{/name}',
	comments_url       => 'https://api.github.com/repos/octocat/Hello-World/issues/1347/comments',
	events_url         => 'https://api.github.com/repos/octocat/Hello-World/issues/1347/events',
	html_url           => 'https://github.com/octocat/Hello-World/issues/1347',
	number             => 1347,
	state              => 'open',
	title              => 'Found a bug',
	body               => "I'm having a problem with this.",
	labels             => [ { id => 208045946, name => 'bug', color => 'f29513' } ],
	assignees          => [ { login => 'octocat', id => 1 } ],
	milestone          => { number => 1, title => 'v1.0' },
	locked             => true,
	active_lock_reason => 'too heated',
	comments           => 0,
	author_association => 'COLLABORATOR',
	state_reason       => undef,
	);

my %users = (
	user      => { login => 'octocat', id => 1 },
	assignee  => { login => 'octocat', id => 1 },
	closed_by => { login => 'hubot',   id => 2 },
	);

my %timestamps = (
	created_at => '2011-04-22T13:33:48Z',
	updated_at => '2011-04-22T13:33:48Z',
	closed_at  => '2011-04-23T13:33:48Z',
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

The object keeps every issue field it is given, and has no fields when
it is given nothing.

=cut

subtest 'new' => sub {
	my %all = ( %issue, %users, %timestamps, repository => { id => 1296269, name => 'Hello-World' } );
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
	my $issue = $class->new( { %issue } );
	foreach my $field ( sort keys %issue ) {
		is_deeply $issue->$field(), $issue{$field}, $field;
		}
	};

=item * unknown keys

A key that is not an issue field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $issue = $class->new( { number => 1347, bogus => 1 } );
	is_deeply [ keys $issue->%* ], [ 'number' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

=item * users

C<user>, C<assignee>, and C<closed_by> are L<Ghojo::Type::User>
objects, and an undefined one stays undefined.

=cut

subtest 'users' => sub {
	my $issue = $class->new( { %issue, %users } );
	foreach my $field ( qw(user assignee closed_by) ) {
		isa_ok $issue->$field(), 'Ghojo::Type::User', $field;
		}
	is $issue->user->login, 'octocat', 'user keeps the login';
	is $issue->closed_by->login, 'hubot', 'closed_by keeps the login';

	my $open = $class->new( { %issue, closed_by => undef } );
	ok ! defined $open->closed_by, 'undefined closed_by stays undefined';
	};

=item * repository

C<repository> is a L<Ghojo::Type::Repository> object.

=cut

subtest 'repository' => sub {
	my $issue = $class->new( { %issue, repository => { id => 1296269, name => 'Hello-World' } } );
	isa_ok $issue->repository, 'Ghojo::Type::Repository', 'repository';
	is $issue->repository->name, 'Hello-World', 'keeps the name';
	};

=item * timestamps

C<created_at>, C<updated_at>, and C<closed_at> are
L<Ghojo::Type::Value::DateTime> objects, and an undefined one stays
undefined.

=cut

subtest 'timestamps' => sub {
	my $issue = $class->new( { %issue, %timestamps } );
	foreach my $field ( sort keys %timestamps ) {
		isa_ok $issue->$field(), 'Ghojo::Type::Value::DateTime', $field;
		is $issue->$field()->moment, $timestamps{$field}, "$field keeps the moment";
		}

	my $open = $class->new( { %issue, closed_at => undef } );
	ok ! defined $open->closed_at, 'undefined closed_at stays undefined';
	};

=item * update response

The issue from an update can have C<suggestions>, and keeps it.

=cut

subtest 'update response' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $issue = $class->new( { %issue, suggestions => { labels => [ { name => 'bug', ignored => true } ] } } );
	is scalar @warnings, 0, 'no warnings';
	is $issue->suggestions->{labels}[0]{name}, 'bug', 'keeps the suggestions';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Issue>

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
