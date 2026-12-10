package Ghojo::Type::Repository::Milestone;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		closed_at
		closed_issues
		created_at
		creator
		description
		due_on
		html_url
		id
		labels_url
		node_id
		number
		open_issues
		state
		title
		updated_at
		url
		);
	}

sub _user_fields ( $class ) { qw(creator) }

sub _datetime_fields ( $class ) { qw(closed_at created_at due_on updated_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Milestone - a milestone in a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Milestone;

	my $milestone = Ghojo::Type::Repository::Milestone->new( {
		number => 1,
		title  => 'v1.0',
		state  => 'open',
		due_on => '2012-10-09T23:39:01Z',
		} );

	say $milestone->title;           # v1.0
	say $milestone->due_on->moment;  # 2012-10-09T23:39:01Z

=head1 DESCRIPTION

This represents a milestone, a named goal in a repository that groups
issues and pull requests, often with a due date. GitHub tracks how many
of its issues are open and closed.

Milestones come from the C</repos/{owner}/{repo}/milestones>
endpoints, which list, get, create, update, and delete a repository's
milestones. An issue's C<milestone> holds one too.

It comes from these API schemas:

=over 4

=item * C<milestone>

=item * C<nullable-milestone>

=back

=over 4

=item * new( HASH_REF )

Create a new milestone from HASH_REF, a milestone as GitHub sends it.
It warns about each key that is not a milestone field and leaves it
out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * closed_at

A L<Ghojo::Type::Value::DateTime>. When the milestone was closed, or
C<undef> if it is open.

=item * closed_issues

An integer. How many of the milestone's issues are closed.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the milestone was created.

=item * creator

A L<Ghojo::Type::User>. The person who created the milestone.

=item * description

A string. What the milestone is for, or C<undef> if it has no
description.

=item * due_on

A L<Ghojo::Type::Value::DateTime>. When the milestone is due, or
C<undef> if it has no due date.

=item * html_url

A URL. The web page for the milestone.

=item * id

An integer. GitHub's unique identifier for the milestone.

=item * labels_url

A URL. The API URL for the labels on the milestone's issues.

=item * node_id

A string. GitHub's GraphQL identifier for the milestone.

=item * number

An integer. The milestone's number, unique within its repository. The
milestone endpoints use it to name the milestone, and an issue uses it
to join the milestone.

=item * open_issues

An integer. How many of the milestone's issues are open.

=item * state

A string. C<open> or C<closed>.

=item * title

A string. The milestone's title, such as C<v1.0>.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the milestone last changed.

=item * url

A URL. The API URL for the milestone.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::User>

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * About milestones

L<https://docs.github.com/en/issues/using-labels-and-milestones-to-track-work/about-milestones>

=item * The REST endpoints for milestones

L<https://docs.github.com/en/rest/issues/milestones?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<milestone> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
