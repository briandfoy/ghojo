package Ghojo::Type::Gist::Comment;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		author_association
		body
		created_at
		id
		node_id
		updated_at
		url
		user
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Gist::Comment - a comment on a gist

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<gist-comment>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * author_association

One of C<COLLABORATOR>, C<CONTRIBUTOR>, C<FIRST_TIMER>, C<FIRST_TIME_CONTRIBUTOR>, C<MANNEQUIN>, C<MEMBER>, C<NONE>, C<OWNER>. How the author is associated with the repository.

=item * body

A string. The comment text.

=item * created_at

A timestamp.

=item * id

An integer.

=item * node_id

A string.

=item * updated_at

A timestamp.

=item * url

A URL.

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
