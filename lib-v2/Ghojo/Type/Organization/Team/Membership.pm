package Ghojo::Type::Organization::Team::Membership;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		role
		state
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::Team::Membership - a user's membership in a team

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<team-membership>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * role

One of C<member>, C<maintainer>. The role of the user in the team.

=item * state

One of C<active>, C<pending>. The state of the user's membership in the team.

=item * url

A URL.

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
