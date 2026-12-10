package Ghojo::Type::Repository::PullRequest::MergeResult;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		merged
		message
		sha
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::PullRequest::MergeResult - the result of merging a pull request

=head1 SYNOPSIS

	use Ghojo::Type::Repository::PullRequest::MergeResult;

	my $result = Ghojo::Type::Repository::PullRequest::MergeResult->new( {
		sha     => '6dcb09b5b57875f334f61aebed695e2e4193db5e',
		merged  => true,
		message => 'Pull Request successfully merged',
		} );

	say $result->message if $result->merged;  # Pull Request successfully merged

=head1 DESCRIPTION

This represents what GitHub says after it merges a pull request: whether
the merge happened, its message, and the SHA of the commit the base
branch now points to.

It comes from C<PUT /repos/{owner}/{repo}/pulls/{pull_number}/merge>,
which merges a pull request. When GitHub can't merge it, that endpoint
answers with an error instead.

It comes from these API schemas:

=over 4

=item * C<pull-request-merge-result>

=back

=over 4

=item * new( HASH_REF )

Create a new merge result from HASH_REF, a merge result as GitHub sends
it. It warns about each key that is not a merge result field and leaves
it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * merged

A boolean. Whether GitHub merged the pull request.

=item * message

A string. GitHub's message about the merge, such as
C<Pull Request successfully merged>.

=item * sha

A string. The SHA of the commit the merge made: the merge commit, the
squashed commit, or the last rebased commit, depending on the merge
method.

=back

=head1 SEE ALSO

=over 4

=item * About pull request merges

L<https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/about-pull-request-merges>

=item * Merge a pull request

L<https://docs.github.com/en/rest/pulls/pulls?apiVersion=2026-03-10#merge-a-pull-request>

=item * GitHub's OpenAPI description of the REST API, which defines the C<pull-request-merge-result> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
