package Ghojo::Type::Organization::Invitation;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		created_at
		email
		failed_at
		failed_reason
		id
		invitation_source
		invitation_teams_url
		inviter
		login
		node_id
		role
		team_count
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::Invitation - an invitation to join an organization

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<organization-invitation>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * created_at

A string.

=item * email

A string.

=item * failed_at

A string.

=item * failed_reason

A string.

=item * id

An integer.

=item * invitation_source

A string.

=item * invitation_teams_url

A string.

=item * inviter

A L<Ghojo::Type::User>. A GitHub user.

=item * login

A string.

=item * node_id

A string.

=item * role

A string.

=item * team_count

An integer.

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
