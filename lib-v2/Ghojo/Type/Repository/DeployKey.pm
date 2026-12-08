package Ghojo::Type::Repository::DeployKey;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		added_by
		created_at
		enabled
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

Ghojo::Type::Repository::DeployKey - an SSH key with access to one repository

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<deploy-key>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * added_by

A string.

=item * created_at

A string.

=item * enabled

A boolean.

=item * id

An integer.

=item * key

A string.

=item * last_used

A timestamp.

=item * read_only

A boolean.

=item * title

A string.

=item * url

A string.

=item * verified

A boolean.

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
