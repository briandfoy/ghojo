package Ghojo::Type::Variable;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		created_at
		name
		selected_repositories_url
		updated_at
		value
		visibility
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Variable - an Actions variable

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<actions-variable>

=item * C<organization-actions-variable>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * created_at

A timestamp. The date and time at which the variable was created, in ISO 8601 format':' YYYY-MM-DDTHH:MM:SSZ.

=item * name

A string. The name of the variable.

=item * selected_repositories_url

A URL. Only in C<organization-actions-variable>.

=item * updated_at

A timestamp. The date and time at which the variable was last updated, in ISO 8601 format':' YYYY-MM-DDTHH:MM:SSZ.

=item * value

A string. The value of the variable.

=item * visibility

One of C<all>, C<private>, C<selected>. Visibility of a variable. Only in C<organization-actions-variable>.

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
