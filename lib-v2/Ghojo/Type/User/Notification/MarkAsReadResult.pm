package Ghojo::Type::User::Notification::MarkAsReadResult;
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

Ghojo::Type::User::Notification::MarkAsReadResult - what GitHub says when it marks notifications as read later

=head1 SYNOPSIS

	use Ghojo::Type::User::Notification::MarkAsReadResult;

	my $result = Ghojo::Type::User::Notification::MarkAsReadResult->new( {
		message => "Unread notifications couldn't be marked in a single request. Notifications are being marked as read in the background.",
		} );

	say $result->message;

=head1 DESCRIPTION

This represents what GitHub says when it can't mark all the
notifications as read at once and marks them in the background
instead. The notifications are not all read yet when this comes back.

It comes from the 202 answer of C<PUT /notifications> and
C<PUT /repos/{owner}/{repo}/notifications>. When GitHub marks them all
at once, those endpoints answer 205 with no body instead.

It comes from these API schemas:

=over 4

=item * inline 202 response of C<activity/mark-notifications-as-read>

=item * inline 202 response of C<activity/mark-repo-notifications-as-read>

=back

=over 4

=item * new( HASH_REF )

Create a new result from HASH_REF, the result as GitHub sends it. It
warns about each key that is not a result field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * message

A string. GitHub's message, such as one saying the notifications are
being marked as read in the background.

=item * url

A string. Only C<activity/mark-repo-notifications-as-read> lists it;
the schema doesn't say what it holds.

=back

=head1 SEE ALSO

=over 4

=item * Mark notifications as read

L<https://docs.github.com/en/rest/activity/notifications?apiVersion=2026-03-10#mark-notifications-as-read>

=item * Mark repository notifications as read

L<https://docs.github.com/en/rest/activity/notifications?apiVersion=2026-03-10#mark-repository-notifications-as-read>

=item * GitHub's OpenAPI description of the REST API, which defines these responses in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
