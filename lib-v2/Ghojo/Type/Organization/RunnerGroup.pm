package Ghojo::Type::Organization::RunnerGroup;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		allows_public_repositories
		default
		hosted_runners_url
		id
		inherited
		inherited_allows_public_repositories
		name
		network_configuration_id
		restricted_to_workflows
		runners_url
		selected_repositories_url
		selected_workflows
		visibility
		workflow_restrictions_read_only
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::RunnerGroup - a group of self-hosted runners

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<runner-groups-org>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * allows_public_repositories

A boolean.

=item * default

A boolean.

=item * hosted_runners_url

A string.

=item * id

A number.

=item * inherited

A boolean.

=item * inherited_allows_public_repositories

A boolean.

=item * name

A string.

=item * network_configuration_id

A string. The identifier of a hosted compute network configuration.

=item * restricted_to_workflows

A boolean. If C<true>, the runner group will be restricted to running only the workflows specified in the C<selected_workflows> array.

=item * runners_url

A string.

=item * selected_repositories_url

A string. Link to the selected repositories resource for this runner group.

=item * selected_workflows

A list of string. List of workflows the runner group should be allowed to run.

=item * visibility

A string.

=item * workflow_restrictions_read_only

A boolean. If C<true>, the C<restricted_to_workflows> and C<selected_workflows> fields cannot be modified.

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
