package Ghojo::Type::InteractionLimit;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		expires_at
		limit
		origin
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::InteractionLimit - an interaction limit on a repository or organization

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<interaction-limit-response>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * expires_at

A timestamp.

=item * limit

One of C<existing_users>, C<contributors_only>, C<collaborators_only>. The type of GitHub user that can comment, open issues, or create pull requests while the interaction limit is in effect.

=item * origin

A string.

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
