package Ghojo::Type::Organization::CustomProperty;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		allowed_values
		default_value
		description
		property_name
		regex
		require_explicit_values
		required
		source_type
		url
		value_type
		values_editable_by
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::CustomProperty - a custom property definition

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<custom-property>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * allowed_values

A list of string. An ordered list of the allowed values of the property.

=item * default_value

A string or a list of string. Default value of the property.

=item * description

A string. Short description of the property.

=item * property_name

A string. The name of the property.

=item * regex

A string. A regular expression (RE2 syntax) that values of the property must match.

=item * require_explicit_values

A boolean. Whether setting properties values is mandatory.

=item * required

A boolean. Whether the property is required.

=item * source_type

One of C<organization>, C<enterprise>. The source type of the property.

=item * url

A URL. The URL that can be used to fetch, update, or delete info about this property via the API.

=item * value_type

One of C<string>, C<single_select>, C<multi_select>, C<true_false>, C<url>. The type of the value for the property.

=item * values_editable_by

One of C<org_actors>, C<org_and_repo_actors>. Who can edit the values of the property.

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
