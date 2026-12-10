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

Ghojo::Type::Organization::CustomProperty - a custom property that an organization defines

=head1 SYNOPSIS

	use Ghojo::Type::Organization::CustomProperty;

	my $property = Ghojo::Type::Organization::CustomProperty->new( {
		property_name  => 'environment',
		value_type     => 'single_select',
		required       => 1,
		default_value  => 'production',
		allowed_values => [ 'production', 'development' ],
		} );

	say $property->property_name;       # environment
	say $property->allowed_values->[1]; # development

=head1 DESCRIPTION

This represents the definition of a custom property: a named field,
such as C<environment> or C<team>, that an organization or its
enterprise adds to its repositories. The definition says what values
the property takes; each repository then has its own value (see
L<Ghojo::Type::Organization::CustomProperty::Value>).

GitHub sends it from C</orgs/{org}/properties/schema>, which lists or
updates an organization's properties, and from
C</orgs/{org}/properties/schema/{custom_property_name}>, which gets or
sets one.

It comes from these API schemas:

=over 4

=item * C<custom-property>

=back

=over 4

=item * new( HASH_REF )

Create a new custom property from HASH_REF, a custom property as GitHub
sends it. It warns about each key that is not a custom property field
and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * allowed_values

An array reference of strings. The values a C<single_select> or
C<multi_select> property can take, in order, up to 200, or C<undef>
for other properties.

=item * default_value

The value a repository gets when it doesn't set one: a string, or an
array reference of strings for a C<multi_select> property, or C<undef>
if there is no default.

=item * description

A string. A short description of the property, or C<undef> if it has
none.

=item * property_name

A string. The property's name.

=item * regex

A string. A regular expression, in RE2 syntax, that a C<string>
property's values must match, or C<undef> if there is none.

=item * require_explicit_values

A boolean. Whether each repository must set the property itself.

=item * required

A boolean. Whether every repository must have a value.

=item * source_type

A string. Who defined the property: C<organization> or C<enterprise>.

=item * url

A URL. The property's API URL.

=item * value_type

A string. What kind of values the property takes: C<string>,
C<single_select>, C<multi_select>, C<true_false>, or C<url>.

=item * values_editable_by

A string. Who can set the property on a repository: C<org_actors> for
the organization's owners only, or C<org_and_repo_actors> for the
repository's administrators too, or C<undef> if GitHub doesn't say.

=back

=head1 SEE ALSO

=over 4

=item * Managing custom properties for repositories in your organization

L<https://docs.github.com/en/organizations/managing-organization-settings/managing-custom-properties-for-repositories-in-your-organization>

=item * The REST endpoints for custom properties

L<https://docs.github.com/en/rest/orgs/custom-properties?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<custom-property> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

L<https://github.com/github/rest-api-description>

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
