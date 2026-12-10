package Ghojo::Type::Repository::PullRequest::Review;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		_links
		author_association
		body
		body_html
		body_text
		commit_id
		copilot_code_review_effort
		html_url
		id
		is_copilot_code_review
		node_id
		pull_request_url
		state
		submitted_at
		user
		);
	}

sub _user_fields ( $class ) { qw(user) }

sub _datetime_fields ( $class ) { qw(submitted_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::PullRequest::Review - a review of a pull request

=head1 SYNOPSIS

	use Ghojo::Type::Repository::PullRequest::Review;

	my $review = Ghojo::Type::Repository::PullRequest::Review->new( {
		id    => 80,
		state => 'APPROVED',
		body  => 'This looks great.',
		} );

	say $review->state;  # APPROVED
	say $review->body;   # This looks great.

=head1 DESCRIPTION

This represents a review of a pull request. A reviewer reads the pull
request's changes, can leave review comments on lines of the diff, and
then submits the review with a verdict: approve, request changes, or
just comment. Until it is submitted, a review is pending and only its
author sees it. A submitted review can later be dismissed.

Reviews come from the C</repos/{owner}/{repo}/pulls/{pull_number}/reviews>
endpoints, which list, create, get, update, submit, dismiss, and delete
a pull request's reviews.

It comes from these API schemas:

=over 4

=item * C<pull-request-review>

=back

=over 4

=item * new( HASH_REF )

Create a new review from HASH_REF, a review as GitHub sends it. It
warns about each key that is not a review field and leaves it out.
C<user> comes back as a L<Ghojo::Type::User> and C<submitted_at> as a
L<Ghojo::Type::Value::DateTime>. A field that is C<undef> stays
C<undef>. HASH_REF itself is not changed.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * _links

An object of links, each an object with an C<href>: C<html>, the web
page for the review, and C<pull_request>, the API URL for its pull
request.

=item * author_association

A string. How the reviewer is associated with the repository: one of
C<COLLABORATOR>, C<CONTRIBUTOR>, C<FIRST_TIMER>,
C<FIRST_TIME_CONTRIBUTOR>, C<MANNEQUIN>, C<MEMBER>, C<NONE>, or
C<OWNER>.

=item * body

A string. The text of the review, which may be empty.

=item * body_html

A string. The body rendered as HTML. GitHub sends it only when the
request asks for the HTML or full media type.

=item * body_text

A string. The body as plain text. GitHub sends it only when the request
asks for the text or full media type.

=item * commit_id

A string. The SHA of the commit the review looked at, or C<undef> if
that commit no longer exists in the repository.

=item * copilot_code_review_effort

A string. For a Copilot code review, the effort level Copilot used, or
C<undef> if GitHub doesn't know it.

=item * html_url

A URL. The web page for the review.

=item * id

An integer. GitHub's unique identifier for the review.

=item * is_copilot_code_review

A boolean. Whether Copilot code review wrote the review.

=item * node_id

A string. GitHub's GraphQL identifier for the review.

=item * pull_request_url

A URL. The API URL for the pull request the review is on.

=item * state

A string. Where the review stands: C<PENDING> until it is submitted,
then C<APPROVED>, C<CHANGES_REQUESTED>, or C<COMMENTED>, or
C<DISMISSED> after someone dismisses it.

=item * submitted_at

A L<Ghojo::Type::Value::DateTime>. When the review was submitted. A
pending review doesn't have one.

=item * user

A L<Ghojo::Type::User>. The reviewer, or C<undef> if the account no
longer exists.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::User>

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * About pull request reviews

L<https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/reviewing-changes-in-pull-requests/about-pull-request-reviews>

=item * The REST endpoints for pull request reviews

L<https://docs.github.com/en/rest/pulls/reviews?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<pull-request-review> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
