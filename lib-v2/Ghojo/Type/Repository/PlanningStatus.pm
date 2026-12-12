package Ghojo::Type::Repository::PlanningStatus;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		category
		id
		name
		);
	}

sub _required ( $class ) {
	qw(
		category
		id
		name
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

Ghojo::Type::Repository::PlanningStatus - a status an issue can have in a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::PlanningStatus;

	my $status = Ghojo::Type::Repository::PlanningStatus->new( {
		id       => 4,
		name     => 'In progress',
		category => 'started',
		} );

	say $status->name;      # In progress
	say $status->category;  # started

=head1 DESCRIPTION

This represents a planning status, one of the statuses you can give an
issue in a repository, such as C<Backlog> or C<In progress>, and the
stage of work it belongs to. Listing them with
C</repos/{owner}/{repo}/planning-statuses> returns a list of these, in
the order GitHub shows them. Issue statuses are in public preview.

It comes from these API schemas:

=over 4

=item * C<planning-status>

=back

=over 4

=item * new( HASH_REF )

Create a new planning status from HASH_REF, a planning status as GitHub
sends it. It warns about each key that is not a planning status field
and leaves it out. If HASH_REF does not have one of C<category>, C<id>,
or C<name>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * category

A string. The stage of work the status belongs to, such as C<backlog>,
C<planned>, C<started>, C<completed>, C<not_planned>, or C<duplicate>.
GitHub may add more. Unlike C<name>, this does not change.

=item * id

An integer. The planning status's ID, which does not change.

=item * name

A string. The name GitHub shows for the status, such as
C<In progress>. It may change.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for planning statuses

L<https://docs.github.com/en/rest/repos/planning-statuses?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<planning-status> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
