package Ghojo::Type::Organization::ActionsPermissions;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		allowed_actions
		enabled_repositories
		selected_actions_url
		selected_repositories_url
		sha_pinning_required
		);
	}

sub _required ( $class ) {
	qw(
		enabled_repositories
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

Ghojo::Type::Organization::ActionsPermissions - the GitHub Actions permissions of an organization

=head1 SYNOPSIS

	use Ghojo::Type::Organization::ActionsPermissions;

	my $permissions = Ghojo::Type::Organization::ActionsPermissions->new( {
		enabled_repositories => 'all',
		allowed_actions      => 'selected',
		selected_actions_url => 'https://api.github.com/orgs/octo-org/actions/permissions/selected-actions',
		} );

	say $permissions->enabled_repositories;  # all
	say $permissions->allowed_actions;       # selected

=head1 DESCRIPTION

This represents which repositories in an organization may run GitHub
Actions, and which actions and reusable workflows they may use.
Getting the permissions with C</orgs/{org}/actions/permissions>
returns one of these.

It comes from these API schemas:

=over 4

=item * C<actions-organization-permissions>

=back

=over 4

=item * new( HASH_REF )

Create a new set of organization Actions permissions from HASH_REF,
the permissions as GitHub sends them. It warns about each key that is
not a permissions field and leaves it out. If HASH_REF does not have
C<enabled_repositories>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * allowed_actions

One of C<all>, C<local_only>, or C<selected>. Which actions and
reusable workflows may run.

=item * enabled_repositories

One of C<all>, C<none>, or C<selected>. Which repositories in the
organization may run GitHub Actions.

=item * selected_actions_url

A URL. The API URL that gets or sets the actions and reusable
workflows that may run, when C<allowed_actions> is C<selected>.

=item * selected_repositories_url

A URL. The API URL that gets or sets the repositories that may run
GitHub Actions, when C<enabled_repositories> is C<selected>.

=item * sha_pinning_required

A boolean. Whether actions must be pinned to a full-length commit SHA.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub Actions permissions

L<https://docs.github.com/en/rest/actions/permissions?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions-organization-permissions> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
