package Ghojo::Type::Actions::ForkPrWorkflowsPrivateRepos;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		require_approval_for_fork_pr_workflows
		run_workflows_from_fork_pull_requests
		send_secrets_and_variables
		send_write_tokens_to_workflows
		);
	}

sub _required ( $class ) {
	qw(
		require_approval_for_fork_pr_workflows
		run_workflows_from_fork_pull_requests
		send_secrets_and_variables
		send_write_tokens_to_workflows
		);
	}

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

Ghojo::Type::Actions::ForkPrWorkflowsPrivateRepos - how workflows from fork pull requests run in private repositories

=head1 SYNOPSIS

	use Ghojo::Type::Actions::ForkPrWorkflowsPrivateRepos;

	my $settings = Ghojo::Type::Actions::ForkPrWorkflowsPrivateRepos->new( {
		run_workflows_from_fork_pull_requests  => true,
		send_write_tokens_to_workflows         => false,
		send_secrets_and_variables             => false,
		require_approval_for_fork_pr_workflows => true,
		} );

	say 'forks run' if $settings->run_workflows_from_fork_pull_requests;

=head1 DESCRIPTION

This represents whether and how workflows run for pull requests from
forks of private repositories, in an organization or a repository.
Getting the settings with
C</orgs/{org}/actions/permissions/fork-pr-workflows-private-repos> or
C</repos/{owner}/{repo}/actions/permissions/fork-pr-workflows-private-repos>
returns one of these.

It comes from these API schemas:

=over 4

=item * C<actions-fork-pr-workflows-private-repos>

=back

=over 4

=item * new( HASH_REF )

Create a new set of fork pull request workflow settings from HASH_REF,
the settings as GitHub sends them. It warns about each key that is not
one of these settings and leaves it out. If HASH_REF does not have one
of C<require_approval_for_fork_pr_workflows>,
C<run_workflows_from_fork_pull_requests>,
C<send_secrets_and_variables>, or C<send_write_tokens_to_workflows>,
it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * require_approval_for_fork_pr_workflows

A boolean. Whether workflows for pull requests from forks wait for a
repository administrator to approve them before they run.

=item * run_workflows_from_fork_pull_requests

A boolean. Whether workflows for pull requests from forks may run in
private repositories.

=item * send_secrets_and_variables

A boolean. Whether workflows for pull requests from forks get the
secrets and variables.

=item * send_write_tokens_to_workflows

A boolean. Whether workflows for pull requests from forks may create
pull requests or approve pull request reviews.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub Actions permissions

L<https://docs.github.com/en/rest/actions/permissions?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions-fork-pr-workflows-private-repos> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
