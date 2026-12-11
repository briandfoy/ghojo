package Ghojo::Type::Organization::SecretScanningPatternConfiguration;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		custom_pattern_overrides
		pattern_config_version
		provider_pattern_overrides
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::SecretScanningPatternConfiguration - an organization's push protection settings for secret scanning patterns

=head1 SYNOPSIS

	use Ghojo::Type::Organization::SecretScanningPatternConfiguration;

	my $config = Ghojo::Type::Organization::SecretScanningPatternConfiguration->new( {
		pattern_config_version => '0ujsswThIGTUYm2K8FjOOfXtY1K',
		} );

	say $config->pattern_config_version;  # 0ujsswThIGTUYm2K8FjOOfXtY1K

=head1 DESCRIPTION

This represents the secret scanning patterns of an organization and
the push protection setting of each one. Which fields have values
depends on where it comes from:

=over 4

=item * Listing the pattern configurations

The C<GET /orgs/{org}/secret-scanning/pattern-configurations> endpoint
returns C<pattern_config_version>, C<provider_pattern_overrides>, and
C<custom_pattern_overrides>.

=item * Updating the pattern configurations

The C<PATCH /orgs/{org}/secret-scanning/pattern-configurations>
endpoint returns only the new C<pattern_config_version>.

=back

It comes from these API schemas:

=over 4

=item * C<secret-scanning-pattern-configuration>

=item * inline response of C<secret-scanning/update-org-pattern-configs>

=back

=over 4

=item * new( HASH_REF )

Create a new pattern configuration from HASH_REF, a pattern
configuration as GitHub sends it. It warns about each key that is not
a pattern configuration field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * custom_pattern_overrides

An array reference of hash references, one for each custom pattern
that the organization defines, in the C<secret-scanning-pattern-override>
schema. Each has C<token_type>, C<custom_pattern_version>, C<slug>,
C<display_name>, C<alert_total>, C<alert_total_percentage>,
C<false_positives>, C<false_positive_rate>, C<bypass_rate>,
C<default_setting>, C<enterprise_setting>, and C<setting>. Only from
listing the pattern configurations.

=item * pattern_config_version

A string. The version of the pattern configuration, such as
C<0ujsswThIGTUYm2K8FjOOfXtY1K>, or C<undef>. Give it back when you
update the pattern configurations so that you don't overwrite someone
else's change.

=item * provider_pattern_overrides

An array reference of hash references, one for each partner pattern,
with the same keys as C<custom_pattern_overrides>. Only from listing
the pattern configurations.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for push protection

L<https://docs.github.com/en/rest/secret-scanning/push-protection?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<secret-scanning-pattern-configuration> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
