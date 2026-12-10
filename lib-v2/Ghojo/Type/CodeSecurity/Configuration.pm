package Ghojo::Type::CodeSecurity::Configuration;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		advanced_security
		code_scanning_default_setup
		code_scanning_default_setup_options
		code_scanning_delegated_alert_dismissal
		code_scanning_options
		created_at
		dependabot_alerts
		dependabot_delegated_alert_dismissal
		dependabot_reachability
		dependabot_security_updates
		dependency_graph
		dependency_graph_autosubmit_action
		dependency_graph_autosubmit_action_options
		description
		enforcement
		html_url
		id
		name
		private_vulnerability_reporting
		secret_scanning
		secret_scanning_delegated_alert_dismissal
		secret_scanning_delegated_bypass
		secret_scanning_delegated_bypass_options
		secret_scanning_extended_metadata
		secret_scanning_generic_secrets
		secret_scanning_generic_secrets_push_protection
		secret_scanning_non_provider_patterns
		secret_scanning_push_protection
		secret_scanning_validity_checks
		target_type
		updated_at
		url
		);
	}

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::CodeSecurity::Configuration - a code security configuration

=head1 SYNOPSIS

	use Ghojo::Type::CodeSecurity::Configuration;

	my $config = Ghojo::Type::CodeSecurity::Configuration->new( {
		id                => 1325,
		name              => 'octo-org recommended settings',
		target_type       => 'organization',
		advanced_security => 'enabled',
		secret_scanning   => 'enabled',
		} );

	say $config->name;             # octo-org recommended settings
	say $config->secret_scanning;  # enabled

=head1 DESCRIPTION

This represents a code security configuration, a named set of
security settings that an organization or enterprise applies to its
repositories. Creating one with
C</orgs/{org}/code-security/configurations> or
C</enterprises/{enterprise}/code-security/configurations> returns one
of these.

It comes from these API schemas:

=over 4

=item * C<code-security-configuration>

=back

=over 4

=item * new( HASH_REF )

Create a new code security configuration from HASH_REF, a
configuration as GitHub sends it. It warns about each key that is not
a configuration field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

Most fields are the enablement status of one security feature: one of
C<enabled>, C<disabled>, or C<not_set>. Those say "A status" below.

=over 4

=item * advanced_security

One of C<enabled>, C<disabled>, C<code_security>, or
C<secret_protection>. The enablement status of GitHub Advanced
Security.

=item * code_scanning_default_setup

A status. Whether code scanning default setup is on.

=item * code_scanning_default_setup_options

A hash reference, or C<undef>. The options for code scanning default
setup, with the keys C<runner_type> (one of C<standard>, C<labeled>,
or C<not_set>) and C<runner_label>, the runner label to use when
C<runner_type> is C<labeled>.

=item * code_scanning_delegated_alert_dismissal

A status. Whether code scanning delegated alert dismissal is on.

=item * code_scanning_options

A hash reference, or C<undef>. The options for code scanning, with
the key C<allow_advanced>, a boolean that says whether repositories
that use advanced setup are allowed.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the configuration was created.

=item * dependabot_alerts

A status. Whether Dependabot alerts are on.

=item * dependabot_delegated_alert_dismissal

A status, or C<undef>. Whether Dependabot delegated alert dismissal is
on.

=item * dependabot_reachability

A status. Whether reachability analysis for Dependabot is on. GitHub
sends it only to organizations and enterprises that have reachability
analysis.

=item * dependabot_security_updates

A status. Whether Dependabot security updates are on.

=item * dependency_graph

A status. Whether the dependency graph is on.

=item * dependency_graph_autosubmit_action

A status. Whether automatic dependency submission is on.

=item * dependency_graph_autosubmit_action_options

A hash reference. The options for automatic dependency submission,
with the key C<labeled_runners>, a boolean that says whether to use
runners labeled C<dependency-submission> instead of standard GitHub
runners.

=item * description

A string, or C<undef>. The description of the configuration.

=item * enforcement

One of C<enforced>, C<unenforced>, or C<enterprise_enforced>. Whether
the configuration is enforced.

=item * html_url

A URL. The web page of the configuration, such as
C<https://github.com/organizations/octo-org/settings/security_products/configurations/edit/1325>.

=item * id

An integer. The configuration's ID.

=item * name

A string. The name of the configuration, unique within its
organization, such as C<octo-org recommended settings>.

=item * private_vulnerability_reporting

A status. Whether private vulnerability reporting is on.

=item * secret_scanning

A status. Whether secret scanning is on.

=item * secret_scanning_delegated_alert_dismissal

A status. Whether secret scanning delegated alert dismissal is on.

=item * secret_scanning_delegated_bypass

A status. Whether secret scanning delegated bypass is on.

=item * secret_scanning_delegated_bypass_options

A hash reference. The options for secret scanning delegated bypass,
with the key C<reviewers>, an array reference of hash references, one
for each bypass reviewer, with the keys C<reviewer_id>,
C<reviewer_type> (C<TEAM> or C<ROLE>), C<mode> (C<ALWAYS> or
C<EXEMPT>), and C<security_configuration_id>.

=item * secret_scanning_extended_metadata

A status. Whether secret scanning extended metadata is on.

=item * secret_scanning_generic_secrets

A status. Whether Copilot secret scanning is on.

=item * secret_scanning_generic_secrets_push_protection

A status. Whether push protection for generic secrets is on.

=item * secret_scanning_non_provider_patterns

A status. Whether secret scanning for non-provider patterns is on.

=item * secret_scanning_push_protection

A status. Whether secret scanning push protection is on.

=item * secret_scanning_validity_checks

A status. Whether secret scanning validity checks are on.

=item * target_type

One of C<global>, C<organization>, or C<enterprise>. The kind of
configuration.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the configuration last
changed.

=item * url

A URL. The API URL of the configuration, such as
C<https://api.github.com/orgs/octo-org/code-security/configurations/1325>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for code security configurations

L<https://docs.github.com/en/rest/code-security/configurations?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<code-security-configuration> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
