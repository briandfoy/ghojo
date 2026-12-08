package Ghojo::Type::App::Installation::Token;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		expires_at
		has_multiple_single_files
		permissions
		repositories
		repository_selection
		single_file
		single_file_paths
		token
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::App::Installation::Token - an access token for an App installation

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<installation-token>

=item * C<authentication-token>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * expires_at

A string.

=item * has_multiple_single_files

A boolean. Only in C<installation-token>.

=item * permissions

An object. The permissions granted to the fine-grained access token.

=item * repositories

A list of L<Ghojo::Type::Repository>.

=item * repository_selection

One of C<all>, C<selected>.

=item * single_file

A string.

=item * single_file_paths

A list of string. Only in C<installation-token>.

=item * token

A string.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository>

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
