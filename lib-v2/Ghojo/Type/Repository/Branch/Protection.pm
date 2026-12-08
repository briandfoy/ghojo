package Ghojo::Type::Repository::Branch::Protection;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		allow_deletions
		allow_force_pushes
		allow_fork_syncing
		block_creations
		enabled
		enforce_admins
		lock_branch
		name
		protection_url
		required_conversation_resolution
		required_linear_history
		required_pull_request_reviews
		required_signatures
		required_status_checks
		restrictions
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Branch::Protection - a branch's protection settings

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<branch-protection>

=item * C<protected-branch>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * allow_deletions

An object.

=item * allow_force_pushes

An object.

=item * allow_fork_syncing

An object. Whether users can pull changes from upstream when the branch is locked.

=item * block_creations

An object.

=item * enabled

A boolean. Only in C<branch-protection>.

=item * enforce_admins

An object. Protected Branch Admin Enforced.

=item * lock_branch

An object. Whether to set the branch as read-only.

=item * name

A string. Only in C<branch-protection>.

=item * protection_url

A string. Only in C<branch-protection>.

=item * required_conversation_resolution

An object.

=item * required_linear_history

An object.

=item * required_pull_request_reviews

An object. Protected Branch Pull Request Review.

=item * required_signatures

An object.

=item * required_status_checks

An object. Protected Branch Required Status Check.

=item * restrictions

An object. Branch Restriction Policy.

=item * url

A string.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::App>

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
