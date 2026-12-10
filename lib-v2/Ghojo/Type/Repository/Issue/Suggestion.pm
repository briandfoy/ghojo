package Ghojo::Type::Repository::Issue::Suggestion;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		action
		actor_id
		confidence
		created_at
		id
		issue_event_id
		issue_id
		rationale
		resolved_by
		state
		target_id
		target_value
		updated_at
		);
	}

sub _required ( $class ) { $class->_accepts }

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

Ghojo::Type::Repository::Issue::Suggestion - a change an agent proposes for an issue

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Issue::Suggestion;

	my $suggestion = Ghojo::Type::Repository::Issue::Suggestion->new( {
		id             => 12,
		issue_id       => 4567,
		action         => 'add_label',
		state          => 'approved',
		target_id      => 208045946,
		target_value   => undef,
		rationale      => 'This looks like a bug report.',
		confidence     => 'HIGH',
		actor_id       => 41898282,
		issue_event_id => 6430295168,
		resolved_by    => 583231,
		created_at     => '2026-06-01T14:20:00Z',
		updated_at     => '2026-06-01T15:05:00Z',
		} );

	say $suggestion->action;  # add_label
	say $suggestion->state;   # approved

=head1 DESCRIPTION

This represents a change to an issue that an agent proposes and that a
maintainer approves or dismisses, such as adding a label or closing
the issue. Approving or dismissing a suggestion with
C</repos/{owner}/{repo}/issues/{issue_number}/suggestions/{suggestion_id}>
returns one of these.

It comes from these API schemas:

=over 4

=item * C<issue-suggestion>

=back

=over 4

=item * new( HASH_REF )

Create a new issue suggestion from HASH_REF, a suggestion as GitHub
sends it. It warns about each key that is not a suggestion field and
leaves it out. If HASH_REF does not have every field listed below, it
warns and returns nothing. A field may be C<undef> where this page
says so, but it must be there.

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * action

One of C<set_type>, C<add_label>, C<add_field>, C<add_assignee>, or
C<close_issue>. The kind of change proposed.

=item * actor_id

An integer, or C<undef>. The ID of the actor that proposed the
suggestion.

=item * confidence

One of C<LOW>, C<MEDIUM>, or C<HIGH>, or C<undef>. How sure the actor
is of the suggestion.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the suggestion was made.

=item * id

An integer. The suggestion's ID.

=item * issue_event_id

An integer, or C<undef>. The ID of the timeline event that approving
the suggestion made.

=item * issue_id

An integer. The ID of the issue the suggestion is for.

=item * rationale

A string, or C<undef>. The reason the actor gave for the suggestion.

=item * resolved_by

An integer, or C<undef>. The ID of the user who approved or dismissed
the suggestion.

=item * state

One of C<pending>, C<applied>, C<approved>, C<dismissed>, C<replaced>,
or C<invalidated>. Where the suggestion is in its life.

=item * target_id

An integer, or C<undef>. The ID of the thing the change is about: an
issue type, label, field, assignee, or duplicate issue.

=item * target_value

A string, number, boolean, array reference of strings, or C<undef>.
The proposed value. A suggestion for a field that takes several
values has an array reference.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the suggestion last changed.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for issues

L<https://docs.github.com/en/rest/issues/issues?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<issue-suggestion> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
