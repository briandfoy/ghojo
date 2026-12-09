#!perl

=encoding utf8

=head1 NAME

run.t - test Ghojo::Type::Repository::Workflow::Run

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Workflow::Run>, which holds
one run of a workflow.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

use Time::Moment;

my $class = 'Ghojo::Type::Repository::Workflow::Run';

my $api  = 'https://api.github.com/repos/octo-org/octo-repo';
my %user = ( login => 'octocat', id => 1, type => 'User' );

my %run = (
	id                   => 30433642,
	name                 => 'Build',
	node_id              => 'MDEyOldvcmtmbG93IFJ1bjI2OTI4OQ==',
	check_suite_id       => 42,
	check_suite_node_id  => 'MDEwOkNoZWNrU3VpdGU0Mg==',
	check_suite_url      => "$api/check-suites/414944374",
	head_branch          => 'main',
	head_sha             => 'acb5820ced9479c074f688cc328bf03f341a511d',
	path                 => '.github/workflows/build.yml@main',
	run_number           => 562,
	run_attempt          => 1,
	event                => 'push',
	display_title        => 'Update README.md',
	status               => 'queued',
	conclusion           => undef,
	workflow_id          => 159038,
	url                  => "$api/actions/runs/30433642",
	html_url             => 'https://github.com/octo-org/octo-repo/actions/runs/30433642',
	pull_requests        => [],
	created_at           => '2020-01-22T19:33:08Z',
	updated_at           => '2020-01-22T19:33:08Z',
	run_started_at       => '2020-01-22T19:33:08Z',
	actor                => { %user },
	triggering_actor     => { %user },
	referenced_workflows => [
		{
		path => 'octocat/Hello-World/.github/workflows/deploy.yml@main',
		sha  => '86e8bc9ecf7d38b1ed2d2cfb8eb87ba9b35b01db',
		ref  => 'refs/heads/main',
		},
		],
	jobs_url             => "$api/actions/runs/30433642/jobs",
	logs_url             => "$api/actions/runs/30433642/logs",
	artifacts_url        => "$api/actions/runs/30433642/artifacts",
	cancel_url           => "$api/actions/runs/30433642/cancel",
	rerun_url            => "$api/actions/runs/30433642/rerun",
	previous_attempt_url => "$api/actions/runs/30433642/attempts/1",
	workflow_url         => "$api/actions/workflows/159038",
	head_commit          => {
		id        => 'acb5820ced9479c074f688cc328bf03f341a511d',
		tree_id   => 'd23f6eedb1e1b9610bbc754ddb5197bfe7271223',
		message   => 'Create linter.yaml',
		timestamp => '2020-01-22T19:33:05Z',
		author    => { name => 'Octo Cat', email => 'octocat@github.com' },
		committer => { name => 'GitHub',   email => 'noreply@github.com' },
		},
	repository           => { id => 1296269,   name => 'Hello-World', full_name => 'octocat/Hello-World' },
	head_repository      => { id => 217723378, name => 'octo-repo',   full_name => 'octo-org/octo-repo' },
	head_repository_id   => 217723378,
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has C<new>.

=cut

subtest 'sanity' => sub {
	use_ok( $class );
	isa_ok( $class, 'Ghojo::Type::Base' );
	isa_ok( $class, 'Hash::AsObject' );
	can_ok( $class, qw(new) );
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

The object keeps every run field it is given, without warnings, and has
no fields when it is given nothing.

=cut

subtest 'new' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $run = $class->new( { %run } );
	isa_ok( $run, $class );
	is_deeply( [ sort keys $run->%* ], [ sort keys %run ], 'keeps every field' );
	is( scalar @warnings, 0, 'does not warn' );

	my $empty = $class->new;
	isa_ok( $empty, $class, 'with no argument' );
	is_deeply( [ keys $empty->%* ], [], 'no argument has no fields' );
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $run = $class->new( { %run } );
	my %datetime = map { $_ => 1 } $class->_datetime_fields;
	foreach my $field ( sort keys %run ) {
		next if $field eq 'head_commit';  # its timestamp is checked in sub-types
		if( $datetime{$field} and defined $run{$field} ) {
			is( $run->$field()->moment, Time::Moment->from_string( $run{$field} ), "$field" );
			next;
			}
		is_deeply( $run->$field(), $run{$field}, "$field" );
		}
	};

=item * sub-types

The fields that hold other things come back as their types, an C<undef>
field stays C<undef>, and the hash given to C<new> is not changed.

=cut

subtest 'sub-types' => sub {
	my %pull_request = (
		id     => 1934,
		number => 3956,
		url    => "$api/pulls/3956",
		head   => { ref => 'feature', sha => 'acb5820ced9479c074f688cc328bf03f341a511d' },
		base   => { ref => 'main',    sha => '86e8bc9ecf7d38b1ed2d2cfb8eb87ba9b35b01db' },
		);
	my %given = ( %run, pull_requests => [ { %pull_request } ] );

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $run = $class->new( \%given );
	is( scalar @warnings, 0, 'does not warn' );

	isa_ok( $run->actor,            'Ghojo::Type::User',             'actor' );
	isa_ok( $run->triggering_actor, 'Ghojo::Type::User',             'triggering_actor' );
	isa_ok( $run->repository,       'Ghojo::Type::Repository',       'repository' );
	isa_ok( $run->head_repository,  'Ghojo::Type::Repository',       'head_repository' );
	isa_ok( $run->head_commit,      'Ghojo::Type::Repository::Commit', 'head_commit' );
	isa_ok( $run->created_at,       'Ghojo::Type::Value::DateTime',  'created_at' );
	isa_ok( $run->updated_at,       'Ghojo::Type::Value::DateTime',  'updated_at' );
	isa_ok( $run->run_started_at,   'Ghojo::Type::Value::DateTime',  'run_started_at' );
	isa_ok( $run->head_commit->timestamp, 'Ghojo::Type::Value::DateTime', 'head_commit timestamp' );

	is( scalar $run->pull_requests->@*, 1, 'one pull request' );
	isa_ok( $run->pull_requests->[0], 'Ghojo::Type::Repository::PullRequest', 'pull request' );
	is( $run->pull_requests->[0]->number, 3956, 'pull request keeps its fields' );

	is( scalar $run->referenced_workflows->@*, 1, 'one referenced workflow' );
	isa_ok( $run->referenced_workflows->[0], 'Ghojo::Type::Repository::Workflow::Reference', 'referenced workflow' );
	is( $run->referenced_workflows->[0]->ref, 'refs/heads/main', 'referenced workflow keeps its fields' );

	is( $run->actor->login, 'octocat', 'actor keeps its fields' );
	is( $run->head_commit->id, 'acb5820ced9479c074f688cc328bf03f341a511d', 'head_commit keeps its fields' );

	is( ref $given{actor},       'HASH',  'given actor is still a hash' );
	is( ref $given{head_commit}, 'HASH',  'given head_commit is still a hash' );
	is( ref $given{pull_requests}[0], 'HASH', 'given pull request is still a hash' );
	is( ref $given{referenced_workflows}[0], 'HASH', 'given referenced workflow is still a hash' );

	my $null = $class->new( { name => 'Build', head_repository => undef, pull_requests => undef, referenced_workflows => undef } );
	ok( ! defined $null->head_repository, 'undef head_repository stays undef' );
	ok( ! defined $null->pull_requests,   'undef pull_requests stays undef' );
	ok( ! defined $null->referenced_workflows, 'undef referenced_workflows stays undef' );
	ok( ! exists $null->{actor},          'missing actor is not added' );
	};

=item * unknown keys

A key that is not a run field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $run = $class->new( { name => 'Build', bogus => 1 } );
	is_deeply( [ keys $run->%* ], [ 'name' ], 'leaves out the unknown key' );
	is( scalar @warnings, 1, 'warns once' );
	like( $warnings[0], qr/does not accept key <bogus>/, 'warning names the key' );
	};

done_testing();

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Workflow::Run>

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
