package Ghojo::Type::Repository::Issue::Event;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		actor
		assignee
		assigner
		author_association
		blocked_by
		blocking
		commit_id
		commit_url
		created_at
		dismissed_review
		event
		id
		intent
		issue
		issue_type
		label
		lock_reason
		milestone
		node_id
		parent_issue
		performed_via_github_app
		prev_issue_type
		project_card
		rename
		requested_reviewer
		requested_team
		review_requester
		sub_issue
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Issue::Event - an event on an issue

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<issue-event>

=item * C<issue-event-for-issue>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * actor

A L<Ghojo::Type::User>. A GitHub user.

=item * assignee

A L<Ghojo::Type::User>. A GitHub user.

=item * assigner

A L<Ghojo::Type::User>. A GitHub user.

=item * author_association

One of C<COLLABORATOR>, C<CONTRIBUTOR>, C<FIRST_TIMER>, C<FIRST_TIME_CONTRIBUTOR>, C<MANNEQUIN>, C<MEMBER>, C<NONE>, C<OWNER>. How the author is associated with the repository. Only in C<issue-event>.

=item * blocked_by

An object. A minimal reference to an issue linked from a timeline event (e.g.

=item * blocking

An object. A minimal reference to an issue linked from a timeline event (e.g.

=item * commit_id

A string.

=item * commit_url

A string.

=item * created_at

A timestamp.

=item * dismissed_review

An object.

=item * event

A string.

=item * id

An integer.

=item * intent

An object. The intent behind an agent's action on an issue, including the rationale and confidence.

=item * issue

A L<Ghojo::Type::Repository::Issue>. Issues are a great way to keep track of tasks, enhancements, and bugs for your projects. Only in C<issue-event>.

=item * issue_type

An object. The type of issue.

=item * label

An object. Issue Event Label.

=item * lock_reason

A string.

=item * milestone

An object. Issue Event Milestone.

=item * node_id

A string.

=item * parent_issue

An object. A minimal reference to an issue linked from a timeline event (e.g.

=item * performed_via_github_app

A L<Ghojo::Type::App>. GitHub apps are a new way to extend GitHub.

=item * prev_issue_type

An object. The type of issue.

=item * project_card

An object. Issue Event Project Card.

=item * rename

An object. Issue Event Rename.

=item * requested_reviewer

A L<Ghojo::Type::User>. A GitHub user.

=item * requested_team

A L<Ghojo::Type::Organization::Team>. Groups of organization members that gives permissions on specified repositories.

=item * review_requester

A L<Ghojo::Type::User>. A GitHub user.

=item * sub_issue

An object. A minimal reference to an issue linked from a timeline event (e.g.

=item * url

A URL.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::App>

=item * L<Ghojo::Type::Organization::Team>

=item * L<Ghojo::Type::Repository>

=item * L<Ghojo::Type::Repository::Issue>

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
