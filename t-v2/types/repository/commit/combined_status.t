#!perl

=encoding utf8

=head1 NAME

combined_status.t - test Ghojo::Type::Repository::Commit::CombinedStatus

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Commit::CombinedStatus>,
which holds the combined status of a commit.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Commit::CombinedStatus';

my %status = (
	url         => 'https://api.github.com/repos/octocat/Hello-World/statuses/1',
	avatar_url  => 'https://github.com/images/error/hubot_happy.gif',
	id          => 1,
	node_id     => 'MDY6U3RhdHVzMQ==',
	state       => 'success',
	description => 'Build has completed successfully',
	target_url  => 'https://ci.example.com/1000/output',
	context     => 'continuous-integration/jenkins',
	created_at  => '2012-07-20T01:19:13Z',
	updated_at  => '2012-07-20T01:19:13Z',
	required    => undef,
	);

my %combined = (
	state       => 'success',
	statuses    => [ { %status } ],
	sha         => '6dcb09b5b57875f334f61aebed695e2e4193db5e',
	total_count => 1,
	repository  => { id => 1296269, full_name => 'octocat/Hello-World' },
	commit_url  => 'https://api.github.com/repos/octocat/Hello-World/6dcb09b5b57875f334f61aebed695e2e4193db5e',
	url         => 'https://api.github.com/repos/octocat/Hello-World/6dcb09b5b57875f334f61aebed695e2e4193db5e/status',
	);

my @fields = qw(
	commit_url
	repository
	sha
	state
	statuses
	total_count
	url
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

The object keeps every field it is given, and a commit with no
statuses is still a combined status.

=cut

subtest 'new' => sub {
	my $combined = $class->new( { %combined } );
	isa_ok $combined, $class;
	is_deeply [ sort keys $combined->%* ], [ @fields ], 'keeps every field';

	my $none = $class->new( { %combined, state => 'pending', statuses => [], total_count => 0 } );
	isa_ok $none, $class, 'no statuses';
	is_deeply $none->statuses, [], 'statuses is empty';
	};

=item * required fields

With no argument, or without C<state>, C<new> warns and returns
nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key </, 'warning names a key';

	@warnings = ();
	my %missing = %combined;
	delete $missing{state};
	my $missing = $class->new( { %missing } );
	ok ! defined $missing, 'missing state returns nothing';
	is scalar @warnings, 1, 'missing state warns once';
	like $warnings[0], qr/\Q$class\E/, 'warning names the class';
	like $warnings[0], qr/missing required key <state>/, 'warning names state';
	};

=item * fields

Each field is a method that returns its value, C<repository> is a
repository object, and each status is a plain hash.

=cut

subtest 'fields' => sub {
	my $combined = $class->new( { %combined } );
	is $combined->state, 'success', 'state';
	is $combined->sha, '6dcb09b5b57875f334f61aebed695e2e4193db5e', 'sha';
	is $combined->total_count, 1, 'total_count';
	is $combined->commit_url, 'https://api.github.com/repos/octocat/Hello-World/6dcb09b5b57875f334f61aebed695e2e4193db5e', 'commit_url';
	is $combined->url, 'https://api.github.com/repos/octocat/Hello-World/6dcb09b5b57875f334f61aebed695e2e4193db5e/status', 'url';

	isa_ok $combined->repository, 'Ghojo::Type::Repository';
	is $combined->repository->full_name, 'octocat/Hello-World', 'repository full_name';

	is scalar $combined->statuses->@*, 1, 'one status';
	my $status = $combined->statuses->[0];
	is ref $status, 'HASH', 'a status is a plain hash';
	is $status->{context}, 'continuous-integration/jenkins', 'status context';
	is $status->{state}, 'success', 'status state';
	ok exists $status->{required}, 'status keeps required';
	ok ! defined $status->{required}, 'status required stays undef';
	};

=item * unknown keys

A key that is not a combined status field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $combined = $class->new( { %combined, bogus => 1 } );
	is_deeply [ sort keys $combined->%* ], [ @fields ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Commit::CombinedStatus>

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
