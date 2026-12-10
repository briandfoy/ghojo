#!perl

=encoding utf8

=head1 NAME

timeline_event.t - test Ghojo::Type::Repository::Issue::TimelineEvent

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Issue::TimelineEvent>,
which holds an entry in an issue's timeline.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Issue::TimelineEvent';

my %commented = (
	id                 => 1,
	node_id            => 'MDEyOklzc3VlQ29tbWVudDE=',
	url                => 'https://api.github.com/repos/octocat/Hello-World/issues/comments/1',
	html_url           => 'https://github.com/octocat/Hello-World/issues/1347#issuecomment-1',
	issue_url          => 'https://api.github.com/repos/octocat/Hello-World/issues/1347',
	event              => 'commented',
	body               => 'Me too',
	author_association => 'COLLABORATOR',
	);

my %committed = (
	event     => 'committed',
	sha       => '7638417db6d59f3c431d3e1f261cc637155684cd',
	message   => 'Fix the bug',
	author    => { name => 'Monalisa Octocat', email => 'octocat@github.com', date => '2014-11-07T22:01:45Z' },
	committer => { name => 'Monalisa Octocat', email => 'octocat@github.com', date => '2014-11-07T22:01:45Z' },
	tree      => { sha => '827efc6d56897b048c772eb4087f854f46256132' },
	parents   => [],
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

The object keeps every field of a comment entry and of a commit entry,
and has no fields when it is given nothing.

=cut

subtest 'new' => sub {
	foreach my $hash ( \%commented, \%committed ) {
		my $entry = $class->new( { $hash->%* } );
		isa_ok $entry, $class;
		is_deeply [ sort keys $entry->%* ], [ sort keys $hash->%* ], "$hash->{event} keeps every field";
		}

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	foreach my $hash ( \%commented, \%committed ) {
		my $entry = $class->new( { $hash->%* } );
		foreach my $field ( sort keys $hash->%* ) {
			is_deeply $entry->$field(), $hash->{$field}, "$hash->{event} $field";
			}
		}
	};

=item * unknown keys

A key that is not a timeline field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $entry = $class->new( { event => 'commented', bogus => 1 } );
	is_deeply [ keys $entry->%* ], [ 'event' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

=item * users

C<actor>, C<assignee>, C<requested_reviewer>, C<review_requester>, and
C<user> are L<Ghojo::Type::User> objects. A commit's C<author> stays a
plain hash.

=cut

subtest 'users' => sub {
	my @user_fields = qw(actor assignee requested_reviewer review_requester user);
	my $entry = $class->new( { %commented, map { $_ => { login => 'octocat', id => 1 } } @user_fields } );
	foreach my $field ( @user_fields ) {
		isa_ok $entry->$field(), 'Ghojo::Type::User', $field;
		}

	my $commit = $class->new( { %committed } );
	isnt ref $commit->author, 'Ghojo::Type::User', 'commit author is not a user';
	is $commit->author->{name}, 'Monalisa Octocat', 'commit author keeps the name';
	};

=item * timestamps

C<created_at>, C<updated_at>, and C<submitted_at> are
L<Ghojo::Type::Value::DateTime> objects.

=cut

subtest 'timestamps' => sub {
	my %timestamps = (
		created_at   => '2011-04-14T16:00:49Z',
		updated_at   => '2011-04-15T16:00:49Z',
		submitted_at => '2011-04-16T16:00:49Z',
		);
	my $entry = $class->new( { event => 'reviewed', %timestamps } );
	foreach my $field ( sort keys %timestamps ) {
		isa_ok $entry->$field(), 'Ghojo::Type::Value::DateTime', $field;
		is $entry->$field()->moment, $timestamps{$field}, "$field keeps the moment";
		}
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Issue::TimelineEvent>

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
