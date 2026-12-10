package Ghojo::Type::Repository::Issue::FieldValue;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		data_type
		issue_field_id
		issue_field_name
		multi_select_options
		node_id
		single_select_option
		value
		);
	}

sub _required ( $class ) {
	qw(
		data_type
		issue_field_id
		node_id
		value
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

Ghojo::Type::Repository::Issue::FieldValue - the value of an issue field on an issue

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Issue::FieldValue;

	my $value = Ghojo::Type::Repository::Issue::FieldValue->new( {
		issue_field_id   => 2,
		issue_field_name => 'Priority',
		node_id          => 'IFSS_SADMS',
		data_type        => 'single_select',
		value            => 1,
		} );

	say $value->issue_field_name;  # Priority
	say $value->data_type;         # single_select

=head1 DESCRIPTION

This represents the value one issue field has on one issue. An
organization defines its issue fields, and each issue in its
repositories can have a value for each one. Adding issue field values
with C</repos/{owner}/{repo}/issues/{issue_number}/issue-field-values>
returns a list of these, one for each field that has a value on the
issue after the change.

It comes from these API schemas:

=over 4

=item * C<issue-field-value>

=back

=over 4

=item * new( HASH_REF )

Create a new issue field value from HASH_REF, an issue field value as
GitHub sends it. It warns about each key that is not an issue field
value field and leaves it out. If HASH_REF does not have one of
C<data_type>, C<issue_field_id>, C<node_id>, or C<value>, it warns and
returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * data_type

One of C<text>, C<single_select>, C<multi_select>, C<number>, or
C<date>. The kind of value the issue field holds.

=item * issue_field_id

An integer. The ID of the issue field.

=item * issue_field_name

A string. The name of the issue field, such as C<Priority>.

=item * multi_select_options

An array reference of hash references, or C<undef>. The options chosen
in a C<multi_select> field, each with the keys C<id>, C<name> (such as
C<High>), and C<color> (such as C<red>).

=item * node_id

A string. The GraphQL node ID of the issue field value.

=item * single_select_option

A hash reference, or C<undef>. The option chosen in a C<single_select>
field, with the keys C<id>, C<name> (such as C<High>), and C<color>
(such as C<red>). Only a C<single_select> field has it.

=item * value

A string or a number, or C<undef>. The value of the field on the
issue, such as C<2025-12-25> for a C<date> field or C<42> for a
C<number> field.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for issue field values

L<https://docs.github.com/en/rest/issues/issue-field-values?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<issue-field-value> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
