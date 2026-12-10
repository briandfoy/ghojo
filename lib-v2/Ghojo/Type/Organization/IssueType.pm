package Ghojo::Type::Organization::IssueType;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		color
		created_at
		description
		id
		is_enabled
		name
		node_id
		updated_at
		);
	}

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::IssueType - an issue type

=head1 SYNOPSIS

	use Ghojo::Type::Organization::IssueType;

	my $type = Ghojo::Type::Organization::IssueType->new( {
		id          => 410,
		name        => 'Task',
		description => 'A specific piece of work',
		color       => 'yellow',
		is_enabled  => 1,
		} );

	say $type->name;    # Task
	say $type->color;   # yellow

=head1 DESCRIPTION

This represents an issue type, such as C<Bug>, C<Feature>, or C<Task>,
which an organization defines for the issues in its repositories. Each
issue can have one.

GitHub sends it from C</orgs/{org}/issue-types>, which lists an
organization's issue types or creates one, and from
C</orgs/{org}/issue-types/{issue_type_id}>, which updates one. An issue
that has a type sends it in its C<type> field.

It comes from these API schemas:

=over 4

=item * C<issue-type>

=back

=over 4

=item * new( HASH_REF )

Create a new issue type from HASH_REF, an issue type as GitHub sends
it. It warns about each key that is not an issue type field and leaves
it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * color

A string. The color GitHub shows the type in: C<gray>, C<blue>,
C<green>, C<yellow>, C<orange>, C<red>, C<pink>, or C<purple>, or
C<undef> if it has none.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the type was created.

=item * description

A string. The type's description, or C<undef> if it has none.

=item * id

An integer. The type's ID.

=item * is_enabled

A boolean. Whether people can give the type to issues.

=item * name

A string. The type's name, such as C<Bug>.

=item * node_id

A string. The type's ID in GitHub's GraphQL API.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the type was last updated.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * Managing issue types in an organization

L<https://docs.github.com/en/issues/tracking-your-work-with-issues/configuring-issues/managing-issue-types-in-an-organization>

=item * The REST endpoints for issue types

L<https://docs.github.com/en/rest/orgs/issue-types?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<issue-type> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
