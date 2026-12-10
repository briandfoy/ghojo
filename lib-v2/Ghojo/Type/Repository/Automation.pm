package Ghojo::Type::Repository::Automation;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		continuous_history
		created_at
		created_by
		enabled
		id
		model
		name
		prompt
		reasoning_effort
		require_actor_write_permission
		tag_ids
		tag_membership_version
		tools
		triggers
		type
		unavailable_tag_ids
		updated_at
		);
	}

sub _required ( $class ) {
	qw(
		created_at
		created_by
		id
		name
		prompt
		updated_at
		);
	}

sub _user_fields ( $class ) { qw(created_by) }

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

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

Ghojo::Type::Repository::Automation - a Copilot automation in a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Automation;

	my $automation = Ghojo::Type::Repository::Automation->new( {
		id         => 'a1b2c3d4-e5f6-7890-abcd-ef1234567890',
		name       => 'Issue triage',
		prompt     => 'Inspect the new issue and suggest labels.',
		created_at => '2026-05-01T12:00:00Z',
		updated_at => '2026-05-01T12:00:00Z',
		created_by => { id => 123 },
		} );

	say $automation->name;            # Issue triage
	say $automation->created_by->id;  # 123

=head1 DESCRIPTION

This represents an automation in a repository: a prompt that Copilot
runs on a schedule or when something happens in the repository, such
as an issue being opened. Creating one with
C</repos/{owner}/{repo}/automations> under C</agents> returns one of
these.

It comes from these API schemas:

=over 4

=item * the unnamed schema of the C<201> response of
C<agent-automations/create-repo-automation>, which
C<agent-automations/get-repo-automation> and
C<agent-automations/edit-repo-automation> also return

=back

=over 4

=item * new( HASH_REF )

Create a new automation from HASH_REF, an automation as GitHub sends
it. It warns about each key that is not an automation field and leaves
it out. If HASH_REF does not have one of C<created_at>, C<created_by>,
C<id>, C<name>, C<prompt>, or C<updated_at>, it warns and returns
nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * continuous_history

A boolean. Whether each run builds on the session history of the
runs before it. Runs of the same automation then go one at a time.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the automation was created.

=item * created_by

A L<Ghojo::Type::User>. The user who created the automation. GitHub
sends only the user's C<id>. For an installation token, this is the
app's bot account.

=item * enabled

A boolean. Whether the automation is on.

=item * id

A string. The automation's ID, such as
C<a1b2c3d4-e5f6-7890-abcd-ef1234567890>.

=item * model

A string, such as C<gpt-6-sol>. The model the automation's sessions
use, or C<undef> when GitHub picks the model.

=item * name

A string. The name of the automation, such as C<Issue triage>.

=item * prompt

A string. What the automation asks Copilot to do.

=item * reasoning_effort

A string, such as C<high>. The reasoning effort the automation's
sessions use, or C<undef> when they use the model's default.

=item * require_actor_write_permission

A boolean. Whether a run started by an event needs the person who
caused the event to have write access to the repository. It does not
apply to scheduled runs.

=item * tag_ids

An array reference of strings. The IDs of the active tags on the
automation. GitHub sends this only when the request asks for tag
membership, so C<undef> does not mean the automation has no tags.

=item * tag_membership_version

A string. An opaque version of the automation's tag membership.

=item * tools

An array reference of strings. The tools the automation may use, such
as C<github/issue_read>.

=item * triggers

A hash reference. What starts the automation. Each key is a trigger,
and its value is a hash reference of that trigger's settings. The key
C<interval> runs the automation on a schedule, with the keys
C<cadence> (an array reference of C<hourly>, C<daily>, or C<weekly>),
C<hour_utc>, C<minute_utc>, and C<day_of_week>. The other keys are
events, such as C<issue_opened>, C<issue_labeled>, C<issue_comment>,
C<pull_request_opened>, C<pull_request_merged>, C<workflow_run>, and
C<discussion_opened>, and most of them take a search C<query>. Most
triggers also take C<write_scope> (C<trigger> or C<repository>) and
C<allow_copilot_triggers>.

=item * type

One of C<personal> or C<shared>. A personal automation is private to
the user who made it and runs as that user. A shared automation
belongs to the repository, anyone who can read the repository can see
it, and it runs as the Copilot app.

=item * unavailable_tag_ids

An array reference of strings. Tag IDs stored on the automation that
no longer name an active tag. GitHub sends this beside C<tag_ids>.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the automation last changed.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for agent automations

L<https://docs.github.com/en/rest/agent-automations/agent-automations?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<agent-automations/create-repo-automation> response in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
