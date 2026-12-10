package Ghojo::Type::Repository::Environment::DeploymentProtectionRule;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		app
		enabled
		id
		node_id
		);
	}

sub _required ( $class ) {
	qw(
		app
		enabled
		id
		node_id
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

Ghojo::Type::Repository::Environment::DeploymentProtectionRule - a custom deployment protection rule on an environment

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Environment::DeploymentProtectionRule;

	my $rule = Ghojo::Type::Repository::Environment::DeploymentProtectionRule->new( {
		id      => 3,
		node_id => 'IEH37kRlcGxveW1lbnRTdGF0ddiv',
		enabled => true,
		app     => {
			id              => 1,
			node_id         => 'GHT58kRlcGxveW1lbnRTdTY!bbcy',
			slug            => 'a-custom-app',
			integration_url => 'https://api.github.com/apps/a-custom-app',
			},
		} );

	say $rule->id;       # 3
	say $rule->enabled;  # 1

=head1 DESCRIPTION

This represents a custom deployment protection rule, a GitHub App that
decides whether a deployment to an environment may go ahead. Enabling
one with
C</repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules>
returns one of these.

It comes from these API schemas:

=over 4

=item * C<deployment-protection-rule>

=back

=over 4

=item * new( HASH_REF )

Create a new deployment protection rule from HASH_REF, a deployment
protection rule as GitHub sends it. It warns about each key that is
not a deployment protection rule field and leaves it out. If HASH_REF
does not have one of C<app>, C<enabled>, C<id>, or C<node_id>, it
warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * app

A hash reference. The GitHub App that provides the rule, with the keys
C<id>, C<node_id>, C<slug> (such as C<a-custom-app>), and
C<integration_url>, the API URL for the app.

=item * enabled

A boolean. Whether the rule is enabled for the environment.

=item * id

An integer. The deployment protection rule's ID.

=item * node_id

A string. The deployment protection rule's node ID.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for deployment protection rules

L<https://docs.github.com/en/rest/deployments/protection-rules?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<deployment-protection-rule> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
