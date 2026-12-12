package Ghojo::Type::Organization::SelfHostedRunnersSettings;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		enabled_repositories
		selected_repositories_url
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

Ghojo::Type::Organization::SelfHostedRunnersSettings - which repositories in an organization may use self-hosted runners

=head1 SYNOPSIS

	use Ghojo::Type::Organization::SelfHostedRunnersSettings;

	my $settings = Ghojo::Type::Organization::SelfHostedRunnersSettings->new( {
		enabled_repositories      => 'selected',
		selected_repositories_url => 'https://api.github.com/orgs/octo-org/actions/permissions/self-hosted-runners/repositories',
		} );

	say $settings->enabled_repositories;  # selected

=head1 DESCRIPTION

This represents which repositories in an organization may use
self-hosted runners. Getting the settings with
C</orgs/{org}/actions/permissions/self-hosted-runners> returns one of
these.

It comes from these API schemas:

=over 4

=item * C<self-hosted-runners-settings>

=back

=over 4

=item * new( HASH_REF )

Create a new self-hosted runners setting from HASH_REF, the setting as
GitHub sends it. It warns about each key that is not a self-hosted
runners settings field and leaves it out. If HASH_REF does not have
C<enabled_repositories>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * enabled_repositories

One of C<all>, C<selected>, or C<none>. Which repositories in the
organization may use self-hosted runners.

=item * selected_repositories_url

A URL. The API URL that manages the repositories that may use
self-hosted runners, when C<enabled_repositories> is C<selected>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub Actions permissions

L<https://docs.github.com/en/rest/actions/permissions?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<self-hosted-runners-settings> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
