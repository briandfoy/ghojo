#!perl

=encoding utf8

=head1 NAME

job.t - test Ghojo::Type::Repository::Workflow::Run::Job

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Workflow::Run::Job>,
which holds a job in a workflow run.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Workflow::Run::Job';

my %timestamps = (
	created_at   => '2019-08-08T15:00:00Z',
	started_at   => '2019-08-08T15:01:02Z',
	completed_at => '2019-08-08T15:05:09Z',
	);

my %job = (
	%timestamps,
	id                => 21,
	run_id            => 5,
	run_url           => 'https://api.github.com/repos/github/hello-world/actions/runs/5',
	node_id           => 'MDg6Q2hlY2tSdW40',
	head_sha          => '009b8a3a9ccbb128af87f9b1c0f4c62e8a304f6d',
	url               => 'https://api.github.com/repos/github/hello-world/actions/jobs/21',
	html_url          => 'https://github.com/github/hello-world/runs/4',
	status            => 'completed',
	conclusion        => 'success',
	name              => 'test-coverage',
	check_run_url     => 'https://api.github.com/repos/github/hello-world/check-runs/4',
	labels            => [ qw(self-hosted foo bar) ],
	runner_id         => 1,
	runner_name       => 'my runner',
	runner_group_id   => 2,
	runner_group_name => 'my runner group',
	workflow_name     => 'Build',
	head_branch       => 'main',
	);

my %full = (
	%job,
	run_attempt => 1,
	steps       => [
		{
		name         => 'Set up job',
		status       => 'completed',
		conclusion   => 'success',
		number       => 1,
		started_at   => '2019-08-08T15:01:02Z',
		completed_at => '2019-08-08T15:01:03Z',
		},
		],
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

The object keeps every field it is given, with only the required
fields and with all of them.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ required => \%job ], [ full => \%full ] ) {
		my( $name, $hash ) = $shape->@*;
		my $job = $class->new( { $hash->%* } );
		isa_ok $job, $class, $name;
		is_deeply [ sort keys $job->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $job = $class->new( { %full } );
	is $job->id, 21, 'id';
	is $job->run_id, 5, 'run_id';
	is $job->run_url, 'https://api.github.com/repos/github/hello-world/actions/runs/5', 'run_url';
	is $job->run_attempt, 1, 'run_attempt';
	is $job->node_id, 'MDg6Q2hlY2tSdW40', 'node_id';
	is $job->head_sha, '009b8a3a9ccbb128af87f9b1c0f4c62e8a304f6d', 'head_sha';
	is $job->url, 'https://api.github.com/repos/github/hello-world/actions/jobs/21', 'url';
	is $job->html_url, 'https://github.com/github/hello-world/runs/4', 'html_url';
	is $job->status, 'completed', 'status';
	is $job->conclusion, 'success', 'conclusion';
	is $job->name, 'test-coverage', 'name';
	is $job->check_run_url, 'https://api.github.com/repos/github/hello-world/check-runs/4', 'check_run_url';
	is_deeply $job->labels, [ qw(self-hosted foo bar) ], 'labels';
	is $job->runner_id, 1, 'runner_id';
	is $job->runner_name, 'my runner', 'runner_name';
	is $job->runner_group_id, 2, 'runner_group_id';
	is $job->runner_group_name, 'my runner group', 'runner_group_name';
	is $job->workflow_name, 'Build', 'workflow_name';
	is $job->head_branch, 'main', 'head_branch';

	is scalar $job->steps->@*, 1, 'one step';
	is $job->steps->[0]{name}, 'Set up job', 'step name';
	is $job->steps->[0]{number}, 1, 'step number';
	};

=item * timestamps

C<created_at>, C<started_at>, and C<completed_at> are
L<Ghojo::Type::Value::DateTime> objects, and an undefined
C<completed_at> stays undefined.

=cut

subtest 'timestamps' => sub {
	my $job = $class->new( { %job } );
	foreach my $field ( sort keys %timestamps ) {
		isa_ok $job->$field(), 'Ghojo::Type::Value::DateTime', $field;
		is $job->$field()->as_utc_string, $timestamps{$field}, "$field keeps the time";
		}

	my $running = $class->new( { %job, completed_at => undef, conclusion => undef } );
	isa_ok $running, $class, 'unfinished job';
	ok ! defined $running->completed_at, 'undefined completed_at stays undefined';
	ok ! defined $running->conclusion, 'undefined conclusion stays undefined';
	};

=item * missing required fields

Without one of its required fields, C<new> warns and returns nothing.
With no argument, it does the same. A required field that is there
but undefined is fine.

=cut

subtest 'missing required fields' => sub {
	foreach my $field ( sort keys %job ) {
		my %hash = %job;
		delete $hash{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $job = $class->new( \%hash );
		ok ! defined $job, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/\Q$class\E is missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	is scalar @warnings, 1, 'no argument warns once';

	my $unassigned = $class->new( { %job, runner_id => undef, runner_name => undef } );
	isa_ok $unassigned, $class, 'undefined runner';
	is scalar @warnings, 1, 'undefined runner does not warn';
	};

=item * unknown keys

A key that is not a job field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $job = $class->new( { %job, bogus => 1 } );
	is_deeply [ sort keys $job->%* ], [ sort keys %job ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Workflow::Run::Job>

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
