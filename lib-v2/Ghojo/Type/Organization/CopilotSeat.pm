package Ghojo::Type::Organization::CopilotSeat;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		assignee
		assigning_team
		created_at
		last_activity_at
		last_activity_editor
		last_authenticated_at
		organization
		pending_cancellation_date
		plan_type
		updated_at
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::CopilotSeat - a Copilot seat assignment

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<copilot-seat-details>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * assignee

A L<Ghojo::Type::User>. A GitHub user.

=item * assigning_team

A L<Ghojo::Type::Organization::Team> or an object. The team through which the assignee is granted access to GitHub Copilot, if applicable.

=item * created_at

A timestamp. Timestamp of when the assignee was last granted access to GitHub Copilot, in ISO 8601 format.

=item * last_activity_at

A timestamp. Timestamp of user's last GitHub Copilot activity, in ISO 8601 format.

=item * last_activity_editor

A string. Last editor that was used by the user for a GitHub Copilot completion.

=item * last_authenticated_at

A timestamp. Timestamp of the last time the user authenticated with GitHub Copilot, in ISO 8601 format.

=item * organization

An object. A GitHub organization.

=item * pending_cancellation_date

A string. The pending cancellation date for the seat, in C<YYYY-MM-DD> format.

=item * plan_type

One of C<business>, C<enterprise>, C<unknown>, C<access>. The Copilot plan of the organization, or the parent enterprise, when applicable.

=item * updated_at

A timestamp. **Closing down notice:** This field is no longer relevant and is closing down.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Organization::Team>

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
