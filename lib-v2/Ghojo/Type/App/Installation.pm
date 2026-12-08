package Ghojo::Type::App::Installation;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		access_tokens_url
		account
		app_id
		app_slug
		client_id
		contact_email
		created_at
		events
		has_multiple_single_files
		html_url
		id
		node_id
		permissions
		repositories_url
		repository_selection
		single_file_name
		single_file_paths
		suspended_at
		suspended_by
		target_id
		target_type
		updated_at
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::App::Installation - an installation of a GitHub App

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<installation>

=item * C<simple-installation>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * access_tokens_url

A URL. Only in C<installation>.

=item * account

A L<Ghojo::Type::User> or a L<Ghojo::Type::Enterprise>. Only in C<installation>.

=item * app_id

An integer. Only in C<installation>.

=item * app_slug

A string. Only in C<installation>.

=item * client_id

A string. Only in C<installation>.

=item * contact_email

A string. Only in C<installation>.

=item * created_at

A timestamp. Only in C<installation>.

=item * events

A list of string. Only in C<installation>.

=item * has_multiple_single_files

A boolean. Only in C<installation>.

=item * html_url

A URL. Only in C<installation>.

=item * id

An integer. The ID of the installation.

=item * node_id

A string. The global node ID of the installation. Only in C<simple-installation>.

=item * permissions

An object. The permissions granted to the fine-grained access token. Only in C<installation>.

=item * repositories_url

A URL. Only in C<installation>.

=item * repository_selection

One of C<all>, C<selected>. Describe whether all repositories have been selected or there's a selection involved. Only in C<installation>.

=item * single_file_name

A string. Only in C<installation>.

=item * single_file_paths

A list of string. Only in C<installation>.

=item * suspended_at

A timestamp. Only in C<installation>.

=item * suspended_by

A L<Ghojo::Type::User>. A GitHub user. Only in C<installation>.

=item * target_id

An integer. The ID of the user or organization this token is being scoped to. Only in C<installation>.

=item * target_type

A string. Only in C<installation>.

=item * updated_at

A timestamp. Only in C<installation>.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Enterprise>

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
