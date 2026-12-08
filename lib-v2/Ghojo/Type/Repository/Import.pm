package Ghojo::Type::Repository::Import;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		authors_count
		authors_url
		commit_count
		error_message
		failed_step
		has_large_files
		html_url
		import_percent
		large_files_count
		large_files_size
		message
		project_choices
		push_percent
		repository_url
		status
		status_text
		svc_root
		svn_root
		tfvc_project
		url
		use_lfs
		vcs
		vcs_url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Import - a source import

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<import>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * authors_count

An integer.

=item * authors_url

A URL.

=item * commit_count

An integer.

=item * error_message

A string.

=item * failed_step

A string.

=item * has_large_files

A boolean.

=item * html_url

A URL.

=item * import_percent

An integer.

=item * large_files_count

An integer.

=item * large_files_size

An integer.

=item * message

A string.

=item * project_choices

A list of object.

=item * push_percent

An integer.

=item * repository_url

A URL.

=item * status

One of C<auth>, C<error>, C<none>, C<detecting>, C<choose>, C<auth_failed>, C<importing>, C<mapping>, C<waiting_to_push>, C<pushing>, C<complete>, C<setup>, C<unknown>, C<detection_found_multiple>, C<detection_found_nothing>, C<detection_needs_auth>.

=item * status_text

A string.

=item * svc_root

A string.

=item * svn_root

A string.

=item * tfvc_project

A string.

=item * url

A URL.

=item * use_lfs

A boolean.

=item * vcs

A string.

=item * vcs_url

A string. The URL of the originating repository.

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
