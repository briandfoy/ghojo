package Ghojo::Type::Repository::Issue::TimelineEvent;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		_links
		actor
		assignee
		author
		author_association
		blocked_by
		blocking
		body
		body_html
		body_text
		comments
		commit_id
		commit_url
		committer
		created_at
		dismissed_review
		event
		html_url
		id
		intent
		issue_type
		issue_url
		label
		lock_reason
		message
		milestone
		minimized
		node_id
		parent_issue
		parents
		performed_via_github_app
		pin
		prev_issue_type
		project_card
		pull_request_url
		reactions
		rename
		requested_reviewer
		requested_team
		review_requester
		sha
		source
		state
		state_reason
		sub_issue
		submitted_at
		tree
		updated_at
		url
		user
		verification
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Issue::TimelineEvent - an entry in an issue's timeline

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<timeline-issue-events>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * _links

An object.

=item * actor

A L<Ghojo::Type::User>. A GitHub user.

=item * assignee

A L<Ghojo::Type::User>. A GitHub user.

=item * author

An object. Identifying information for the git-user.

=item * author_association

One of C<COLLABORATOR>, C<CONTRIBUTOR>, C<FIRST_TIMER>, C<FIRST_TIME_CONTRIBUTOR>, C<MANNEQUIN>, C<MEMBER>, C<NONE>, C<OWNER>. How the author is associated with the repository.

=item * blocked_by

An object. A minimal reference to an issue linked from a timeline event (e.g.

=item * blocking

An object. A minimal reference to an issue linked from a timeline event (e.g.

=item * body

A string. Contents of the issue comment.

=item * body_html

A string.

=item * body_text

A string.

=item * comments

A list of L<Ghojo::Type::Repository::PullRequest::ReviewComment>.

=item * commit_id

A string.

=item * commit_url

A string.

=item * committer

An object. Identifying information for the git-user.

=item * created_at

A string.

=item * dismissed_review

An object.

=item * event

A string.

=item * html_url

A URL.

=item * id

An integer.

=item * intent

An object. The intent behind an agent's action on an issue, including the rationale and confidence.

=item * issue_type

An object. The type of issue.

=item * issue_url

A URL.

=item * label

An object.

=item * lock_reason

A string.

=item * message

A string. Message describing the purpose of the commit.

=item * milestone

An object.

=item * minimized

An object. Details about why an issue comment was minimized.

=item * node_id

A string.

=item * parent_issue

An object. A minimal reference to an issue linked from a timeline event (e.g.

=item * parents

A list of object.

=item * performed_via_github_app

A L<Ghojo::Type::App>. GitHub apps are a new way to extend GitHub.

=item * pin

An object. Context around who pinned an issue comment and when it was pinned.

=item * prev_issue_type

An object. The type of issue.

=item * project_card

An object.

=item * pull_request_url

A URL.

=item * reactions

A L<Ghojo::Type::ReactionRollup>.

=item * rename

An object.

=item * requested_reviewer

A L<Ghojo::Type::User>. A GitHub user.

=item * requested_team

A L<Ghojo::Type::Organization::Team>. Groups of organization members that gives permissions on specified repositories.

=item * review_requester

A L<Ghojo::Type::User>. A GitHub user.

=item * sha

A string. SHA for the commit.

=item * source

An object.

=item * state

A string.

=item * state_reason

A string.

=item * sub_issue

An object. A minimal reference to an issue linked from a timeline event (e.g.

=item * submitted_at

A timestamp.

=item * tree

An object.

=item * updated_at

A timestamp.

=item * url

A string.

=item * user

A L<Ghojo::Type::User>. A GitHub user.

=item * verification

An object.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::App>

=item * L<Ghojo::Type::Organization::Team>

=item * L<Ghojo::Type::ReactionRollup>

=item * L<Ghojo::Type::Repository>

=item * L<Ghojo::Type::Repository::Commit::Comment>

=item * L<Ghojo::Type::Repository::Issue>

=item * L<Ghojo::Type::Repository::PullRequest::ReviewComment>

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
