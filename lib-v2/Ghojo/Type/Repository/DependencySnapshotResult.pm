package Ghojo::Type::Repository::DependencySnapshotResult;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		created_at
		id
		message
		result
		);
	}

sub _required ( $class ) {
	qw(
		created_at
		id
		message
		result
		);
	}

sub _datetime_fields ( $class ) { qw(created_at) }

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

Ghojo::Type::Repository::DependencySnapshotResult - the result of submitting a dependency snapshot

=head1 SYNOPSIS

	use Ghojo::Type::Repository::DependencySnapshotResult;

	my $snapshot = Ghojo::Type::Repository::DependencySnapshotResult->new( {
		id         => 12345,
		created_at => '2018-05-04T01:14:52Z',
		result     => 'SUCCESS',
		message    => 'Dependency results for the repo have been successfully updated.',
		} );

	say $snapshot->id;      # 12345
	say $snapshot->result;  # SUCCESS

=head1 DESCRIPTION

This represents what GitHub says after you submit a snapshot of a
repository's dependencies to the dependency graph. Creating one with
C</repos/{owner}/{repo}/dependency-graph/snapshots> returns one of
these.

It comes from these API schemas:

=over 4

=item * the unnamed C<201> response of C<dependency-graph/create-repository-snapshot>

=back

=over 4

=item * new( HASH_REF )

Create a new snapshot result from HASH_REF, a snapshot result as
GitHub sends it. It warns about each key that is not a snapshot result
field and leaves it out. If HASH_REF does not have one of
C<created_at>, C<id>, C<message>, or C<result>, it warns and returns
nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When GitHub made the snapshot. If
GitHub sends something that is not a date and time, this is that
string.

=item * id

An integer. The ID of the snapshot.

=item * message

A string. More about the result, such as why the dependencies were
not updated.

=item * result

One of C<SUCCESS>, C<ACCEPTED>, or C<INVALID>. C<SUCCESS> means GitHub
made the snapshot and updated the repository's dependencies.
C<ACCEPTED> means GitHub made the snapshot but did not update the
dependencies. C<INVALID> means the snapshot was malformed.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for dependency submission

L<https://docs.github.com/en/rest/dependency-graph/dependency-submission?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the response of C<dependency-graph/create-repository-snapshot> in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
