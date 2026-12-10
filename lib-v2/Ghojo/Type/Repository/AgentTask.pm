package Ghojo::Type::Repository::AgentTask;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		archived_at
		artifacts
		created_at
		creator
		creator_type
		custom_agent
		html_url
		id
		name
		owner
		repository
		session_count
		sessions
		state
		updated_at
		url
		user_collaborators
		);
	}

sub _required ( $class ) {
	qw(
		created_at
		id
		state
		);
	}

sub _user_fields ( $class ) { qw(creator owner) }

sub _repository_fields ( $class ) { qw(repository) }

sub _datetime_fields ( $class ) { qw(archived_at created_at updated_at) }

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

Ghojo::Type::Repository::AgentTask - a Copilot cloud agent task in a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::AgentTask;

	my $task = Ghojo::Type::Repository::AgentTask->new( {
		id         => 'a1b2c3d4-e5f6-7890-abcd-ef1234567890',
		name       => 'Fix the login button on the homepage',
		state      => 'queued',
		created_at => '2025-01-01T00:00:00Z',
		} );

	say $task->name;   # Fix the login button on the homepage
	say $task->state;  # queued

=head1 DESCRIPTION

This represents a task that the Copilot cloud agent works on in a
repository, from a prompt the token user gave it. Starting a task with
C</agents/repos/{owner}/{repo}/tasks> returns one of these. Getting one
task also returns one, with its C<sessions>.

It comes from these API schemas:

=over 4

=item * the unnamed C<201> response of C<agent-tasks/create-task-in-repo>

=back

=over 4

=item * new( HASH_REF )

Create a new task from HASH_REF, a task as GitHub sends it. It warns
about each key that is not a task field and leaves it out. If HASH_REF
does not have one of C<id>, C<state>, or C<created_at>, it warns and
returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * archived_at

A L<Ghojo::Type::Value::DateTime>, or C<undef>. When the task was
archived, or C<undef> if it is not archived.

=item * artifacts

An array reference of hash references, one for each thing the task
made, such as a pull request or a branch. Each has the keys
C<provider> (always C<github>), C<type> (C<pull> or C<branch>), and
C<data>. For a pull request, C<data> has C<id> and C<global_id>; for a
branch, it has C<head_ref> and C<base_ref>.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the task was created.

=item * creator

A L<Ghojo::Type::User>. The user or organization that started the
task. GitHub sends only its C<id>.

=item * creator_type

One of C<user> or C<organization>. What kind of account started the
task.

=item * custom_agent

A hash reference with the key C<id>, the name of the custom agent the
task uses, such as C<performance-optimizer>.

=item * html_url

A URL. The web page of the task.

=item * id

A string. The task's ID, such as
C<a1b2c3d4-e5f6-7890-abcd-ef1234567890>.

=item * name

A string. A name GitHub made from the task's prompt.

=item * owner

A L<Ghojo::Type::User>. The owner of the repository. GitHub sends only
its C<id>.

=item * repository

A L<Ghojo::Type::Repository>. The repository the task belongs to.
GitHub sends only its C<id>.

=item * session_count

An integer. How many sessions the task has.

=item * sessions

An array reference of hash references, one for each session in the
task. Only when you get one task.

=item * state

One of C<queued>, C<in_progress>, C<completed>, C<failed>, C<idle>,
C<waiting_for_user>, C<timed_out>, or C<cancelled>. The state of the
task's latest session.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the task last changed.

=item * url

A URL. The API URL of the task.

=item * user_collaborators

An array reference of hash references, one for each user who works on
the task, each with only an C<id>. GitHub has deprecated this field.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for agent tasks

L<https://docs.github.com/en/rest/agent-tasks/agent-tasks?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<agent-tasks/create-task-in-repo> response in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
