package Ghojo::Type::Repository::Workflow::Run::Job;
use v5.40;
use parent qw(Ghojo::Type::Base);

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

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Workflow::Run::Job - a job in a workflow run

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<job>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * check_run_url

A string.

=item * completed_at

A timestamp. The time that the job finished, in ISO 8601 format.

=item * conclusion

One of C<success>, C<failure>, C<neutral>, C<cancelled>, C<skipped>, C<timed_out>, C<action_required>. The outcome of the job.

=item * created_at

A timestamp. The time that the job created, in ISO 8601 format.

=item * head_branch

A string. The name of the current branch.

=item * head_sha

A string. The SHA of the commit that is being run.

=item * html_url

A string.

=item * id

An integer. The id of the job.

=item * labels

A list of string. Labels for the workflow job.

=item * name

A string. The name of the job.

=item * node_id

A string.

=item * run_attempt

An integer. Attempt number of the associated workflow run, 1 for first attempt and higher if the workflow was re-run.

=item * run_id

An integer. The id of the associated workflow run.

=item * run_url

A string.

=item * runner_group_id

An integer. The ID of the runner group to which this job has been assigned.

=item * runner_group_name

A string. The name of the runner group to which this job has been assigned.

=item * runner_id

An integer. The ID of the runner to which this job has been assigned.

=item * runner_name

A string. The name of the runner to which this job has been assigned.

=item * started_at

A timestamp. The time that the job started, in ISO 8601 format.

=item * status

One of C<queued>, C<in_progress>, C<completed>, C<waiting>, C<requested>, C<pending>. The phase of the lifecycle that the job is currently in.

=item * steps

A list of object. Steps in this job.

=item * url

A string.

=item * workflow_name

A string. The name of the workflow.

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
