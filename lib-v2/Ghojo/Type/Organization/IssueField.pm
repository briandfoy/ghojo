package Ghojo::Type::Organization::IssueField;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		created_at
		data_type
		description
		id
		name
		node_id
		options
		updated_at
		visibility
		);
	}

sub _required ( $class ) {
	qw(
		data_type
		id
		name
		node_id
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

Ghojo::Type::Organization::IssueField - an organization's issue field

=head1 SYNOPSIS

	use Ghojo::Type::Organization::IssueField;

	my $field = Ghojo::Type::Organization::IssueField->new( {
		id         => 512,
		node_id    => 'IF_kwDNAd3NAZr',
		name       => 'Priority',
		data_type  => 'single_select',
		visibility => 'all',
		options    => [
			{ id => 1, name => 'High', color => 'red', priority => 1 },
			],
		} );

	say $field->name;       # Priority
	say $field->data_type;  # single_select

=head1 DESCRIPTION

This represents an issue field, a custom attribute that an
organization defines so its issues can carry structured data, such as
a priority or a due date.

GitHub sends it from C</orgs/{org}/issue-fields>, which lists an
organization's issue fields or creates one, and from
C</orgs/{org}/issue-fields/{issue_field_id}>, which updates one.

It comes from these API schemas:

=over 4

=item * C<issue-field>

=back

=over 4

=item * new( HASH_REF )

Create a new issue field from HASH_REF, an issue field as GitHub sends
it. It warns about each key that is not an issue field field and
leaves it out. If HASH_REF does not have one of C<data_type>, C<id>,
C<name>, or C<node_id>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the issue field was created.

=item * data_type

One of C<text>, C<date>, C<single_select>, C<multi_select>, or
C<number>. The kind of value the issue field holds.

=item * description

A string. The issue field's description, or C<undef> if it has none.

=item * id

An integer. The issue field's ID.

=item * name

A string. The issue field's name, such as C<Priority>.

=item * node_id

A string. The issue field's ID in GitHub's GraphQL API.

=item * options

An array reference of hash references, or C<undef>. The choices for a
C<single_select> or C<multi_select> field, each with the keys C<id>,
C<name>, C<description>, C<color> (one of C<gray>, C<blue>, C<green>,
C<yellow>, C<orange>, C<red>, C<pink>, or C<purple>, or C<undef>),
C<priority> (an integer that orders the choices, or C<undef>),
C<created_at>, and C<updated_at>. The timestamps in an option are
strings.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the issue field was last
updated.

=item * visibility

One of C<organization_members_only> or C<all>. Who can see the issue
field: C<organization_members_only> is the organization's members and
the collaborators on the repository the field is read through, and
C<all> is everyone who can see the issues. When you create or update
an issue field, use C<restricted> for C<organization_members_only>;
GitHub still sends back C<organization_members_only>.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * Managing issue fields in an organization

L<https://docs.github.com/issues/tracking-your-work-with-issues/using-issues/managing-issue-fields-in-an-organization>

=item * The REST endpoints for issue fields

L<https://docs.github.com/en/rest/orgs/issue-fields?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<issue-field> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
