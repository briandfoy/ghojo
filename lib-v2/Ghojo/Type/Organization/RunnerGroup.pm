package Ghojo::Type::Organization::RunnerGroup;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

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

sub _required ( $class ) {
	qw(
		allows_public_repositories
		default
		id
		inherited
		name
		runners_url
		visibility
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

Ghojo::Type::Organization::RunnerGroup - a group of self-hosted runners

=head1 SYNOPSIS

	use Ghojo::Type::Organization::RunnerGroup;

	my $group = Ghojo::Type::Organization::RunnerGroup->new( {
		id                         => 2,
		name                       => 'octo-runner-group',
		visibility                 => 'selected',
		default                    => false,
		runners_url                => 'https://api.github.com/orgs/octo-org/actions/runner_groups/2/runners',
		inherited                  => false,
		allows_public_repositories => true,
		} );

	say $group->name;        # octo-runner-group
	say $group->visibility;  # selected

=head1 DESCRIPTION

This represents a runner group in an organization. A runner group
holds runners, and decides which of the organization's repositories
and workflows can use them. Getting one with
C</orgs/{org}/actions/runner-groups/{runner_group_id}>, creating one,
or updating one returns one of these, and listing them returns a list
of these.

It comes from these API schemas:

=over 4

=item * C<runner-groups-org>

=back

=over 4

=item * new( HASH_REF )

Create a new runner group from HASH_REF, a runner group as GitHub
sends it. It warns about each key that is not a runner group field and
leaves it out. If HASH_REF does not have one of
C<allows_public_repositories>, C<default>, C<id>, C<inherited>,
C<name>, C<runners_url>, or C<visibility>, it warns and returns
nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * allows_public_repositories

A boolean. Whether public repositories can use the group's runners.

=item * default

A boolean. Whether this is the organization's default group, which
new runners join.

=item * hosted_runners_url

A URL. The API URL of the GitHub-hosted runners in the group.

=item * id

A number. The ID of the runner group. GitHub's description says a
number rather than an integer, but the IDs are whole numbers, such as
C<2>.

=item * inherited

A boolean. Whether the group comes from the organization's
enterprise.

=item * inherited_allows_public_repositories

A boolean. Whether the enterprise lets public repositories use an
inherited group's runners.

=item * name

A string. The name of the runner group, such as C<octo-runner-group>.

=item * network_configuration_id

A string. The ID of the hosted compute network configuration the
group uses.

=item * restricted_to_workflows

A boolean. Whether only the workflows in C<selected_workflows> can
use the group's runners.

=item * runners_url

A URL. The API URL of the self-hosted runners in the group.

=item * selected_repositories_url

A URL. The API URL of the repositories that can use the group. Only
there when C<visibility> is C<selected>.

=item * selected_workflows

An array reference of strings, the workflows that can use the group's
runners when C<restricted_to_workflows> is true, such as
C<octo-org/octo-repo/.github/workflows/deploy.yaml@main>.

=item * visibility

A string. Which repositories can use the group, such as C<all>,
C<selected>, or C<private>.

=item * workflow_restrictions_read_only

A boolean. Whether C<restricted_to_workflows> and
C<selected_workflows> can't be changed.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for self-hosted runner groups

L<https://docs.github.com/en/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<runner-groups-org> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
