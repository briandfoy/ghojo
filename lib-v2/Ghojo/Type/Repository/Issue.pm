package Ghojo::Type::Repository::Issue;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		active_lock_reason
		assignee
		assignees
		author_association
		body
		body_html
		body_text
		closed_at
		closed_by
		comments
		comments_url
		created_at
		draft
		events_url
		html_url
		id
		issue_dependencies_summary
		issue_field_values
		labels
		labels_url
		locked
		milestone
		node_id
		number
		parent_issue_url
		performed_via_github_app
		pinned_comment
		pull_request
		reactions
		repository
		repository_url
		state
		state_reason
		status
		sub_issues_summary
		timeline_url
		title
		type
		updated_at
		url
		user
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Issue - an issue

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<issue>

=item * C<nullable-issue>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * active_lock_reason

A string.

=item * assignee

A L<Ghojo::Type::User>. A GitHub user.

=item * assignees

A list of L<Ghojo::Type::User>.

=item * author_association

One of C<COLLABORATOR>, C<CONTRIBUTOR>, C<FIRST_TIMER>, C<FIRST_TIME_CONTRIBUTOR>, C<MANNEQUIN>, C<MEMBER>, C<NONE>, C<OWNER>. How the author is associated with the repository.

=item * body

A string. Contents of the issue.

=item * body_html

A string.

=item * body_text

A string.

=item * closed_at

A timestamp.

=item * closed_by

A L<Ghojo::Type::User>. A GitHub user.

=item * comments

An integer.

=item * comments_url

A URL.

=item * created_at

A timestamp.

=item * draft

A boolean.

=item * events_url

A URL.

=item * html_url

A URL.

=item * id

An integer.

=item * issue_dependencies_summary

An object.

=item * issue_field_values

A list of object.

=item * labels

A list of string or an object. Labels to associate with this issue; pass one or more label names to replace the set of labels on this issue; send an empty array to clear all labels from the issue; note that the labels are silently dropped for users without push access to the repository.

=item * labels_url

A string.

=item * locked

A boolean.

=item * milestone

A L<Ghojo::Type::Repository::Milestone>. A collection of related issues and pull requests.

=item * node_id

A string.

=item * number

An integer. Number uniquely identifying the issue within its repository.

=item * parent_issue_url

A URL. URL to get the parent issue of this issue, if it is a sub-issue.

=item * performed_via_github_app

A L<Ghojo::Type::App>. GitHub apps are a new way to extend GitHub.

=item * pinned_comment

A L<Ghojo::Type::Repository::Issue::Comment>. Comments provide a way for people to collaborate on an issue.

=item * pull_request

An object.

=item * reactions

A L<Ghojo::Type::ReactionRollup>.

=item * repository

A L<Ghojo::Type::Repository>. A repository on GitHub.

=item * repository_url

A URL.

=item * state

A string. State of the issue; either 'open' or 'closed'.

=item * state_reason

One of C<completed>, C<reopened>, C<not_planned>, C<duplicate>. The reason for the current state.

=item * status

An object. The status of the issue, or C<null> if it has none.

=item * sub_issues_summary

An object.

=item * timeline_url

A URL.

=item * title

A string. Title of the issue.

=item * type

A L<Ghojo::Type::Organization::IssueType>. The type assigned to the issue.

=item * updated_at

A timestamp.

=item * url

A URL. URL for the issue.

=item * user

A L<Ghojo::Type::User>. A GitHub user.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::App>

=item * L<Ghojo::Type::Organization::IssueType>

=item * L<Ghojo::Type::ReactionRollup>

=item * L<Ghojo::Type::Repository>

=item * L<Ghojo::Type::Repository::Issue::Comment>

=item * L<Ghojo::Type::Repository::Milestone>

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
