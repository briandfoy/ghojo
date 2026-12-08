package Ghojo::Type::Repository::Invitation;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		created_at
		expired
		html_url
		id
		invitee
		inviter
		node_id
		permissions
		repository
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Invitation - an invitation to collaborate on a repository

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<repository-invitation>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * created_at

A timestamp.

=item * expired

A boolean. Whether or not the invitation has expired.

=item * html_url

A string.

=item * id

An integer. Unique identifier of the repository invitation.

=item * invitee

A L<Ghojo::Type::User>. A GitHub user.

=item * inviter

A L<Ghojo::Type::User>. A GitHub user.

=item * node_id

A string.

=item * permissions

One of C<read>, C<write>, C<admin>, C<triage>, C<moderate>, C<maintain>. The permission associated with the invitation.

=item * repository

A L<Ghojo::Type::Repository>. Minimal Repository.

=item * url

A string. URL for the repository invitation.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository>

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
