package Ghojo::Type::Repository::PullRequest::UpdateBranchResult;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		message
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::PullRequest::UpdateBranchResult - the result of updating a pull request branch

=head1 SYNOPSIS

	use Ghojo::Type::Repository::PullRequest::UpdateBranchResult;

	my $result = Ghojo::Type::Repository::PullRequest::UpdateBranchResult->new( {
		message => 'Updating pull request branch.',
		url     => 'https://github.com/repos/octocat/Hello-World/pulls/53',
		} );

	say $result->message;  # Updating pull request branch.

=head1 DESCRIPTION

This represents what GitHub says after it accepts a request to update a
pull request branch: a message, and the URL of the pull request.
GitHub merges the base branch into the pull request branch later, so
this says only that the update has started, not that it is done.

It comes from
C<PUT /repos/{owner}/{repo}/pulls/{pull_number}/update-branch>, which
updates a pull request branch. When GitHub can't update it, such as
when the branch's head is not C<expected_head_sha>, that endpoint
answers with an error instead.

It comes from these API schemas:

=over 4

=item * inline response of C<pulls/update-branch>

=back

=over 4

=item * new( HASH_REF )

Create a new update branch result from HASH_REF, an update branch
result as GitHub sends it. It warns about each key that is not an
update branch result field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * message

A string. GitHub's message about the update, such as
C<Updating pull request branch.>

=item * url

A URL. The pull request whose branch GitHub is updating, such as
C<https://github.com/repos/octocat/Hello-World/pulls/53>.

=back

=head1 SEE ALSO

=over 4

=item * Keeping your pull request in sync with the base branch

L<https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/keeping-your-pull-request-in-sync-with-the-base-branch>

=item * Update a pull request branch

L<https://docs.github.com/en/rest/pulls/pulls?apiVersion=2026-03-10#update-a-pull-request-branch>

=item * GitHub's OpenAPI description of the REST API, which defines the C<pulls/update-branch> response in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
