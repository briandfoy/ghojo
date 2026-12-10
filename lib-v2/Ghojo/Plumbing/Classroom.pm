package Ghojo::Plumbing::Classroom;
use v5.40;

my %Endpoints = (
	'classroom/get-a-classroom' => {
		method      => 'GET',
		path        => '/classrooms/{classroom_id}',
		stub        => true,
		parameters  => [
			{ name => 'classroom_id', in => 'path', type => 'integer', required => true },
			],
		success     => [],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Closed - Get a classroom',
		docs        => 'https://docs.github.com/rest/classroom/classroom?apiVersion=2026-03-10#closed---get-a-classroom',
		},
	'classroom/get-an-assignment' => {
		method      => 'GET',
		path        => '/assignments/{assignment_id}',
		stub        => true,
		parameters  => [
			{ name => 'assignment_id', in => 'path', type => 'integer', required => true },
			],
		success     => [],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Closed - Get an assignment',
		docs        => 'https://docs.github.com/rest/classroom/classroom?apiVersion=2026-03-10#closed---get-an-assignment',
		},
	'classroom/get-assignment-grades' => {
		method      => 'GET',
		path        => '/assignments/{assignment_id}/grades',
		stub        => true,
		parameters  => [
			{ name => 'assignment_id', in => 'path', type => 'integer', required => true },
			],
		success     => [],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Closed - Get assignment grades',
		docs        => 'https://docs.github.com/rest/classroom/classroom?apiVersion=2026-03-10#closed---get-assignment-grades',
		},
	'classroom/list-accepted-assignments-for-an-assignment' => {
		method      => 'GET',
		path        => '/assignments/{assignment_id}/accepted_assignments',
		stub        => true,
		parameters  => [
			{ name => 'assignment_id', in => 'path', type => 'integer', required => true },
			],
		success     => [],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Closed - List accepted assignments for an assignment',
		docs        => 'https://docs.github.com/rest/classroom/classroom?apiVersion=2026-03-10#closed---list-accepted-assignments-for-an-assignment',
		},
	'classroom/list-assignments-for-a-classroom' => {
		method      => 'GET',
		path        => '/classrooms/{classroom_id}/assignments',
		stub        => true,
		parameters  => [
			{ name => 'classroom_id', in => 'path', type => 'integer', required => true },
			],
		success     => [],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Closed - List assignments for a classroom',
		docs        => 'https://docs.github.com/rest/classroom/classroom?apiVersion=2026-03-10#closed---list-assignments-for-a-classroom',
		},
	'classroom/list-classrooms' => {
		method      => 'GET',
		path        => '/classrooms',
		stub        => true,
		parameters  => [],
		success     => [],
		pages       => false,
		list_key    => undef,
		media_types => [],
		returns     => undef,
		scopes      => [],
		summary     => 'Closed - List classrooms',
		docs        => 'https://docs.github.com/rest/classroom/classroom?apiVersion=2026-03-10#closed---list-classrooms',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Classroom - the closed GitHub Classroom operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Classroom;

	my $endpoint = Ghojo::Plumbing::Classroom->endpoints->{'classroom/get-a-classroom'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /classrooms/{classroom_id}

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<classroom/>: GitHub Classroom's classrooms, their assignments, the
assignments students accepted, and the grades. GitHub closed all of
these operations on August 28, 2026, when it shut down GitHub
Classroom; each one now answers only with a C<410 Gone> error.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</classrooms/{classroom_id}>.

=item * parameters

An array reference of the operation's parameters. Each is a hash
reference with the parameter's C<name>, where it goes (C<in>), its
C<type>, and whether it is C<required>.

=item * success

An array reference of the HTTP statuses that mean the operation
worked.

=item * pages

True if the response is a list that comes in pages.

=item * list_key

For a list that GitHub wraps in an object, the key that holds the
list. Otherwise C<undef>.

=item * media_types

An array reference of the media types the response can have. It is
empty for an operation that sends no body.

=item * returns

The L<Ghojo::Type> class of a successful response, C<boolean> for an
operation that answers yes or no with its status, or C<undef> for an
operation that sends no body.

=item * scopes

An array reference of the classic token scopes the operation needs.

=item * stub

True if Ghojo doesn't implement the operation yet. A stub has every
key a full entry has, and calling it returns a failure without sending
anything.

=item * summary

GitHub's one-line summary of the operation.

=item * docs

The URL of GitHub's documentation for the operation.

=back

=head2 Methods

=over 4

=item * endpoints

Returns the endpoint table, a hash reference of each C<operationId> to
its entry.

=cut

sub endpoints ( $class ) { \%Endpoints }

=back

=head2 Operations

=over 4

=item * classroom/get-a-classroom

C<GET /classrooms/{classroom_id}>. Get a classroom by its
C<classroom_id>. GitHub closed this operation when it shut down GitHub
Classroom, and it now answers only with C<410 Gone>. Not implemented
yet.

L<https://docs.github.com/rest/classroom/classroom?apiVersion=2026-03-10#closed---get-a-classroom>

=item * classroom/get-an-assignment

C<GET /assignments/{assignment_id}>. Get a classroom assignment by its
C<assignment_id>. GitHub closed this operation when it shut down
GitHub Classroom, and it now answers only with C<410 Gone>. Not
implemented yet.

L<https://docs.github.com/rest/classroom/classroom?apiVersion=2026-03-10#closed---get-an-assignment>

=item * classroom/get-assignment-grades

C<GET /assignments/{assignment_id}/grades>. Get the grades for a
classroom assignment. GitHub closed this operation when it shut down
GitHub Classroom, and it now answers only with C<410 Gone>. Not
implemented yet.

L<https://docs.github.com/rest/classroom/classroom?apiVersion=2026-03-10#closed---get-assignment-grades>

=item * classroom/list-accepted-assignments-for-an-assignment

C<GET /assignments/{assignment_id}/accepted_assignments>. List the
accepted assignments for a classroom assignment. GitHub closed this
operation when it shut down GitHub Classroom, and it now answers only
with C<410 Gone>. Not implemented yet.

L<https://docs.github.com/rest/classroom/classroom?apiVersion=2026-03-10#closed---list-accepted-assignments-for-an-assignment>

=item * classroom/list-assignments-for-a-classroom

C<GET /classrooms/{classroom_id}/assignments>. List the assignments
for a classroom. GitHub closed this operation when it shut down GitHub
Classroom, and it now answers only with C<410 Gone>. Not implemented
yet.

L<https://docs.github.com/rest/classroom/classroom?apiVersion=2026-03-10#closed---list-assignments-for-a-classroom>

=item * classroom/list-classrooms

C<GET /classrooms>. List the token user's classrooms. GitHub closed
this operation when it shut down GitHub Classroom, and it now answers
only with C<410 Gone>. Not implemented yet.

L<https://docs.github.com/rest/classroom/classroom?apiVersion=2026-03-10#closed---list-classrooms>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<classroom> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
