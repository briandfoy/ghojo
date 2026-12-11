package Ghojo::Porcelain::AgentAutomations;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::AgentAutomations' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::AgentAutomations - the friendly layer for Copilot agent automations

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for Copilot agent automations:
the work that takes several of the operations in
L<Ghojo::Plumbing::AgentAutomations>. L<Ghojo> loads it. It gives Ghojo
a method for each operation in L<Ghojo::Plumbing::AgentAutomations>,
and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<agent_automations_list_repo_automations_p>. The twin takes the same
arguments and returns a L<Mojo::Promise> that resolves to the same
result. Every method returns a result; see L<Ghojo::Engine> for the
errors a result can have.

=head2 Methods

=over 4

=item * agent_automations_attach_automation_tag( owner => OWNER, repo => REPO, automation_id => ID, tag_id => ID, expected_tag_membership_version => VERSION )

Add an automation to a tag, and get the automation's tags as a
L<Ghojo::Type::Repository::Automation::TagMembership>.

=item * agent_automations_create_repo_automation(owner => OWNER, repo => REPO, name => NAME, prompt => TEXT [, triggers => HASH_REF, model => MODEL, reasoning_effort => EFFORT, tools => ARRAY_REF, enabled => BOOLEAN, type => TYPE, require_actor_write_permission => BOOLEAN, continuous_history => BOOLEAN ] )

Create an automation in a repository, and get it as a
L<Ghojo::Type::Repository::Automation>.

=item * agent_automations_create_repo_automation_tag( owner => OWNER, repo => REPO, name => NAME, idempotency_key => KEY [, description => TEXT ] )

Create an automation tag in a repository, and get it as a
L<Ghojo::Type::Repository::Automation::Tag>.

=item * agent_automations_create_repo_automation_task( owner => OWNER, repo => REPO, automation_id => ID, event => EVENT [, context => TEXT ] )

Ask GitHub to run an automation. GitHub runs it later; the success
holds a L<Ghojo::Type::Repository::Automation::RunResult> with the ID
of the task GitHub will create, which may not exist yet.

=item * agent_automations_delete_repo_automation( owner => OWNER, repo => REPO, automation_id => ID )

Delete an automation. This response returns no message body.

=item * agent_automations_delete_repo_automation_tag( owner => OWNER, repo => REPO, tag_id => ID, expected_tag_version => VERSION )

Delete an automation tag, without deleting its automations. This
response returns no message body.

=item * agent_automations_detach_automation_tag( owner => OWNER, repo => REPO, automation_id => ID, tag_id => ID, expected_tag_membership_version => VERSION )

Remove an automation from a tag, and get the automation's remaining
tags as a L<Ghojo::Type::Repository::Automation::TagMembership>.

=item * agent_automations_edit_repo_automation( owner => OWNER, repo => REPO, automation_id => ID [, name => NAME, enabled => BOOLEAN, require_actor_write_permission => BOOLEAN, continuous_history => BOOLEAN, model => MODEL, reasoning_effort => EFFORT, triggers => HASH_REF, prompt => TEXT, tools => ARRAY_REF ] )

Update an automation, and get the updated
L<Ghojo::Type::Repository::Automation>.

=item * agent_automations_update_repo_automation_tag( owner => OWNER, repo => REPO, tag_id => ID, expected_tag_version => VERSION [, name => NAME, description => TEXT ] )

Rename an automation tag or change its description, and get the
updated L<Ghojo::Type::Repository::Automation::Tag>.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * agent_automations_get_automation_revision( owner => OWNER, repo => REPO, automation_id => ID, revision_id => ID )

Get one revision of an automation.

=item * agent_automations_get_repo_automation( owner => OWNER, repo => REPO, automation_id => ID [, is_tag_membership_included => BOOLEAN ] )

Get an automation.

=item * agent_automations_get_repo_automation_tag( owner => OWNER, repo => REPO, tag_id => ID )

Get an automation tag in a repository.

=item * agent_automations_list_automation_revisions( owner => OWNER, repo => REPO, automation_id => ID [, cursor => CURSOR, per_page => N ] )

List the revisions of an automation.

=item * agent_automations_list_automations( [ page => N, per_page => N, type => TYPE ] )

List the automations the token user created, in every repository.

=item * agent_automations_list_available_repo_automation_tools( owner => OWNER, repo => REPO )

List the tools an automation in a repository can use.

=item * agent_automations_list_available_repo_automation_triggers( owner => OWNER, repo => REPO )

List the triggers an automation in a repository can use.

=item * agent_automations_list_repo_automation_tags( owner => OWNER, repo => REPO [, page => N, per_page => N ] )

List the automation tags in a repository.

=item * agent_automations_list_repo_automation_tasks( owner => OWNER, repo => REPO, automation_id => ID [, per_page => N, page => N, sort => SORT, direction => DIRECTION, state => STATES, is_archived => BOOLEAN ] )

List the tasks an automation has run.

=item * agent_automations_list_repo_automations( owner => OWNER, repo => REPO [, page => N, per_page => N, type => TYPE, tag_id => ID, is_tag_membership_included => BOOLEAN ] )

List the automations in a repository.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::AgentAutomations>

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
