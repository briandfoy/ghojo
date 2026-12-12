package Ghojo::Type::Repository::Workflow::Run::PendingDeployment;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		current_user_can_approve
		environment
		reviewers
		wait_timer
		wait_timer_started_at
		);
	}

sub _required ( $class ) { $class->_accepts }

sub _datetime_fields ( $class ) { qw(wait_timer_started_at) }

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

Ghojo::Type::Repository::Workflow::Run::PendingDeployment - a deployment waiting for approval

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Workflow::Run::PendingDeployment;

	my $pending = Ghojo::Type::Repository::Workflow::Run::PendingDeployment->new( {
		environment              => { id => 161088068, name => 'staging' },
		wait_timer               => 30,
		wait_timer_started_at    => '2020-11-23T22:00:40Z',
		current_user_can_approve => true,
		reviewers                => [
			{ type => 'User', reviewer => { login => 'octocat', id => 1 } },
			],
		} );

	say $pending->environment->{name};  # staging
	say $pending->wait_timer;           # 30

=head1 DESCRIPTION

This represents a deployment in a workflow run that is waiting for an
environment's protection rules, such as a reviewer's approval or a
wait timer. Getting the pending deployments of a workflow run with
C</repos/{owner}/{repo}/actions/runs/{run_id}/pending_deployments>
returns a list of these.

It comes from these API schemas:

=over 4

=item * C<pending-deployment>

=back

=over 4

=item * new( HASH_REF )

Create a new pending deployment from HASH_REF, a pending deployment as
GitHub sends it. It warns about each key that is not a pending
deployment field and leaves it out. If HASH_REF does not have one of
C<current_user_can_approve>, C<environment>, C<reviewers>,
C<wait_timer>, or C<wait_timer_started_at>, it warns and returns
nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * current_user_can_approve

A boolean. Whether the token user can approve the deployment.

=item * environment

A hash reference. The environment the deployment waits on, with the
keys C<id>, C<node_id>, C<name> (such as C<staging>), C<url>, and
C<html_url>.

=item * reviewers

An array reference of hash references, one for each user or team that
can approve the deployment, with the keys C<type> (C<User> or
C<Team>) and C<reviewer>. The C<reviewer> is a hash reference of the
user or team as GitHub sends it.

=item * wait_timer

An integer. How long the wait timer runs, in minutes.

=item * wait_timer_started_at

A L<Ghojo::Type::Value::DateTime>, or C<undef>. When the wait timer
started.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for workflow runs

L<https://docs.github.com/en/rest/actions/workflow-runs?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<pending-deployment> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
