package Ghojo::Type::Repository::Workflow::Run::Job;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		check_run_url
		completed_at
		conclusion
		created_at
		head_branch
		head_sha
		html_url
		id
		labels
		name
		node_id
		run_attempt
		run_id
		run_url
		runner_group_id
		runner_group_name
		runner_id
		runner_name
		started_at
		status
		steps
		url
		workflow_name
		);
	}

sub _required ( $class ) {
	qw(
		check_run_url
		completed_at
		conclusion
		created_at
		head_branch
		head_sha
		html_url
		id
		labels
		name
		node_id
		run_id
		run_url
		runner_group_id
		runner_group_name
		runner_id
		runner_name
		started_at
		status
		url
		workflow_name
		);
	}

sub _datetime_fields ( $class ) { qw(created_at started_at completed_at) }

sub _validate ( $self ) {
	foreach my $field ( $self->_required ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required key <$field>";
		return false;
		}
	return true;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Workflow::Run::Job - a job in a workflow run

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Workflow::Run::Job;

	my $job = Ghojo::Type::Repository::Workflow::Run::Job->new( {
		id            => 21,
		run_id        => 5,
		name          => 'test-coverage',
		workflow_name => 'Build',
		status        => 'completed',
		conclusion    => 'success',
		# and the other fields GitHub sends
		} );

	say $job->name;        # test-coverage
	say $job->conclusion;  # success

=head1 DESCRIPTION

This represents one job in a run of a GitHub Actions workflow: where
it ran, what state it is in, and the steps it has. Getting a job with
C</repos/{owner}/{repo}/actions/jobs/{job_id}> returns one of these,
and listing the jobs of a workflow run returns a list of them.

It comes from these API schemas:

=over 4

=item * C<job>

=back

=over 4

=item * new( HASH_REF )

Create a new job from HASH_REF, a job as GitHub sends it. It warns
about each key that is not a job field and leaves it out. If HASH_REF
does not have one of C<check_run_url>, C<completed_at>, C<conclusion>,
C<created_at>, C<head_branch>, C<head_sha>, C<html_url>, C<id>,
C<labels>, C<name>, C<node_id>, C<run_id>, C<run_url>,
C<runner_group_id>, C<runner_group_name>, C<runner_id>,
C<runner_name>, C<started_at>, C<status>, C<url>, or
C<workflow_name>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * check_run_url

A URL. The API URL of the check run for the job, such as
C<https://api.github.com/repos/github/hello-world/check-runs/4>.

=item * completed_at

A L<Ghojo::Type::Value::DateTime>, or C<undef> if the job has not
finished. When the job finished.

=item * conclusion

One of C<success>, C<failure>, C<neutral>, C<cancelled>, C<skipped>,
C<timed_out>, or C<action_required>, or C<undef> if the job has not
finished. The outcome of the job.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the job was created.

=item * head_branch

A string, or C<undef>. The name of the branch the job ran on, such as
C<main>.

=item * head_sha

A string. The SHA of the commit the job ran on.

=item * html_url

A URL, or C<undef>. The web page for the job.

=item * id

An integer. The ID of the job.

=item * labels

An array reference of strings. The labels from the job's C<runs-on>,
such as C<self-hosted>, that pick the runner for it.

=item * name

A string. The name of the job, such as C<test-coverage>.

=item * node_id

A string. GitHub's GraphQL identifier for the job.

=item * run_attempt

An integer. Which attempt of the workflow run the job belongs to: 1
for the first, and higher for each re-run.

=item * run_id

An integer. The ID of the workflow run the job belongs to.

=item * run_url

A URL. The API URL of the workflow run the job belongs to.

=item * runner_group_id

An integer, or C<undef> if no runner has the job yet. The ID of the
runner group the job is assigned to.

=item * runner_group_name

A string, or C<undef> if no runner has the job yet. The name of the
runner group the job is assigned to.

=item * runner_id

An integer, or C<undef> if no runner has the job yet. The ID of the
runner the job is assigned to.

=item * runner_name

A string, or C<undef> if no runner has the job yet. The name of the
runner the job is assigned to.

=item * started_at

A L<Ghojo::Type::Value::DateTime>. When the job started.

=item * status

One of C<queued>, C<in_progress>, C<completed>, C<waiting>,
C<requested>, or C<pending>. Where the job is in its life.

=item * steps

An array reference of hash references, one for each step in the job,
with the keys C<name>, C<number>, C<status> (one of C<queued>,
C<in_progress>, or C<completed>), C<conclusion>, C<started_at>, and
C<completed_at>. The times stay strings.

=item * url

A URL. The API URL of the job.

=item * workflow_name

A string, or C<undef>. The name of the workflow, such as C<Build>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for workflow jobs

L<https://docs.github.com/en/rest/actions/workflow-jobs?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<job> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

L<https://github.com/github/rest-api-description>

=back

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

__PACKAGE__
