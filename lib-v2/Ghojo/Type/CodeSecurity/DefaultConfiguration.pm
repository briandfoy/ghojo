package Ghojo::Type::CodeSecurity::DefaultConfiguration;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Ghojo::Type::CodeSecurity::Configuration;

sub _accepts ( $class ) {
	qw(
		configuration
		default_for_new_repos
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::CodeSecurity::DefaultConfiguration - a code security configuration that applies to new repositories by default

=head1 SYNOPSIS

	use Ghojo::Type::CodeSecurity::DefaultConfiguration;

	my $default = Ghojo::Type::CodeSecurity::DefaultConfiguration->new( {
		default_for_new_repos => 'all',
		configuration         => {
			id   => 1325,
			name => 'octo-org recommended settings',
			},
		} );

	say $default->default_for_new_repos;  # all
	say $default->configuration->name;    # octo-org recommended settings

=head1 DESCRIPTION

This represents a code security configuration that an organization or
enterprise applies by default to the new repositories it creates, and
which of those repositories it applies to.

Setting a configuration as a default with
C</orgs/{org}/code-security/configurations/{configuration_id}/defaults>
or
C</enterprises/{enterprise}/code-security/configurations/{configuration_id}/defaults>
returns one of these. Getting the defaults with
C</orgs/{org}/code-security/configurations/defaults> or
C</enterprises/{enterprise}/code-security/configurations/defaults>
returns a list of them.

It comes from these API schemas:

=over 4

=item * inline response of C<code-security/set-configuration-as-default>

=item * inline response of C<code-security/set-configuration-as-default-for-enterprise>

=item * the items of C<code-security-default-configurations>

=back

=over 4

=item * new( HASH_REF )

Create a new default configuration from HASH_REF, a default
configuration as GitHub sends it. It warns about each key that is not a
default configuration field and leaves it out.

=cut

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{configuration} = Ghojo::Type::CodeSecurity::Configuration->new( $data{configuration} )
		if defined $data{configuration};

	$class->SUPER::new( \%data );
	}

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * configuration

A L<Ghojo::Type::CodeSecurity::Configuration>. The code security
configuration.

=item * default_for_new_repos

A string. Which new repositories get the configuration by default:
C<all>, C<none>, C<private_and_internal>, or C<public>.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::CodeSecurity::Configuration>

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for code security configurations

L<https://docs.github.com/en/rest/code-security/configurations?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<code-security-default-configurations> schema and the inline responses in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
