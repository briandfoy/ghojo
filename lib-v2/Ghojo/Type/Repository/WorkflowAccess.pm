package Ghojo::Type::Repository::WorkflowAccess;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		access_level
		);
	}

sub _required ( $class ) {
	qw(
		access_level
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

Ghojo::Type::Repository::WorkflowAccess - how workflows outside a repository may use its actions

=head1 SYNOPSIS

	use Ghojo::Type::Repository::WorkflowAccess;

	my $access = Ghojo::Type::Repository::WorkflowAccess->new( {
		access_level => 'organization',
		} );

	say $access->access_level;  # organization

=head1 DESCRIPTION

This represents how much workflows outside a private or internal
repository may use the actions and reusable workflows in it. Getting
the setting with C</repos/{owner}/{repo}/actions/permissions/access>
returns one of these.

It comes from these API schemas:

=over 4

=item * C<actions-workflow-access-to-repository>

=back

=over 4

=item * new( HASH_REF )

Create a new workflow access setting from HASH_REF, the setting as
GitHub sends it. It warns about each key that is not a workflow access
field and leaves it out. If HASH_REF does not have C<access_level>, it
warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * access_level

One of C<none>, C<user>, or C<organization>. With C<none>, only
workflows in this repository may use its actions and reusable
workflows; with C<user>, so may workflows in the private repositories
of the same user; with C<organization>, so may workflows across the
organization.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub Actions permissions

L<https://docs.github.com/en/rest/actions/permissions?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions-workflow-access-to-repository> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
