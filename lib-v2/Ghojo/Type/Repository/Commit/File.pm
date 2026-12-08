package Ghojo::Type::Repository::Commit::File;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		additions
		blob_url
		changes
		contents_url
		deletions
		filename
		patch
		previous_filename
		raw_url
		sha
		status
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Commit::File - one file changed in a commit

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<diff-entry>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * additions

An integer.

=item * blob_url

A URL.

=item * changes

An integer.

=item * contents_url

A URL.

=item * deletions

An integer.

=item * filename

A string.

=item * patch

A string.

=item * previous_filename

A string.

=item * raw_url

A URL.

=item * sha

A string.

=item * status

One of C<added>, C<removed>, C<modified>, C<renamed>, C<copied>, C<changed>, C<unchanged>.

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
