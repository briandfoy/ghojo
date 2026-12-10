package Ghojo::Type::Oidc::CustomPropertyInclusion;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		custom_property_name
		inclusion_source
		);
	}

sub _required ( $class ) {
	qw(
		custom_property_name
		inclusion_source
		);
	}

sub _validate ( $self ) {
	foreach my $field ( $self->_required ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required key <$field>";
		return false;
		}
	return true;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Oidc::CustomPropertyInclusion - a repository custom property in OIDC tokens

=head1 SYNOPSIS

	use Ghojo::Type::Oidc::CustomPropertyInclusion;

	my $inclusion = Ghojo::Type::Oidc::CustomPropertyInclusion->new( {
		custom_property_name => 'environment',
		inclusion_source     => 'organization',
		} );

	say $inclusion->custom_property_name;  # environment
	say $inclusion->inclusion_source;      # organization

=head1 DESCRIPTION

This represents a repository custom property that GitHub puts in the
OIDC token for a repository's Actions workflows. Adding one with
C</orgs/{org}/actions/oidc/customization/properties/repo> or
C</enterprises/{enterprise}/actions/oidc/customization/properties/repo>
returns one of these.

It comes from these API schemas:

=over 4

=item * C<oidc-custom-property-inclusion>

=back

=over 4

=item * new( HASH_REF )

Create a new custom property inclusion from HASH_REF, a custom property
inclusion as GitHub sends it. It warns about each key that is not a
custom property inclusion field and leaves it out. If HASH_REF does
not have one of C<custom_property_name> or C<inclusion_source>, it
warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * custom_property_name

A string. The name of the repository custom property in the OIDC
token, such as C<environment>.

=item * inclusion_source

One of C<organization> or C<enterprise>. Whether an organization or
an enterprise added the custom property to the OIDC token.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub Actions OIDC

L<https://docs.github.com/en/rest/actions/oidc?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<oidc-custom-property-inclusion> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
