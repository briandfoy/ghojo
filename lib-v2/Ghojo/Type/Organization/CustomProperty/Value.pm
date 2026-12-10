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

	use Ghojo::Type::Organization::CustomProperty::Value;

	my $value = Ghojo::Type::Organization::CustomProperty::Value->new( {
		property_name => 'environment',
		value         => 'production',
		} );

	say $value->property_name;   # environment
	say $value->value;           # production

=head1 DESCRIPTION

This represents one repository's value for one custom property (see
L<Ghojo::Type::Organization::CustomProperty>).

GitHub sends a list of them for each repository from
C</orgs/{org}/properties/values>, and for one repository from
C</repos/{owner}/{repo}/properties/values>.

It comes from these API schemas:

=over 4

=item * C<custom-property-value>

=back

=over 4

=item * new( HASH_REF )

Create a new custom property value from HASH_REF, a value as GitHub
sends it. It warns about each key that is not a custom property value
field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * property_name

A string. The property's name.

=item * value

The repository's value: a string, or an array reference of strings for
a C<multi_select> property, or C<undef> if the repository has no
value.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for custom properties

L<https://docs.github.com/en/rest/orgs/custom-properties?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<custom-property-value> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
