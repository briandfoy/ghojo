#!perl

=encoding utf8

=head1 NAME

configuration.t - test Ghojo::Type::CodeSecurity::Configuration

=head1 DESCRIPTION

These tests check L<Ghojo::Type::CodeSecurity::Configuration>, which
holds a code security configuration.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::CodeSecurity::Configuration';

my %config = (
	id                                         => 1325,
	target_type                                => 'organization',
	name                                       => 'octo-org recommended settings',
	description                                => 'This is a code security configuration for octo-org',
	advanced_security                          => 'enabled',
	dependency_graph                           => 'enabled',
	dependency_graph_autosubmit_action         => 'enabled',
	dependency_graph_autosubmit_action_options => { labeled_runners => false },
	dependabot_alerts                          => 'enabled',
	dependabot_reachability                    => 'not_set',
	dependabot_security_updates                => 'not_set',
	dependabot_delegated_alert_dismissal       => 'disabled',
	code_scanning_default_setup                => 'disabled',
	code_scanning_default_setup_options        => { runner_type => 'not_set', runner_label => undef },
	code_scanning_options                      => { allow_advanced => false },
	code_scanning_delegated_alert_dismissal    => 'disabled',
	secret_scanning                            => 'enabled',
	secret_scanning_push_protection            => 'enabled',
	secret_scanning_delegated_bypass           => 'enabled',
	secret_scanning_delegated_bypass_options   => {
		reviewers => [
			{ security_configuration_id => 1325, reviewer_id => 5678, reviewer_type => 'TEAM' },
			],
		},
	secret_scanning_validity_checks                 => 'disabled',
	secret_scanning_non_provider_patterns           => 'disabled',
	secret_scanning_generic_secrets                 => 'disabled',
	secret_scanning_generic_secrets_push_protection => 'disabled',
	secret_scanning_delegated_alert_dismissal       => 'disabled',
	secret_scanning_extended_metadata               => 'not_set',
	private_vulnerability_reporting                 => 'disabled',
	enforcement                                     => 'enforced',
	url        => 'https://api.github.com/orgs/octo-org/code-security/configurations/1325',
	html_url   => 'https://github.com/organizations/octo-org/settings/security_products/configurations/edit/1325',
	created_at => '2024-05-01T00:00:00Z',
	updated_at => '2024-05-02T00:00:00Z',
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has C<new>.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	isa_ok $class, 'Ghojo::Type::Base';
	isa_ok $class, 'Hash::AsObject';
	can_ok $class, qw(new);
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

The object keeps every field it is given, and has no fields when it is
given nothing, since the schema requires no field.

=cut

subtest 'new' => sub {
	my $config = $class->new( { %config } );
	isa_ok $config, $class;
	is_deeply [ sort keys $config->%* ], [ sort keys %config ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value, and C<created_at> and
C<updated_at> are L<Ghojo::Type::Value::DateTime> objects.

=cut

subtest 'fields' => sub {
	my $config = $class->new( { %config } );

	is $config->id, 1325, 'id';
	is $config->target_type, 'organization', 'target_type';
	is $config->name, 'octo-org recommended settings', 'name';
	is $config->description, 'This is a code security configuration for octo-org', 'description';
	is $config->advanced_security, 'enabled', 'advanced_security';
	is $config->dependency_graph, 'enabled', 'dependency_graph';
	is $config->dependency_graph_autosubmit_action, 'enabled', 'dependency_graph_autosubmit_action';
	ok ! $config->dependency_graph_autosubmit_action_options->{labeled_runners}, 'dependency_graph_autosubmit_action_options labeled_runners';
	is $config->dependabot_alerts, 'enabled', 'dependabot_alerts';
	is $config->dependabot_reachability, 'not_set', 'dependabot_reachability';
	is $config->dependabot_security_updates, 'not_set', 'dependabot_security_updates';
	is $config->dependabot_delegated_alert_dismissal, 'disabled', 'dependabot_delegated_alert_dismissal';
	is $config->code_scanning_default_setup, 'disabled', 'code_scanning_default_setup';
	is $config->code_scanning_default_setup_options->{runner_type}, 'not_set', 'code_scanning_default_setup_options runner_type';
	ok ! defined $config->code_scanning_default_setup_options->{runner_label}, 'code_scanning_default_setup_options runner_label';
	ok ! $config->code_scanning_options->{allow_advanced}, 'code_scanning_options allow_advanced';
	is $config->code_scanning_delegated_alert_dismissal, 'disabled', 'code_scanning_delegated_alert_dismissal';
	is $config->secret_scanning, 'enabled', 'secret_scanning';
	is $config->secret_scanning_push_protection, 'enabled', 'secret_scanning_push_protection';
	is $config->secret_scanning_delegated_bypass, 'enabled', 'secret_scanning_delegated_bypass';
	is $config->secret_scanning_delegated_bypass_options->{reviewers}[0]{reviewer_id}, 5678, 'secret_scanning_delegated_bypass_options reviewer_id';
	is $config->secret_scanning_delegated_bypass_options->{reviewers}[0]{reviewer_type}, 'TEAM', 'secret_scanning_delegated_bypass_options reviewer_type';
	is $config->secret_scanning_validity_checks, 'disabled', 'secret_scanning_validity_checks';
	is $config->secret_scanning_non_provider_patterns, 'disabled', 'secret_scanning_non_provider_patterns';
	is $config->secret_scanning_generic_secrets, 'disabled', 'secret_scanning_generic_secrets';
	is $config->secret_scanning_generic_secrets_push_protection, 'disabled', 'secret_scanning_generic_secrets_push_protection';
	is $config->secret_scanning_delegated_alert_dismissal, 'disabled', 'secret_scanning_delegated_alert_dismissal';
	is $config->secret_scanning_extended_metadata, 'not_set', 'secret_scanning_extended_metadata';
	is $config->private_vulnerability_reporting, 'disabled', 'private_vulnerability_reporting';
	is $config->enforcement, 'enforced', 'enforcement';
	is $config->url, 'https://api.github.com/orgs/octo-org/code-security/configurations/1325', 'url';
	is $config->html_url, 'https://github.com/organizations/octo-org/settings/security_products/configurations/edit/1325', 'html_url';

	isa_ok $config->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $config->created_at->moment, '2024-05-01T00:00:00Z', 'created_at keeps the moment';
	isa_ok $config->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $config->updated_at->moment, '2024-05-02T00:00:00Z', 'updated_at keeps the moment';

	my $nulls = $class->new( { %config, description => undef, code_scanning_options => undef } );
	ok ! defined $nulls->description, 'undefined description stays undefined';
	ok ! defined $nulls->code_scanning_options, 'undefined code_scanning_options stays undefined';
	};

=item * unknown keys

A key that is not a configuration field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $config = $class->new( { id => 1325, bogus => 1 } );
	is_deeply [ keys $config->%* ], [ 'id' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::CodeSecurity::Configuration>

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
