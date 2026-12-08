package Ghojo::Type::Repository::PullRequest;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		_links
		active_lock_reason
		additions
		assignee
		assignees
		author_association
		auto_merge
		base
		body
		changed_files
		closed_at
		comments
		comments_url
		commits
		commits_url
		created_at
		deletions
		diff_url
		draft
		head
		html_url
		id
		issue_url
		labels
		locked
		maintainer_can_modify
		merge_commit_sha
		mergeable
		mergeable_state
		merged
		merged_at
		merged_by
		milestone
		node_id
		number
		patch_url
		rebaseable
		requested_reviewers
		requested_teams
		review_comment_url
		review_comments
		review_comments_url
		stack
		state
		statuses_url
		title
		updated_at
		url
		user
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::PullRequest - a pull request

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<pull-request>

=item * C<pull-request-simple>

=item * C<pull-request-minimal>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * _links

An object. Not in C<pull-request-minimal>.

=item * active_lock_reason

A string. Not in C<pull-request-minimal>.

=item * additions

An integer. Only in C<pull-request>.

=item * assignee

A L<Ghojo::Type::User>. A GitHub user. Not in C<pull-request-minimal>.

=item * assignees

A list of L<Ghojo::Type::User>. Not in C<pull-request-minimal>.

=item * author_association

One of C<COLLABORATOR>, C<CONTRIBUTOR>, C<FIRST_TIMER>, C<FIRST_TIME_CONTRIBUTOR>, C<MANNEQUIN>, C<MEMBER>, C<NONE>, C<OWNER>. How the author is associated with the repository. Not in C<pull-request-minimal>.

=item * auto_merge

An object. The status of auto merging a pull request. Not in C<pull-request-minimal>.

=item * base

An object.

=item * body

A string. Not in C<pull-request-minimal>.

=item * changed_files

An integer. Only in C<pull-request>.

=item * closed_at

A timestamp. Not in C<pull-request-minimal>.

=item * comments

An integer. Only in C<pull-request>.

=item * comments_url

A URL. Not in C<pull-request-minimal>.

=item * commits

An integer. Only in C<pull-request>.

=item * commits_url

A URL. Not in C<pull-request-minimal>.

=item * created_at

A timestamp. Not in C<pull-request-minimal>.

=item * deletions

An integer. Only in C<pull-request>.

=item * diff_url

A URL. Not in C<pull-request-minimal>.

=item * draft

A boolean. Indicates whether or not the pull request is a draft. Not in C<pull-request-minimal>.

=item * head

An object.

=item * html_url

A URL. Not in C<pull-request-minimal>.

=item * id

An integer.

=item * issue_url

A URL. Not in C<pull-request-minimal>.

=item * labels

A list of object. Not in C<pull-request-minimal>.

=item * locked

A boolean. Not in C<pull-request-minimal>.

=item * maintainer_can_modify

A boolean. Indicates whether maintainers can modify the pull request. Only in C<pull-request>.

=item * merge_commit_sha

A string. Not in C<pull-request-minimal>.

=item * mergeable

A boolean. Only in C<pull-request>.

=item * mergeable_state

A string. Only in C<pull-request>.

=item * merged

A boolean. Only in C<pull-request>.

=item * merged_at

A timestamp. Not in C<pull-request-minimal>.

=item * merged_by

A L<Ghojo::Type::User>. A GitHub user. Only in C<pull-request>.

=item * milestone

A L<Ghojo::Type::Repository::Milestone>. A collection of related issues and pull requests. Not in C<pull-request-minimal>.

=item * node_id

A string. Not in C<pull-request-minimal>.

=item * number

An integer. Number uniquely identifying the pull request within its repository.

=item * patch_url

A URL. Not in C<pull-request-minimal>.

=item * rebaseable

A boolean. Only in C<pull-request>.

=item * requested_reviewers

A list of L<Ghojo::Type::User>. Not in C<pull-request-minimal>.

=item * requested_teams

A list of L<Ghojo::Type::Organization::Team>. Not in C<pull-request-minimal>.

=item * review_comment_url

A string. Not in C<pull-request-minimal>.

=item * review_comments

An integer. Only in C<pull-request>.

=item * review_comments_url

A URL. Not in C<pull-request-minimal>.

=item * stack

An object. The stack information associated with a pull request. Not in C<pull-request-minimal>.

=item * state

One of C<open>, C<closed>. State of this Pull Request. Not in C<pull-request-minimal>.

=item * statuses_url

A URL. Not in C<pull-request-minimal>.

=item * title

A string. The title of the pull request. Not in C<pull-request-minimal>.

=item * updated_at

A timestamp. Not in C<pull-request-minimal>.

=item * url

A URL.

=item * user

A L<Ghojo::Type::User>. A GitHub user. Not in C<pull-request-minimal>.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Organization::Team>

=item * L<Ghojo::Type::Repository>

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
