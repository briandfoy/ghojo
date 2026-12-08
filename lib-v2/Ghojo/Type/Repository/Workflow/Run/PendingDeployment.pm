package Ghojo::Type::Repository::Workflow::Run::PendingDeployment;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		current_user_can_approve
		environment
		reviewers
		wait_timer
		wait_timer_started_at
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Workflow::Run::PendingDeployment - a deployment waiting for approval

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<pending-deployment>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * current_user_can_approve

A boolean. Whether the currently authenticated user can approve the deployment.

=item * environment

An object.

=item * reviewers

A list of object. The people or teams that may approve jobs that reference the environment.

=item * wait_timer

An integer. The set duration of the wait timer.

=item * wait_timer_started_at

A timestamp. The time that the wait timer began.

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
