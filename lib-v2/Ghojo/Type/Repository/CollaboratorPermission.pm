package Ghojo::Type::Repository::CollaboratorPermission;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		permission
		role_name
		user
		);
	}

sub _required ( $class ) {
	qw(
		permission
		role_name
		user
		);
	}

sub _user_fields ( $class ) { qw(user) }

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

Ghojo::Type::Repository::CollaboratorPermission - a collaborator's permission on a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::CollaboratorPermission;

	my $access = Ghojo::Type::Repository::CollaboratorPermission->new( {
		permission => 'admin',
		role_name  => 'admin',
		user       => { login => 'octocat', id => 1, type => 'User' },
		} );

	say $access->permission;   # admin
	say $access->user->login;  # octocat

=head1 DESCRIPTION

This represents what a person may do in a repository. Getting a
collaborator's permission with
C</repos/{owner}/{repo}/collaborators/{username}/permission> returns
one of these.

It comes from these API schemas:

=over 4

=item * C<repository-collaborator-permission>

=back

=over 4

=item * new( HASH_REF )

Create a new collaborator permission from HASH_REF, the permission as
GitHub sends it. The C<user> becomes a L<Ghojo::Type::User>. It warns
about each key that is not a collaborator permission field and leaves
it out. If HASH_REF does not have one of C<permission>, C<role_name>,
or C<user>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * permission

A string. The person's base permission: one of C<admin>, C<write>,
C<read>, or C<none>. A C<maintain> role shows up as C<write>, and a
C<triage> role as C<read>.

=item * role_name

A string. The name of the person's role, such as C<admin>,
C<maintain>, or C<triage>, or the name of a custom role.

=item * user

A L<Ghojo::Type::User>, or C<undef>. The collaborator, with their
C<permissions> and C<role_name> in this repository.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for collaborators

L<https://docs.github.com/en/rest/collaborators/collaborators?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<repository-collaborator-permission> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
