package Ghojo::Type::User::SSHKey;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		created_at
		id
		key
		last_used
		read_only
		title
		url
		verified
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::User::SSHKey - an SSH key on the user's account

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<key>

=item * C<key-simple>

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

=item * last_used

A timestamp.

=item * read_only

A boolean. Only in C<key>.

=item * title

A string. Only in C<key>.

=item * url

A string. Only in C<key>.

=item * verified

A boolean. Only in C<key>.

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
