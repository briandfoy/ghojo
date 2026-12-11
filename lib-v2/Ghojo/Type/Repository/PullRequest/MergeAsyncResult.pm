package Ghojo::Type::Repository::PullRequest::MergeAsyncResult;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		details
		status
		);
	}

sub _required ( $class ) {
	qw(
		details
		status
		);
	}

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

Ghojo::Type::Repository::PullRequest::MergeAsyncResult - the state of an asynchronous pull request merge

=head1 SYNOPSIS

	use Ghojo::Type::Repository::PullRequest::MergeAsyncResult;

	my $result = Ghojo::Type::Repository::PullRequest::MergeAsyncResult->new( {
		status  => 'pending',
		details => {
			message           => 'Merge request enqueued.',
			uuid              => '630b9d5e-3f2a-4f7e-8b0c-2d5f9a8c1e42',
			merge_method      => 'squash',
			merge_action      => 'direct_merge',
			expected_head_sha => '6358cd125586d9def8c3e5943f23506202da81cc',
			},
		} );

	say $result->status;            # pending
	say $result->details->{uuid};   # 630b9d5e-3f2a-4f7e-8b0c-2d5f9a8c1e42

=head1 DESCRIPTION

This represents where an asynchronous merge of a pull request stands:
still pending, merged, added to a merge queue, or failed.

Asking GitHub to merge a pull request asynchronously with
C<PUT /repos/{owner}/{repo}/pulls/{pull_number}/merge-async> returns
one of these. A pending result has the C<uuid> of the merge request.
Give that C<uuid> to
C<GET /repos/{owner}/{repo}/pulls/{pull_number}/merge-async/{uuid}>
to get the merge's latest result, another one of these. GitHub keeps
the result for 24 hours after it last changes.

An C<enqueued> result means the pull request went into a merge queue,
not that it merged, and it does not change when the queue later merges
the pull request.

It comes from these API schemas:

=over 4

=item * C<pull-request-merge-async-result>

=back

=over 4

=item * new( HASH_REF )

Create a new asynchronous merge result from HASH_REF, the result as
GitHub sends it. It warns about each key that is not an asynchronous
merge result field and leaves it out. If HASH_REF does not have
C<status> or C<details>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * details

A hash reference. More about the merge, with keys that depend on
C<status>. Every one has C<message>, a string such as
C<Pull request is already merged.>, and:

=over 4

=item * C<pending>

C<uuid>, the ID of the merge request; C<merge_method> (C<default>,
C<merge>, C<squash> or C<rebase>); C<merge_action> (C<default>,
C<merge_queue> or C<direct_merge>); C<expected_head_sha>, the SHA the
pull request's head must still have for the merge to go ahead; and
possibly C<bypass_rules>, a boolean that says whether the merge will
skip the repository rules the token user may bypass.

=item * C<merged>

C<sha>, the SHA of the merge commit.

=item * C<enqueued> and C<failed>

Only C<message>. For a failure, it says why.

=back

=item * status

A string. Where the merge stands: C<pending>, C<merged>, C<enqueued>
or C<failed>.

=back

=head1 SEE ALSO

=over 4

=item * Merge a pull request asynchronously

L<https://docs.github.com/en/rest/pulls/pulls?apiVersion=2026-03-10#merge-a-pull-request-asynchronously>

=item * Get the result of an asynchronous merge

L<https://docs.github.com/en/rest/pulls/pulls?apiVersion=2026-03-10#get-the-result-of-an-asynchronous-merge>

=item * GitHub's OpenAPI description of the REST API, which defines the C<pull-request-merge-async-result> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
