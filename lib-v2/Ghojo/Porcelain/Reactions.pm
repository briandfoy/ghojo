package Ghojo::Porcelain::Reactions;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Reactions' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Reactions - the friendly layer for reactions

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for the emoji reactions on
commit comments, issues, issue comments, pull request review comments,
and releases: the work that takes several of the operations in
L<Ghojo::Plumbing::Reactions>. L<Ghojo> loads it. It gives Ghojo a
method for each operation in L<Ghojo::Plumbing::Reactions>, and has no
other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<reactions_list_for_issue_p>. The twin takes the same arguments
and returns a L<Mojo::Promise> that resolves to the same result. Every
method returns a result; see L<Ghojo::Engine> for the errors a result
can have.

=head2 Methods

Each of these adds a reaction and gets it as a
L<Ghojo::Type::Reaction>. If the token user had already added that
reaction, GitHub answers 200 instead of 201 and the result has the
existing reaction.

=over 4

=item * reactions_create_for_commit_comment( owner => OWNER, repo => REPO, comment_id => ID, content => REACTION )

Add a reaction to a commit comment.

=item * reactions_create_for_issue( owner => OWNER, repo => REPO, issue_number => NUMBER, content => REACTION )

Add a reaction to an issue.

=item * reactions_create_for_issue_comment( owner => OWNER, repo => REPO, comment_id => ID, content => REACTION )

Add a reaction to an issue comment.

=item * reactions_create_for_pull_request_review_comment( owner => OWNER, repo => REPO, comment_id => ID, content => REACTION )

Add a reaction to a pull request review comment.

=item * reactions_create_for_release( owner => OWNER, repo => REPO, release_id => ID, content => REACTION )

Add a reaction to a release. A release takes only C<+1>, C<laugh>,
C<heart>, C<hooray>, C<rocket> and C<eyes>.

=back

Each of these deletes a reaction. This response returns no message
body.

=over 4

=item * reactions_delete_for_commit_comment( owner => OWNER, repo => REPO, comment_id => ID, reaction_id => ID )

Delete a reaction from a commit comment.

=item * reactions_delete_for_issue( owner => OWNER, repo => REPO, issue_number => NUMBER, reaction_id => ID )

Delete a reaction from an issue.

=item * reactions_delete_for_issue_comment( owner => OWNER, repo => REPO, comment_id => ID, reaction_id => ID )

Delete a reaction from an issue comment.

=item * reactions_delete_for_pull_request_comment( owner => OWNER, repo => REPO, comment_id => ID, reaction_id => ID )

Delete a reaction from a pull request review comment.

=item * reactions_delete_for_release( owner => OWNER, repo => REPO, release_id => ID, reaction_id => ID )

Delete a reaction from a release.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * reactions_list_for_commit_comment( owner => OWNER, repo => REPO, comment_id => ID [, content => REACTION, per_page => N, page => N ] )

List the reactions to a commit comment.

=item * reactions_list_for_issue( owner => OWNER, repo => REPO, issue_number => NUMBER [, content => REACTION, per_page => N, page => N ] )

List the reactions to an issue.

=item * reactions_list_for_issue_comment( owner => OWNER, repo => REPO, comment_id => ID [, content => REACTION, per_page => N, page => N ] )

List the reactions to an issue comment.

=item * reactions_list_for_pull_request_review_comment( owner => OWNER, repo => REPO, comment_id => ID [, content => REACTION, per_page => N, page => N ] )

List the reactions to a pull request review comment.

=item * reactions_list_for_release( owner => OWNER, repo => REPO, release_id => ID [, content => REACTION, per_page => N, page => N ] )

List the reactions to a release.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Reactions>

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
