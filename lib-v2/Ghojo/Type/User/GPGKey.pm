package Ghojo::Type::User::GPGKey;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		can_certify
		can_encrypt_comms
		can_encrypt_storage
		can_sign
		created_at
		emails
		expires_at
		id
		key_id
		name
		primary_key_id
		public_key
		raw_key
		revoked
		subkeys
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::User::GPGKey - a GPG key on the user's account

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<gpg-key>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * can_certify

A boolean.

=item * can_encrypt_comms

A boolean.

=item * can_encrypt_storage

A boolean.

=item * can_sign

A boolean.

=item * created_at

A timestamp.

=item * emails

A list of object.

=item * expires_at

A timestamp.

=item * id

An integer.

=item * key_id

A string.

=item * name

A string.

=item * primary_key_id

An integer.

=item * public_key

A string.

=item * raw_key

A string.

=item * revoked

A boolean.

=item * subkeys

A list of object.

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
