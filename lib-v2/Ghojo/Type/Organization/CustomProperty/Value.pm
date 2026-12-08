package Ghojo::Type::Organization::CustomProperty::Value;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		property_name
		value
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::CustomProperty::Value - the value of a custom property on a repository

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<custom-property-value>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * property_name

A string. The name of the property.

=item * value

A string or a list of string. The value assigned to the property.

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
