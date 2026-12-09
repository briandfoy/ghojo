package Ghojo::Type::Repository::Environment;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		created_at
		deployment_branch_policy
		html_url
		id
		name
		node_id
		protection_rules
		updated_at
		url
		);
	}

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Environment - a deployment environment in a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Environment;

	my $environment = Ghojo::Type::Repository::Environment->new( {
		name       => 'release',
		created_at => '2020-11-23T22:00:40Z',
		} );

	say $environment->name;  # release

=head1 DESCRIPTION

This represents a deployment environment, a named target such as
C<staging> or C<release> that a repository's GitHub Actions workflows
deploy to. An environment can have its own secrets and variables, which
only jobs that use that environment can read, and protection rules, such
as required reviewers or a wait timer, that a job must pass before it
runs.

Environments come from the C</repos/{owner}/{repo}/environments>
endpoints, which list, get, create, update, and delete a repository's
environments.

It comes from these API schemas:

=over 4

=item * C<environment>

=back

=over 4

=item * new( HASH_REF )

Create a new environment from HASH_REF, an environment as GitHub sends
it. It warns about each key that is not an environment field and leaves
it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the environment was created.

=item * deployment_branch_policy

An object, or C<undef> if every branch can deploy to the environment.
It has two booleans: C<protected_branches>, true if only branches with
branch protection rules can deploy, and C<custom_branch_policies>, true
if only branches that match the environment's branch name patterns can
deploy. Exactly one of them is true.

=item * html_url

A URL. The web page for the environment's deployments.

=item * id

An integer. GitHub's unique identifier for the environment.

=item * name

A string. The name of the environment.

=item * node_id

A string. GitHub's GraphQL identifier for the environment.

=item * protection_rules

A list of objects, the rules a job must pass before it can use the
environment. Each rule has an C<id>, a C<node_id>, and a C<type>:

=over 4

=item * C<wait_timer>, with C<wait_timer>, the minutes to wait before a job can proceed

=item * C<required_reviewers>, with C<reviewers>, the users or teams that may approve a job, and C<prevent_self_review>, true if the person who started the deployment cannot approve it

=item * C<branch_policy>, which limits the branches that can deploy

=back

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the environment was last updated.

=item * url

A URL. The API URL for the environment.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Organization::Team>

=item * L<Ghojo::Type::User>

=back

=head1 SEE ALSO

=over 4

=item * Managing environments for deployment

L<https://docs.github.com/en/actions/managing-workflow-runs-and-deployments/managing-deployments/managing-environments-for-deployment>

=item * The REST endpoints for deployment environments

L<https://docs.github.com/en/rest/deployments/environments?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<environment> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
  "id": 161088068,
  "node_id": "MDExOkVudmlyb25tZW50MTYxMDg4MDY4",
  "name": "staging",
  "url": "https://api.github.com/repos/github/hello-world/environments/staging",
  "html_url": "https://github.com/github/hello-world/deployments/activity_log?environments_filter=staging",
  "created_at": "2020-11-23T22:00:40Z",
  "updated_at": "2020-11-23T22:00:40Z",
  "protection_rules": [
    {
      "id": 3736,
      "node_id": "MDQ6R2F0ZTM3MzY=",
      "type": "wait_timer",
      "wait_timer": 30
    },
    {
      "id": 3756,
      "node_id": "MDQ6R2F0ZTM3NTY=",
      "type": "branch_policy"
    }
  ],
  "deployment_branch_policy": {
    "protected_branches": false,
    "custom_branch_policies": true
  }
}
