package Ghojo::Type::Gist::Commit;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		change_status
		committed_at
		url
		user
		version
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Gist::Commit - one revision of a gist

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<gist-commit>

=item * C<gist-history>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * change_status

An object.

=item * committed_at

A timestamp.

=item * url

A URL.

=item * user

A L<Ghojo::Type::User>. A GitHub user.

=item * version

A string.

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
