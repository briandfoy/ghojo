package Ghojo::Type::User::SSHSigningKey;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		created_at
		id
		key
		title
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::User::SSHSigningKey - an SSH signing key on the user's account

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<ssh-signing-key>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * created_at

A timestamp.

=item * id

An integer.

=item * key

A string.

=item * title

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
