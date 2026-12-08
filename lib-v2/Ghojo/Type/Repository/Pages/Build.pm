package Ghojo::Type::Repository::Pages::Build;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		commit
		created_at
		duration
		error
		pusher
		status
		updated_at
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Pages::Build - a GitHub Pages build

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<page-build>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * commit

A string.

=item * created_at

A timestamp.

=item * duration

An integer.

=item * error

An object.

=item * pusher

A L<Ghojo::Type::User>. A GitHub user.

=item * status

A string.

=item * updated_at

A timestamp.

=item * url

A URL.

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
