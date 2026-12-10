#!perl

=encoding utf8

=head1 NAME

gist.t - test Ghojo::Type::Gist

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Gist>, a gist in either of the shapes
GitHub sends.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Gist';

my %owner = (
	login => 'octocat',
	id    => 1,
	type  => 'User',
	);

my %short = (
	url              => 'https://api.github.com/gists/aa5a315d61ae9438b18d',
	forks_url        => 'https://api.github.com/gists/aa5a315d61ae9438b18d/forks',
	commits_url      => 'https://api.github.com/gists/aa5a315d61ae9438b18d/commits',
	id               => 'aa5a315d61ae9438b18d',
	node_id          => 'MDQ6R2lzdGFhNWEzMTVkNjFhZTk0MzhiMThk',
	git_pull_url     => 'https://gist.github.com/aa5a315d61ae9438b18d.git',
	git_push_url     => 'https://gist.github.com/aa5a315d61ae9438b18d.git',
	html_url         => 'https://gist.github.com/aa5a315d61ae9438b18d',
	files            => {
		'hello_world.rb' => {
			filename => 'hello_world.rb',
			type     => 'application/x-ruby',
			language => 'Ruby',
			raw_url  => 'https://gist.githubusercontent.com/octocat/6cad326836d38bd3a7ae/raw/db9c55113504e46fa076e7df3a04ce592e2e86d8/hello_world.rb',
			size     => 167,
			},
		},
	public           => true,
	description      => 'Hello World Examples',
	comments         => 0,
	comments_enabled => true,
	comments_url     => 'https://api.github.com/gists/aa5a315d61ae9438b18d/comments/',
	truncated        => false,
	);

my %timestamps = (
	created_at => '2010-04-14T02:15:15Z',
	updated_at => '2011-06-20T11:34:15Z',
	);

my %commit = (
	url           => 'https://api.github.com/gists/aa5a315d61ae9438b18d/57a7f021a713b1c5a6a199b54cc514735d2d462f',
	version       => '57a7f021a713b1c5a6a199b54cc514735d2d462f',
	user          => { %owner },
	change_status => { total => 180, additions => 180, deletions => 0 },
	committed_at  => '2010-04-14T02:15:15Z',
	);

my %full = (
	%short,
	%timestamps,
	owner   => { %owner },
	user    => undef,
	forks   => [],
	history => [ { %commit } ],
	fork_of => { %short, user => { %owner } },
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

The object keeps every gist field it is given, in the short gist and in
the full one, and has no fields when it is given nothing.

=cut

subtest 'new' => sub {
	foreach my $hash ( \%short, \%full ) {
		my $gist = $class->new( { $hash->%* } );
		isa_ok $gist, $class;
		is_deeply [ sort keys $gist->%* ], [ sort keys $hash->%* ], 'keeps every field';
		}

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $gist = $class->new( { %short } );
	foreach my $field ( sort keys %short ) {
		is_deeply $gist->$field(), $short{$field}, "$field";
		}
	};

=item * owner

The C<owner> is a L<Ghojo::Type::User>, and an undefined one stays
undefined.

=cut

subtest 'owner' => sub {
	my $gist = $class->new( { %full } );
	isa_ok $gist->owner, 'Ghojo::Type::User', 'owner';
	is $gist->owner->login, 'octocat', 'owner login';

	my $anonymous = $class->new( { %short, owner => undef } );
	ok ! defined $anonymous->owner, 'undefined owner stays undefined';
	};

=item * timestamps

C<created_at> and C<updated_at> are L<Ghojo::Type::Value::DateTime>
objects, and an undefined one stays undefined.

=cut

subtest 'timestamps' => sub {
	my $gist = $class->new( { %short, %timestamps } );
	foreach my $field ( sort keys %timestamps ) {
		isa_ok $gist->$field(), 'Ghojo::Type::Value::DateTime', $field;
		}
	is $gist->created_at->as_utc_string, '2010-04-14T02:15:15Z', 'created_at keeps the time';
	is $gist->updated_at->as_utc_string, '2011-06-20T11:34:15Z', 'updated_at keeps the time';

	my $undefined = $class->new( { %short, created_at => undef } );
	ok ! defined $undefined->created_at, 'undefined created_at stays undefined';
	};

=item * history

Each revision in C<history> is a L<Ghojo::Type::Gist::Commit>, and an
empty history stays empty.

=cut

subtest 'history' => sub {
	my $gist = $class->new( { %full } );
	is scalar $gist->history->@*, 1, 'has one revision';
	isa_ok $gist->history->[0], 'Ghojo::Type::Gist::Commit', 'revision';
	is $gist->history->[0]->version, '57a7f021a713b1c5a6a199b54cc514735d2d462f', 'revision version';
	isa_ok $gist->history->[0]->user, 'Ghojo::Type::User', 'revision user';

	my $empty = $class->new( { %short, history => [] } );
	is_deeply $empty->history, [], 'empty history stays empty';
	};

=item * fork_of

C<fork_of> is a L<Ghojo::Type::Gist> whose C<user> is a
L<Ghojo::Type::User>, and an undefined one stays undefined.

=cut

subtest 'fork_of' => sub {
	my $gist = $class->new( { %full } );
	isa_ok $gist->fork_of, $class, 'fork_of';
	is $gist->fork_of->id, 'aa5a315d61ae9438b18d', 'fork_of id';
	isa_ok $gist->fork_of->user, 'Ghojo::Type::User', 'fork_of user';
	is $gist->fork_of->user->login, 'octocat', 'fork_of user login';

	my $original = $class->new( { %short, fork_of => undef } );
	ok ! defined $original->fork_of, 'undefined fork_of stays undefined';
	};

=item * user

A C<user> that is C<undef> stays undefined, and one that is a string
stays that string.

=cut

subtest 'user' => sub {
	my $gist = $class->new( { %full } );
	ok ! defined $gist->user, 'undefined user stays undefined';

	my $named = $class->new( { %short, user => 'octocat' } );
	is $named->user, 'octocat', 'string user stays a string';
	};

=item * forks

C<forks> keeps the forks it is given.

=cut

subtest 'forks' => sub {
	my @forks = ( { id => 'dee9c42e4998ce2ea439', url => 'https://api.github.com/gists/dee9c42e4998ce2ea439' } );
	my $gist = $class->new( { %short, forks => [ @forks ] } );
	is_deeply $gist->forks, \@forks, 'keeps the forks';
	};

=item * unknown keys

A key that is not a gist field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $gist = $class->new( { id => 'aa5a315d61ae9438b18d', bogus => 1 } );
	is_deeply [ keys $gist->%* ], [ 'id' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Gist>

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
