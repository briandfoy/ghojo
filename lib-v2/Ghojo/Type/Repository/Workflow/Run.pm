package Ghojo::Type::Repository::Workflow::Run;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Ghojo::Type::Repository::Commit;
use Ghojo::Type::Repository::PullRequest;
use Ghojo::Type::Repository::Workflow::Reference;

sub _user_fields ( $class ) { qw(actor triggering_actor) }

sub _repository_fields ( $class ) { qw(repository head_repository) }

sub _datetime_fields ( $class ) { qw(created_at updated_at run_started_at) }

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{head_commit} = Ghojo::Type::Repository::Commit->new( $data{head_commit} )
		if defined $data{head_commit};

	$data{pull_requests} = [ map { Ghojo::Type::Repository::PullRequest->new( $_ ) } $data{pull_requests}->@* ]
		if defined $data{pull_requests};

	$data{referenced_workflows} = [ map { Ghojo::Type::Repository::Workflow::Reference->new( $_ ) } $data{referenced_workflows}->@* ]
		if defined $data{referenced_workflows};

	$class->SUPER::new( \%data );
	}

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

	use Ghojo::Type::Repository::Workflow::Run;

	my $run = Ghojo::Type::Repository::Workflow::Run->new( {
		name       => 'Build',
		head_sha   => 'acb5820ced9479c074f688cc328bf03f341a511d',
		status     => 'completed',
		conclusion => 'success',
		} );

	my $outcome = $run->status eq 'completed' ? $run->conclusion : $run->status;
	say $run->name, ': ', $outcome;  # Build: success

=head1 DESCRIPTION

This represents one run of a GitHub Actions workflow. Each time an
event, such as a push or a pull request, triggers a workflow, GitHub
starts a run. The run records which commit it ran on, what triggered
it, where it is in its life, and how it turned out. Re-running a
workflow makes a new attempt of the same run, not a new run.

Runs come from the C</repos/{owner}/{repo}/actions/runs> endpoints,
which list a repository's runs, get one run, and re-run, cancel, or
delete it, and from C</repos/{owner}/{repo}/actions/workflows/{workflow_id}/runs>,
which lists the runs of one workflow.

It comes from these API schemas:

=over 4

=item * C<workflow-run>

=back

=over 4

=item * new( HASH_REF )

Create a new run from HASH_REF, a workflow run as GitHub sends it. It
warns about each key that is not a run field and leaves it out.

The fields that hold other things come back as their types:
C<actor> and C<triggering_actor> are L<Ghojo::Type::User> objects,
C<repository> and C<head_repository> are L<Ghojo::Type::Repository>
objects, C<head_commit> is a L<Ghojo::Type::Repository::Commit>, and
each of C<pull_requests> is a L<Ghojo::Type::Repository::PullRequest>,
and each of C<referenced_workflows> is a
L<Ghojo::Type::Repository::Workflow::Reference>.
A field that is C<undef> stays C<undef>. HASH_REF itself is not
changed.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * actor

A L<Ghojo::Type::User>. The user who triggered the first attempt of
the run.

=item * artifacts_url

A URL. The API URL for the run's artifacts.

=item * cancel_url

A URL. The API URL to cancel the run.

=item * check_suite_id

An integer. The ID of the check suite for the run.

=item * check_suite_node_id

A string. GitHub's GraphQL identifier for the check suite for the run.

=item * check_suite_url

A URL. The API URL for the check suite for the run.

=item * conclusion

A string. How the run turned out: C<success>, C<failure>, C<neutral>,
C<cancelled>, C<skipped>, C<timed_out>, C<action_required>, or
C<stale>. It is C<undef> until the run's C<status> is C<completed>.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the run was created.

=item * display_title

A string. The title of the run on GitHub: the C<run-name> from the
workflow file if it has one, and otherwise a title from the event,
such as the commit message for a push.

=item * event

A string. The event that triggered the run, such as C<push>,
C<pull_request>, C<schedule>, or C<workflow_dispatch>.

=item * head_branch

A string. The branch the run ran on, or C<undef> if there is none.

=item * head_commit

A L<Ghojo::Type::Repository::Commit>, the commit the run ran on, in
its short shape: C<id>, C<tree_id>, C<message>, C<timestamp>,
C<author>, and C<committer>.

=item * head_repository

A L<Ghojo::Type::Repository>. The repository that holds the commit the
run ran on. For a pull request from a fork, this is the fork.

=item * head_repository_id

An integer. The ID of C<head_repository>.

=item * head_sha

A string. The SHA of the commit the run ran on, which is also the
version of the workflow file it used.

=item * html_url

A URL. The web page for the run.

=item * id

An integer. GitHub's unique identifier for the run.

=item * jobs_url

A URL. The API URL for the run's jobs.

=item * logs_url

A URL. The API URL to download the run's logs.

=item * name

A string. The name of the workflow, or C<undef> if it has none.

=item * node_id

A string. GitHub's GraphQL identifier for the run.

=item * path

A string. The path of the workflow file, with the ref it came from,
such as C<.github/workflows/build.yml@main>.

=item * previous_attempt_url

A URL. The API URL for the run's previous attempt, or C<undef> if this
is the first attempt.

=item * pull_requests

A list of L<Ghojo::Type::Repository::PullRequest>, the open pull
requests whose head branch or head commit matches the run. These are
not necessarily the pull requests that triggered it.

=item * referenced_workflows

A list of L<Ghojo::Type::Repository::Workflow::Reference>, the reusable
workflows the run called, or C<undef>.

=item * repository

A L<Ghojo::Type::Repository>. The repository the run belongs to.

=item * rerun_url

A URL. The API URL to re-run the run.

=item * run_attempt

An integer. The attempt number: 1 for the first attempt, and one more
for each re-run.

=item * run_number

An integer. The run's number among the runs of its workflow, counting
up from 1.

=item * run_started_at

A L<Ghojo::Type::Value::DateTime>. When the latest attempt started.

=item * status

A string. Where the run is in its life: C<requested>, C<queued>,
C<pending>, C<waiting>, C<in_progress>, or C<completed>. Once it is
C<completed>, C<conclusion> says how it turned out.

=item * triggering_actor

A L<Ghojo::Type::User>. The user who triggered the latest attempt of
the run. For a re-run, this can differ from C<actor>.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the run last changed.

=item * url

A URL. The API URL for the run.

=item * workflow_id

An integer. The ID of the workflow the run belongs to.

=item * workflow_url

A URL. The API URL for the workflow the run belongs to.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository>

=item * L<Ghojo::Type::Repository::Commit>

=item * L<Ghojo::Type::Repository::PullRequest>

=item * L<Ghojo::Type::Repository::Workflow::Reference>

=item * L<Ghojo::Type::User>

=back

=head1 SEE ALSO

=over 4

=item * About workflows

L<https://docs.github.com/en/actions/writing-workflows/about-workflows>

=item * Re-running workflows and jobs

L<https://docs.github.com/en/actions/managing-workflow-runs-and-deployments/managing-workflow-runs/re-running-workflows-and-jobs>

=item * The REST endpoints for workflow runs

L<https://docs.github.com/en/rest/actions/workflow-runs?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<workflow-run> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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

__DATA__
{
  "id": 30433642,
  "name": "Build",
  "node_id": "MDEyOldvcmtmbG93IFJ1bjI2OTI4OQ==",
  "check_suite_id": 42,
  "check_suite_node_id": "MDEwOkNoZWNrU3VpdGU0Mg==",
  "head_branch": "main",
  "head_sha": "acb5820ced9479c074f688cc328bf03f341a511d",
  "path": ".github/workflows/build.yml@main",
  "run_number": 562,
  "event": "push",
  "display_title": "Update README.md",
  "status": "queued",
  "conclusion": null,
  "workflow_id": 159038,
  "url": "https://api.github.com/repos/octo-org/octo-repo/actions/runs/30433642",
  "html_url": "https://github.com/octo-org/octo-repo/actions/runs/30433642",
  "pull_requests": [],
  "created_at": "2020-01-22T19:33:08Z",
  "updated_at": "2020-01-22T19:33:08Z",
  "actor": {
    "login": "octocat",
    "id": 1,
    "type": "User"
  },
  "run_attempt": 1,
  "referenced_workflows": [
    {
      "path": "octocat/Hello-World/.github/workflows/deploy.yml@main",
      "sha": "86e8bc9ecf7d38b1ed2d2cfb8eb87ba9b35b01db",
      "ref": "refs/heads/main"
    }
  ],
  "run_started_at": "2020-01-22T19:33:08Z",
  "triggering_actor": {
    "login": "octocat",
    "id": 1,
    "type": "User"
  },
  "jobs_url": "https://api.github.com/repos/octo-org/octo-repo/actions/runs/30433642/jobs",
  "logs_url": "https://api.github.com/repos/octo-org/octo-repo/actions/runs/30433642/logs",
  "check_suite_url": "https://api.github.com/repos/octo-org/octo-repo/check-suites/414944374",
  "artifacts_url": "https://api.github.com/repos/octo-org/octo-repo/actions/runs/30433642/artifacts",
  "cancel_url": "https://api.github.com/repos/octo-org/octo-repo/actions/runs/30433642/cancel",
  "rerun_url": "https://api.github.com/repos/octo-org/octo-repo/actions/runs/30433642/rerun",
  "previous_attempt_url": "https://api.github.com/repos/octo-org/octo-repo/actions/runs/30433642/attempts/1",
  "workflow_url": "https://api.github.com/repos/octo-org/octo-repo/actions/workflows/159038",
  "head_commit": {
    "id": "acb5820ced9479c074f688cc328bf03f341a511d",
    "tree_id": "d23f6eedb1e1b9610bbc754ddb5197bfe7271223",
    "message": "Create linter.yaml",
    "timestamp": "2020-01-22T19:33:05Z",
    "author": {
      "name": "Octo Cat",
      "email": "octocat@github.com"
    },
    "committer": {
      "name": "GitHub",
      "email": "noreply@github.com"
    }
  },
  "repository": {
    "id": 1296269,
    "node_id": "MDEwOlJlcG9zaXRvcnkxMjk2MjY5",
    "name": "Hello-World",
    "full_name": "octocat/Hello-World"
  },
  "head_repository": {
    "id": 217723378,
    "node_id": "MDEwOlJlcG9zaXRvcnkyMTc3MjMzNzg=",
    "name": "octo-repo",
    "full_name": "octo-org/octo-repo"
  }
}
