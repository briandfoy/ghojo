package Ghojo::Type::Repository::PullRequest;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Ghojo::Type::Organization::Team;
use Ghojo::Type::Repository;
use Ghojo::Type::Repository::Label;
use Ghojo::Type::Repository::Milestone;
use Ghojo::Type::User;

sub _user_fields ( $class ) { qw(user assignee merged_by) }

sub _datetime_fields ( $class ) { qw(created_at updated_at closed_at merged_at) }

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	foreach my $field ( qw(assignees requested_reviewers) ) {
		$data{$field} = [ map { Ghojo::Type::User->new( $_ ) } $data{$field}->@* ]
			if defined $data{$field};
		}

	$data{labels} = [ map { Ghojo::Type::Repository::Label->new( $_ ) } $data{labels}->@* ]
		if defined $data{labels};

	$data{requested_teams} = [ map { Ghojo::Type::Organization::Team->new( $_ ) } $data{requested_teams}->@* ]
		if defined $data{requested_teams};

	$data{milestone} = Ghojo::Type::Repository::Milestone->new( $data{milestone} )
		if defined $data{milestone};

	foreach my $field ( qw(head base) ) {
		next unless defined $data{$field};
		my %end = $data{$field}->%*;
		$end{repo} = Ghojo::Type::Repository->new( $end{repo} ) if defined $end{repo};
		$end{user} = Ghojo::Type::User->new( $end{user} )       if defined $end{user};
		$data{$field} = \%end;
		}

	$class->SUPER::new( \%data );
	}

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

	use Ghojo::Type::Repository::PullRequest;

	my $pull = Ghojo::Type::Repository::PullRequest->new( {
		number => 1347,
		title  => 'Amazing new feature',
		state  => 'open',
		head   => { ref => 'new-topic', sha => '6dcb09b5b57875f334f61aebed695e2e4193db5e' },
		base   => { ref => 'master',    sha => '6dcb09b5b57875f334f61aebed695e2e4193db5e' },
		} );

	say $pull->number;         # 1347
	say $pull->head->{ref};    # new-topic

=head1 DESCRIPTION

This represents a pull request, a proposal to merge the commits on one
branch, the head, into another branch, the base. People discuss and
review the changes in the pull request, and push more commits to the
head branch, until someone merges or closes it.

Pull requests come from the C</repos/{owner}/{repo}/pulls> endpoints,
which list, create, get, and update them, and from the review request
endpoints under C</repos/{owner}/{repo}/pulls/{pull_number}>. Other
records hold a short pull request, such as each of a workflow run's
C<pull_requests>.

GitHub sends a pull request in three shapes, and this type holds any of
them:

=over 4

=item * Full

Getting, creating, or updating one pull request sends every field.

=item * Simple

Listing pull requests, and requesting or removing reviewers, sends
everything except C<additions>, C<changed_files>, C<comments>,
C<commits>, C<deletions>, C<maintainer_can_modify>, C<mergeable>,
C<mergeable_state>, C<merged>, C<merged_by>, C<rebaseable>, and
C<review_comments>.

=item * Minimal

Records such as a workflow run hold only C<id>, C<number>, C<url>,
C<head>, and C<base>. Their C<head> and C<base> have only C<ref>,
C<sha>, and a short C<repo> with its C<id>, C<url>, and C<name>.

=back

It comes from these API schemas:

=over 4

=item * C<pull-request>

=item * C<pull-request-simple>

=item * C<pull-request-minimal>

=back

=over 4

=item * new( HASH_REF )

Create a new pull request from HASH_REF, a pull request in any of the
shapes GitHub sends. It warns about each key that is not a pull request
field and leaves it out.

The fields that hold other things come back as their types: C<user>,
C<assignee>, and C<merged_by> are L<Ghojo::Type::User> objects, and so
is each of C<assignees> and C<requested_reviewers>. Each of C<labels> is
a L<Ghojo::Type::Repository::Label>, each of C<requested_teams> is a
L<Ghojo::Type::Organization::Team>, and C<milestone> is a
L<Ghojo::Type::Repository::Milestone>. In C<head> and C<base>, C<repo>
is a L<Ghojo::Type::Repository> and C<user> is a L<Ghojo::Type::User>.
The timestamps are L<Ghojo::Type::Value::DateTime> objects. A field
that is C<undef> stays C<undef>. HASH_REF itself is not changed.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * _links

An object of links to related resources, each an object with an
C<href>: C<comments>, C<commits>, C<statuses>, C<html>, C<issue>,
C<review_comments>, C<review_comment>, and C<self>. Not in the minimal
shape.

=item * active_lock_reason

A string. Why the conversation is locked, such as C<too heated>, or
C<undef> if it is not locked. Not in the minimal shape.

=item * additions

An integer. The number of lines the pull request adds. Only in the full
shape.

=item * assignee

A L<Ghojo::Type::User>. The user assigned to the pull request, or
C<undef> if there is none. Only in the simple shape.

=item * assignees

A list of L<Ghojo::Type::User>. The users assigned to the pull request.
Not in the minimal shape.

=item * author_association

A string. How the author is associated with the repository: one of
C<COLLABORATOR>, C<CONTRIBUTOR>, C<FIRST_TIMER>,
C<FIRST_TIME_CONTRIBUTOR>, C<MANNEQUIN>, C<MEMBER>, C<NONE>, or
C<OWNER>. Not in the minimal shape.

=item * auto_merge

An object, the auto-merge setting: who enabled it (C<enabled_by>, a
user as GitHub sent it), the C<merge_method> (C<merge>, C<squash>, or
C<rebase>), and the C<commit_title> and C<commit_message> to use. It is
C<undef> if auto-merge is off. Not in the minimal shape.

=item * base

An object, the branch the pull request merges into: its C<label>
(such as C<octocat:master>), C<ref>, and C<sha>, the C<repo> as a
L<Ghojo::Type::Repository>, and its owner, C<user>, as a
L<Ghojo::Type::User>.

=item * body

A string. The description of the pull request, or C<undef> if it has
none. Not in the minimal shape.

=item * changed_files

An integer. The number of files the pull request changes. Only in the
full shape.

=item * closed_at

A L<Ghojo::Type::Value::DateTime>. When the pull request was closed, or
C<undef> if it is open. Not in the minimal shape.

=item * comments

An integer. The number of comments on the pull request's conversation.
Only in the full shape.

=item * comments_url

A URL. The API URL for the comments on the pull request's conversation.
Not in the minimal shape.

=item * commits

An integer. The number of commits in the pull request. Only in the full
shape.

=item * commits_url

A URL. The API URL for the pull request's commits. Not in the minimal
shape.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the pull request was opened.
Not in the minimal shape.

=item * deletions

An integer. The number of lines the pull request removes. Only in the
full shape.

=item * diff_url

A URL. The web URL for the pull request's diff. Not in the minimal
shape.

=item * draft

A boolean. Whether the pull request is a draft. Not in the minimal
shape.

=item * head

An object, the branch with the changes: its C<label> (such as
C<octocat:new-topic>), C<ref>, and C<sha>, the C<repo> as a
L<Ghojo::Type::Repository>, and its owner, C<user>, as a
L<Ghojo::Type::User>. The C<repo> is C<undef> if the head repository
was deleted.

=item * html_url

A URL. The web page for the pull request. Not in the minimal shape.

=item * id

An integer. GitHub's unique identifier for the pull request.

=item * issue_url

A URL. The API URL for the issue that goes with the pull request. Not
in the minimal shape.

=item * labels

A list of L<Ghojo::Type::Repository::Label>. The labels on the pull
request. Not in the minimal shape.

=item * locked

A boolean. Whether the conversation is locked. Not in the minimal
shape.

=item * maintainer_can_modify

A boolean. Whether the base repository's maintainers can push to the
head branch. Only in the full shape.

=item * merge_commit_sha

A string. Before the merge, the SHA of the test merge commit GitHub
made, if any. After the merge, the SHA of the merge commit, the squashed
commit, or the commit the base branch was rebased to, depending on how
it was merged. Not in the minimal shape.

=item * mergeable

A boolean. Whether GitHub can merge the pull request, or C<undef> while
GitHub is still working that out. Only in the full shape.

=item * mergeable_state

A string. GitHub's word for whether the pull request can merge, such as
C<clean>, C<dirty>, C<blocked>, or C<unknown>. Only in the full shape.

=item * merged

A boolean. Whether the pull request has been merged. Only in the full
shape.

=item * merged_at

A L<Ghojo::Type::Value::DateTime>. When the pull request was merged, or
C<undef> if it has not been merged. Not in the minimal shape.

=item * merged_by

A L<Ghojo::Type::User>. The user who merged the pull request, or
C<undef> if it has not been merged. Only in the full shape.

=item * milestone

A L<Ghojo::Type::Repository::Milestone>. The milestone the pull request
belongs to, or C<undef> if it has none. Not in the minimal shape.

=item * node_id

A string. GitHub's GraphQL identifier for the pull request. Not in the
minimal shape.

=item * number

An integer. The pull request's number in its repository. Pull requests
and issues share one sequence of numbers.

=item * patch_url

A URL. The web URL for the pull request's patch. Not in the minimal
shape.

=item * rebaseable

A boolean. Whether GitHub can rebase and merge the pull request, or
C<undef> while GitHub is still working that out. Only in the full
shape.

=item * requested_reviewers

A list of L<Ghojo::Type::User>. The users asked to review the pull
request who haven't reviewed it yet. Not in the minimal shape.

=item * requested_teams

A list of L<Ghojo::Type::Organization::Team>. The teams asked to review
the pull request. Not in the minimal shape.

=item * review_comment_url

A string. A URL template for one review comment, with a C<{/number}>
placeholder. Not in the minimal shape.

=item * review_comments

An integer. The number of review comments on the pull request's diff.
Only in the full shape.

=item * review_comments_url

A URL. The API URL for the review comments on the pull request. Not in
the minimal shape.

=item * stack

An object, the stack of pull requests this one belongs to: the stack's
C<base> (with its C<ref> and C<sha>), C<size>, C<id>, and C<number>, and
this pull request's C<position> in it, where 1 is the bottom. It is
C<undef> if the pull request is not in a stack. Not in the minimal
shape.

=item * state

A string. C<open> or C<closed>. A merged pull request is C<closed>. Not
in the minimal shape.

=item * statuses_url

A URL. The API URL for the commit statuses of the head commit. Not in
the minimal shape.

=item * title

A string. The title of the pull request. Not in the minimal shape.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the pull request last changed.
Not in the minimal shape.

=item * url

A URL. The API URL for the pull request.

=item * user

A L<Ghojo::Type::User>. The user who opened the pull request. Not in
the minimal shape.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Organization::Team>

=item * L<Ghojo::Type::Repository>

=item * L<Ghojo::Type::Repository::Label>

=item * L<Ghojo::Type::Repository::Milestone>

=item * L<Ghojo::Type::User>

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * About pull requests

L<https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/about-pull-requests>

=item * The REST endpoints for pull requests

L<https://docs.github.com/en/rest/pulls/pulls?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<pull-request>, C<pull-request-simple>, and C<pull-request-minimal> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
