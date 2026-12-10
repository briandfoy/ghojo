package Ghojo::Porcelain::AgentTasks;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::AgentTasks' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::AgentTasks - the friendly layer for Copilot cloud agent tasks

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for Copilot cloud agent tasks:
the work that takes several of the operations in
L<Ghojo::Plumbing::AgentTasks>. L<Ghojo> loads it. It gives Ghojo a
method for each operation in L<Ghojo::Plumbing::AgentTasks>, and has
no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<agent_tasks_list_tasks_for_repo_p>. The twin takes the same
arguments and returns a L<Mojo::Promise> that resolves to the same
result. Every method returns a result; see L<Ghojo::Engine> for the
errors a result can have.

=head2 Methods

=over 4

=item * agent_tasks_create_task_in_repo( owner => OWNER, repo => REPO, prompt => TEXT [, model => MODEL, custom_agent => AGENT, create_pull_request => BOOLEAN, base_ref => BRANCH, head_ref => BRANCH ] )

Start a Copilot cloud agent task in a repository, and get the new
L<Ghojo::Type::Repository::AgentTask>.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * agent_tasks_get_task_by_id( task_id => ID )

Get a task by its ID, with its sessions.

=item * agent_tasks_get_task_by_repo_and_id( owner => OWNER, repo => REPO, task_id => ID )

Get a task in a repository, with its sessions.

=item * agent_tasks_list_tasks( [ sort => SORT, direction => DIRECTION, state => STATES, is_archived => BOOLEAN, since => TIMESTAMP, per_page => N, page => N ] )

List the token user's Copilot cloud agent tasks.

=item * agent_tasks_list_tasks_for_repo( owner => OWNER, repo => REPO [, sort => SORT, direction => DIRECTION, state => STATES, is_archived => BOOLEAN, since => TIMESTAMP, creator_id => ARRAY_REF, per_page => N, page => N ] )

List the Copilot cloud agent tasks for a repository.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::AgentTasks>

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
