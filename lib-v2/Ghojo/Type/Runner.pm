package Ghojo::Type::Runner;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		busy
		ephemeral
		id
		labels
		name
		os
		runner_group_id
		status
		version
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Runner - a self-hosted runner

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<runner>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * busy

A boolean.

=item * ephemeral

A boolean.

=item * id

An integer. The ID of the runner.

=item * labels

A list of L<Ghojo::Type::Runner::Label>.

=item * name

A string. The name of the runner.

=item * os

A string. The Operating System of the runner.

=item * runner_group_id

An integer. The ID of the runner group.

=item * status

A string. The status of the runner.

=item * version

A string. The version of the GitHub Actions Runner software.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Runner::Label>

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
