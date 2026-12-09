package Ghojo::Type::Repository::Workflow;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		badge_url
		created_at
		deleted_at
		html_url
		id
		name
		node_id
		path
		state
		updated_at
		url
		);
	}

sub _datetime_fields ( $class ) { qw(created_at updated_at deleted_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Workflow - a GitHub Actions workflow in a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Workflow;

	my $workflow = Ghojo::Type::Repository::Workflow->new( {
		name  => 'CI',
		path  => '.github/workflows/ci.yml',
		state => 'active',
		} );

	say $workflow->name, ' is ', $workflow->state;  # CI is active

=head1 DESCRIPTION

This represents a GitHub Actions workflow: a workflow file under
F<.github/workflows/> in a repository, which says what jobs to run and
which events trigger them. Each time an event triggers the workflow,
GitHub starts a run (L<Ghojo::Type::Repository::Workflow::Run>).

A workflow has a state. It can run only while it is C<active>. Someone
can disable or enable it, and GitHub disables some workflows on its
own, such as the workflows in a fork, or a scheduled workflow in a
repository that has had no activity for a while.

Workflows come from the C</repos/{owner}/{repo}/actions/workflows>
endpoints, which list a repository's workflows, get one by its ID or
file name, enable or disable it, and start a run of it.

It comes from these API schemas:

=over 4

=item * C<workflow>

=back

=over 4

=item * new( HASH_REF )

Create a new workflow from HASH_REF, a workflow as GitHub sends it. It
warns about each key that is not a workflow field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * badge_url

A URL. The image of the workflow's status badge, which shows whether
its latest run passed.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the workflow was created.

=item * deleted_at

A L<Ghojo::Type::Value::DateTime>. When the workflow was deleted, or
C<undef> if it has not been deleted.

=item * html_url

A URL. The web page for the workflow file.

=item * id

An integer. GitHub's unique identifier for the workflow.

=item * name

A string. The workflow's C<name> from its workflow file, or the file's
path if it has no name.

=item * node_id

A string. GitHub's GraphQL identifier for the workflow.

=item * path

A string. The path of the workflow file in the repository, such as
F<.github/workflows/ci.yml>.

=item * state

A string. Whether the workflow can run:

=over 4

=item * C<active>, it can run

=item * C<deleted>, its workflow file was deleted

=item * C<disabled_fork>, it is in a fork, where GitHub disables workflows until someone enables them

=item * C<disabled_inactivity>, it is a scheduled workflow that GitHub disabled because the repository had no activity

=item * C<disabled_manually>, someone disabled it

=back

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the workflow last changed.

=item * url

A URL. The API URL for the workflow.

=back

=head1 SEE ALSO

=over 4

=item * About workflows

L<https://docs.github.com/en/actions/writing-workflows/about-workflows>

=item * Disabling and enabling a workflow

L<https://docs.github.com/en/actions/managing-workflow-runs-and-deployments/managing-workflow-runs/disabling-and-enabling-a-workflow>

=item * The REST endpoints for workflows

L<https://docs.github.com/en/rest/actions/workflows?apiVersion=2026-03-10>

=item * L<Ghojo::Type::Repository::Workflow::Run>

=item * GitHub's OpenAPI description of the REST API, which defines the C<workflow> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
  "id": 161335,
  "node_id": "MDg6V29ya2Zsb3cxNjEzMzU=",
  "name": "CI",
  "path": ".github/workflows/blank.yaml",
  "state": "active",
  "created_at": "2020-01-08T23:48:37.000-08:00",
  "updated_at": "2020-01-08T23:50:21.000-08:00",
  "url": "https://api.github.com/repos/octo-org/octo-repo/actions/workflows/161335",
  "html_url": "https://github.com/octo-org/octo-repo/blob/master/.github/workflows/161335",
  "badge_url": "https://github.com/octo-org/octo-repo/workflows/CI/badge.svg"
}
