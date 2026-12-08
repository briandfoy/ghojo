package Ghojo::Type::Repository::Issue::Comment;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		author_association
		body
		body_html
		body_text
		created_at
		html_url
		id
		issue_url
		minimized
		node_id
		performed_via_github_app
		pin
		reactions
		updated_at
		url
		user
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Issue::Comment - a comment on an issue

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<issue-comment>

=item * C<nullable-issue-comment>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * author_association

One of C<COLLABORATOR>, C<CONTRIBUTOR>, C<FIRST_TIMER>, C<FIRST_TIME_CONTRIBUTOR>, C<MANNEQUIN>, C<MEMBER>, C<NONE>, C<OWNER>. How the author is associated with the repository.

=item * body

A string. Contents of the issue comment.

=item * body_html

A string.

=item * body_text

A string.

=item * created_at

A timestamp.

=item * html_url

A URL.

=item * id

An integer. Unique identifier of the issue comment.

=item * issue_url

A URL.

=item * minimized

An object. Details about why an issue comment was minimized.

=item * node_id

A string.

=item * performed_via_github_app

A L<Ghojo::Type::App>. GitHub apps are a new way to extend GitHub.

=item * pin

An object. Context around who pinned an issue comment and when it was pinned.

=item * reactions

A L<Ghojo::Type::ReactionRollup>.

=item * updated_at

A timestamp.

=item * url

A URL. URL for the issue comment.

=item * user

A L<Ghojo::Type::User>. A GitHub user.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::App>

=item * L<Ghojo::Type::ReactionRollup>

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
