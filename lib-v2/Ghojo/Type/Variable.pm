package Ghojo::Type::Variable;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		created_at
		name
		selected_repositories_url
		updated_at
		value
		visibility
		);
	}

sub _required ( $class ) {
	qw(
		created_at
		name
		updated_at
		value
		);
	}

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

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

Ghojo::Type::Variable - an Actions variable

=head1 SYNOPSIS

	use Ghojo::Type::Variable;

	my $variable = Ghojo::Type::Variable->new( {
		name       => 'USERNAME',
		value      => 'octocat',
		created_at => '2019-01-24T22:45:36Z',
		updated_at => '2019-01-24T22:45:36Z',
		} );

	say $variable->name;   # USERNAME
	say $variable->value;  # octocat

=head1 DESCRIPTION

This represents a variable that GitHub Actions workflows, or agents,
can read. A variable belongs to an organization, a repository, or a
repository's environment. Which fields have values depends on where
it comes from:

=over 4

=item * A repository or environment variable

This has C<name>, C<value>, C<created_at>, and C<updated_at>.

=item * An organization variable

This has everything a repository variable has, plus C<visibility>,
and C<selected_repositories_url> when it is visible to selected
repositories.

=back

It comes from these API schemas:

=over 4

=item * C<actions-variable>

=item * C<organization-actions-variable>

=back

=over 4

=item * new( HASH_REF )

Create a new variable from HASH_REF, a variable as GitHub sends it. It
warns about each key that is not a variable field and leaves it out.
If HASH_REF does not have one of C<created_at>, C<name>,
C<updated_at>, or C<value>, it warns and returns nothing. It does not
require C<visibility>, because only an organization variable has it.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the variable was created.

=item * name

A string. The name of the variable, such as C<USERNAME>.

=item * selected_repositories_url

A URL. The API URL that lists the repositories that can use an
organization variable, such as
C<https://api.github.com/organizations/org/variables/USERNAME/repositories>.
Only in an organization variable.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the variable last changed.

=item * value

A string. The value of the variable, such as C<octocat>.

=item * visibility

One of C<all>, C<private>, or C<selected>. Which repositories in the
organization can use the variable: all of them, the private ones, or
the ones selected for it. Only in an organization variable.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub Actions variables

L<https://docs.github.com/en/rest/actions/variables?apiVersion=2026-03-10>

=item * The REST endpoints for agent variables

L<https://docs.github.com/en/rest/agents/variables?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions-variable> and C<organization-actions-variable> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
