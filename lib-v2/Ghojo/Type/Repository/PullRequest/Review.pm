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

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::PullRequest::Review - a pull request review

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<pull-request-review>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * _links

An object.

=item * author_association

One of C<COLLABORATOR>, C<CONTRIBUTOR>, C<FIRST_TIMER>, C<FIRST_TIME_CONTRIBUTOR>, C<MANNEQUIN>, C<MEMBER>, C<NONE>, C<OWNER>. How the author is associated with the repository.

=item * body

A string. The text of the review.

=item * body_html

A string.

=item * body_text

A string.

=item * commit_id

A string. A commit SHA for the review.

=item * copilot_code_review_effort

A string. The persisted effective effort used to produce this Copilot code review, or null if unavailable.

=item * html_url

A URL.

=item * id

An integer. Unique identifier of the review.

=item * is_copilot_code_review

A boolean. Whether this review was produced by Copilot code review.

=item * node_id

A string.

=item * pull_request_url

A URL.

=item * state

A string.

=item * submitted_at

A timestamp.

=item * user

A L<Ghojo::Type::User>. A GitHub user.

=back

=head2 Contains

These fields hold other types:

=over 4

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
