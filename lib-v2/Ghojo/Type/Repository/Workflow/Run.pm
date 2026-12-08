package Ghojo::Type::Repository::Workflow::Run;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		actor
		artifacts_url
		cancel_url
		check_suite_id
		check_suite_node_id
		check_suite_url
		conclusion
		created_at
		display_title
		event
		head_branch
		head_commit
		head_repository
		head_repository_id
		head_sha
		html_url
		id
		jobs_url
		logs_url
		name
		node_id
		path
		previous_attempt_url
		pull_requests
		referenced_workflows
		repository
		rerun_url
		run_attempt
		run_number
		run_started_at
		status
		triggering_actor
		updated_at
		url
		workflow_id
		workflow_url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Workflow::Run - one run of a workflow

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<workflow-run>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * actor

A L<Ghojo::Type::User>. A GitHub user.

=item * artifacts_url

A string. The URL to the artifacts for the workflow run.

=item * cancel_url

A string. The URL to cancel the workflow run.

=item * check_suite_id

An integer. The ID of the associated check suite.

=item * check_suite_node_id

A string. The node ID of the associated check suite.

=item * check_suite_url

A string. The URL to the associated check suite.

=item * conclusion

A string.

=item * created_at

A timestamp.

=item * display_title

A string. The event-specific title associated with the run or the run-name if set, or the value of C<run-name> if it is set in the workflow.

=item * event

A string.

=item * head_branch

A string.

=item * head_commit

A L<Ghojo::Type::Repository::Commit>. A commit.

=item * head_repository

A L<Ghojo::Type::Repository>. Minimal Repository.

=item * head_repository_id

An integer.

=item * head_sha

A string. The SHA of the head commit that points to the version of the workflow being run.

=item * html_url

A string.

=item * id

An integer. The ID of the workflow run.

=item * jobs_url

A string. The URL to the jobs for the workflow run.

=item * logs_url

A string. The URL to download the logs for the workflow run.

=item * name

A string. The name of the workflow run.

=item * node_id

A string.

=item * path

A string. The full path of the workflow.

=item * previous_attempt_url

A string. The URL to the previous attempted run of this workflow, if one exists.

=item * pull_requests

A list of L<Ghojo::Type::Repository::PullRequest>. Pull requests that are open with a C<head_sha> or C<head_branch> that matches the workflow run.

=item * referenced_workflows

A list of object.

=item * repository

A L<Ghojo::Type::Repository>. Minimal Repository.

=item * rerun_url

A string. The URL to rerun the workflow run.

=item * run_attempt

An integer. Attempt number of the run, 1 for first attempt and higher if the workflow was re-run.

=item * run_number

An integer. The auto incrementing run number for the workflow run.

=item * run_started_at

A timestamp. The start time of the latest run.

=item * status

A string.

=item * triggering_actor

A L<Ghojo::Type::User>. A GitHub user.

=item * updated_at

A timestamp.

=item * url

A string. The URL to the workflow run.

=item * workflow_id

An integer. The ID of the parent workflow.

=item * workflow_url

A string. The URL to the workflow.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository>

=item * L<Ghojo::Type::Repository::Commit>

=item * L<Ghojo::Type::Repository::PullRequest>

=item * L<Ghojo::Type::User>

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
