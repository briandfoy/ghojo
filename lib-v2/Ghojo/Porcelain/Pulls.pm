package Ghojo::Porcelain::Pulls;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Pulls' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Pulls - the friendly layer for pull requests

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for pull requests: the work that
takes several of the operations in L<Ghojo::Plumbing::Pulls>. L<Ghojo>
loads it. It gives Ghojo a method for each operation in
L<Ghojo::Plumbing::Pulls>, and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<pulls_get_p>. The twin takes the same arguments and returns a
L<Mojo::Promise> that resolves to the same result. Every method returns
a result; see L<Ghojo::Engine> for the errors a result can have.

=head2 Methods

=over 4

=item * pulls_create( owner => OWNER, repo => REPO, head => BRANCH, base => BRANCH [, title => TITLE, ... ] )

Open a pull request to merge the C<head> branch into the C<base>
branch, and get it as a L<Ghojo::Type::Repository::PullRequest>. It
can also take C<title>, C<head_repo>, C<body>,
C<maintainer_can_modify>, C<draft>, and C<issue>.

=item * pulls_create_reply_for_review_comment( owner => OWNER, repo => REPO, pull_number => NUMBER, comment_id => ID, body => TEXT )

Reply to a review comment, and get the reply as a
L<Ghojo::Type::Repository::PullRequest::ReviewComment>.

=item * pulls_create_review( owner => OWNER, repo => REPO, pull_number => NUMBER [, commit_id => SHA, body => TEXT, event => EVENT, comments => ARRAY_REF ] )

Start or submit a review of the pull request, and get it as a
L<Ghojo::Type::Repository::PullRequest::Review>.

=item * pulls_create_review_comment( owner => OWNER, repo => REPO, pull_number => NUMBER, body => TEXT, commit_id => SHA, path => PATH [, line => LINE, ... ] )

Comment on the pull request's diff, and get the comment as a
L<Ghojo::Type::Repository::PullRequest::ReviewComment>. It can also
take C<position>, C<side>, C<line>, C<start_line>, C<start_side>,
C<in_reply_to>, and C<subject_type>.

=item * pulls_delete_pending_review( owner => OWNER, repo => REPO, pull_number => NUMBER, review_id => ID )

Delete a review that hasn't been submitted, and get it as a
L<Ghojo::Type::Repository::PullRequest::Review>.

=item * pulls_dismiss_review( owner => OWNER, repo => REPO, pull_number => NUMBER, review_id => ID, message => TEXT [, event => EVENT ] )

Dismiss a review, and get it as a
L<Ghojo::Type::Repository::PullRequest::Review>.

=item * pulls_get( owner => OWNER, repo => REPO, pull_number => NUMBER )

Get the pull request, as a L<Ghojo::Type::Repository::PullRequest>.

=item * pulls_get_review( owner => OWNER, repo => REPO, pull_number => NUMBER, review_id => ID )

Get a review of the pull request, as a
L<Ghojo::Type::Repository::PullRequest::Review>.

=item * pulls_get_review_comment( owner => OWNER, repo => REPO, comment_id => ID )

Get a review comment, as a
L<Ghojo::Type::Repository::PullRequest::ReviewComment>.

=item * pulls_list( owner => OWNER, repo => REPO [, state => STATE, head => BRANCH, base => BRANCH, sort => SORT, direction => DIRECTION, per_page => COUNT, page => PAGE ] )

Get the repository's pull requests, as a list of
L<Ghojo::Type::Repository::PullRequest> objects.

=item * pulls_list_comments_for_review( owner => OWNER, repo => REPO, pull_number => NUMBER, review_id => ID [, per_page => COUNT, page => PAGE ] )

Get a review's comments, as a list of
L<Ghojo::Type::Repository::PullRequest::ReviewComment> objects.

=item * pulls_list_commits( owner => OWNER, repo => REPO, pull_number => NUMBER [, per_page => COUNT, page => PAGE ] )

Get the pull request's commits, as a list of
L<Ghojo::Type::Repository::Commit> objects.

=item * pulls_list_files( owner => OWNER, repo => REPO, pull_number => NUMBER [, per_page => COUNT, page => PAGE ] )

Get the files the pull request changes, as a list of
L<Ghojo::Type::Repository::Commit::File> objects.

=item * pulls_list_review_comments( owner => OWNER, repo => REPO, pull_number => NUMBER [, sort => SORT, direction => DIRECTION, since => TIMESTAMP, per_page => COUNT, page => PAGE ] )

Get the pull request's review comments, as a list of
L<Ghojo::Type::Repository::PullRequest::ReviewComment> objects.

=item * pulls_list_review_comments_for_repo( owner => OWNER, repo => REPO [, sort => SORT, direction => DIRECTION, since => TIMESTAMP, per_page => COUNT, page => PAGE ] )

Get the review comments on all of the repository's pull requests, as a
list of L<Ghojo::Type::Repository::PullRequest::ReviewComment> objects.

=item * pulls_list_reviews( owner => OWNER, repo => REPO, pull_number => NUMBER [, per_page => COUNT, page => PAGE ] )

Get the pull request's reviews, as a list of
L<Ghojo::Type::Repository::PullRequest::Review> objects.

=item * pulls_merge( owner => OWNER, repo => REPO, pull_number => NUMBER [, commit_title => TITLE, commit_message => TEXT, sha => SHA, merge_method => METHOD ] )

Merge the pull request, and get the outcome as a
L<Ghojo::Type::Repository::PullRequest::MergeResult>.

=item * pulls_merge_async( owner => OWNER, repo => REPO, pull_number => NUMBER [, commit_title => TITLE, commit_message => TEXT, sha => SHA, merge_method => METHOD, merge_action => ACTION, bypass_rules => BOOLEAN ] )

Merge the pull request in the background or through a merge queue,
and get the outcome as a
L<Ghojo::Type::Repository::PullRequest::MergeAsyncResult>. A
C<pending> result means the merge happens later.

=item * pulls_remove_requested_reviewers( owner => OWNER, repo => REPO, pull_number => NUMBER, reviewers => ARRAY_REF [, team_reviewers => ARRAY_REF ] )

Take back the review requests for the users in C<reviewers> and the
teams in C<team_reviewers>, and get the pull request as a
L<Ghojo::Type::Repository::PullRequest>.

=item * pulls_request_copilot_code_review( owner => OWNER, repo => REPO, pull_number => NUMBER [, review_effort => EFFORT ] )

Ask Copilot to review a pull request, and get the pending request as a
L<Ghojo::Type::Repository::PullRequest::CopilotCodeReviewRequest>. The
review itself happens later.

=item * pulls_request_reviewers( owner => OWNER, repo => REPO, pull_number => NUMBER [, reviewers => ARRAY_REF, team_reviewers => ARRAY_REF ] )

Ask the users in C<reviewers> and the teams in C<team_reviewers> to
review the pull request, and get it as a
L<Ghojo::Type::Repository::PullRequest>.

=item * pulls_rerequest_reviewers( owner => OWNER, repo => REPO, pull_number => NUMBER [, reviewers => ARRAY_REF, team_reviewers => ARRAY_REF ] )

Ask the users in C<reviewers> and the teams in C<team_reviewers> to
review the pull request again, and get it as a
L<Ghojo::Type::Repository::PullRequest>.

=item * pulls_submit_review( owner => OWNER, repo => REPO, pull_number => NUMBER, review_id => ID, event => EVENT [, body => TEXT ] )

Submit a pending review with EVENT, and get it as a
L<Ghojo::Type::Repository::PullRequest::Review>.

=item * pulls_update( owner => OWNER, repo => REPO, pull_number => NUMBER, title => TITLE, state => STATE, ... )

Update any of the pull request's C<title>, C<body>, C<state>, C<base>,
and C<maintainer_can_modify>, and get the updated
L<Ghojo::Type::Repository::PullRequest>.

=item * pulls_update_branch( owner => OWNER, repo => REPO, pull_number => NUMBER [, expected_head_sha => SHA ] )

Bring a pull request's branch up to date with its base branch, and get
GitHub's answer as a
L<Ghojo::Type::Repository::PullRequest::UpdateBranchResult>. The
branch is updated later.

=item * pulls_update_review( owner => OWNER, repo => REPO, pull_number => NUMBER, review_id => ID, body => TEXT )

Replace a review's text, and get the review as a
L<Ghojo::Type::Repository::PullRequest::Review>.

=item * pulls_update_review_comment( owner => OWNER, repo => REPO, comment_id => ID, body => TEXT )

Replace a review comment's text, and get the comment as a
L<Ghojo::Type::Repository::PullRequest::ReviewComment>.

=back

Each of these answers with only a status.
This response returns no message body.

=over 4

=item * pulls_delete_review_comment( owner => OWNER, repo => REPO, comment_id => ID )

Delete a review comment.

=back

Each of these answers yes or no with only a status.
This response returns no message body. A success holds true for yes
and false for no.

=over 4

=item * pulls_check_if_merged( owner => OWNER, repo => REPO, pull_number => NUMBER )

Whether the pull request has been merged. A pull request that doesn't
exist, or that the token can't see, also reads as no.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * pulls_get_merge_async_result( owner => OWNER, repo => REPO, pull_number => NUMBER, uuid => UUID )

Get the result of an asynchronous merge.

=item * pulls_list_requested_reviewers( owner => OWNER, repo => REPO, pull_number => NUMBER )

List the users and teams asked to review a pull request.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Pulls>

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
