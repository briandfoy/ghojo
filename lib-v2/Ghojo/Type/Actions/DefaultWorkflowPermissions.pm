package Ghojo::Type::Actions::DefaultWorkflowPermissions;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		can_approve_pull_request_reviews
		default_workflow_permissions
		);
	}

sub _required ( $class ) {
	qw(
		can_approve_pull_request_reviews
		default_workflow_permissions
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

Ghojo::Type::Actions::DefaultWorkflowPermissions - the default permissions of a workflow's GITHUB_TOKEN

=head1 SYNOPSIS

	use Ghojo::Type::Actions::DefaultWorkflowPermissions;

	my $permissions = Ghojo::Type::Actions::DefaultWorkflowPermissions->new( {
		default_workflow_permissions     => 'read',
		can_approve_pull_request_reviews => false,
		} );

	say $permissions->default_workflow_permissions;  # read

=head1 DESCRIPTION

This represents the permissions that the C<GITHUB_TOKEN> gets by
default when workflows run in an organization or a repository, and
whether GitHub Actions may approve pull requests. Getting the setting
with C</orgs/{org}/actions/permissions/workflow> or
C</repos/{owner}/{repo}/actions/permissions/workflow> returns one of
these.

It comes from these API schemas:

=over 4

=item * C<actions-get-default-workflow-permissions>

=back

=over 4

=item * new( HASH_REF )

Create a new default workflow permissions setting from HASH_REF, the
setting as GitHub sends it. It warns about each key that is not a
default-workflow-permissions field and leaves it out. If HASH_REF does
not have one of C<can_approve_pull_request_reviews> or
C<default_workflow_permissions>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * can_approve_pull_request_reviews

A boolean. Whether GitHub Actions may approve pull requests. Allowing
it can be a security risk.

=item * default_workflow_permissions

One of C<read> or C<write>. The permissions the C<GITHUB_TOKEN> gets
by default when a workflow runs.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub Actions permissions

L<https://docs.github.com/en/rest/actions/permissions?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions-get-default-workflow-permissions> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
