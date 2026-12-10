package Ghojo::Type::Project::View;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		created_at
		creator
		filter
		group_by
		html_url
		id
		layout
		name
		node_id
		number
		project_url
		sort_by
		updated_at
		vertical_group_by
		visible_fields
		);
	}

sub _required ( $class ) {
	qw(
		created_at
		creator
		group_by
		html_url
		id
		layout
		name
		node_id
		number
		project_url
		sort_by
		updated_at
		vertical_group_by
		visible_fields
		);
	}

sub _user_fields ( $class ) { qw(creator) }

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

Ghojo::Type::Project::View - a view in a project

=head1 SYNOPSIS

	use Ghojo::Type::Project::View;

	my $view = Ghojo::Type::Project::View->new( {
		id                => 1,
		number            => 1,
		name              => 'Sprint Board',
		layout            => 'board',
		node_id           => 'PVTV_lADOANN5s84ACbL0zgBueEI',
		project_url       => 'https://api.github.com/orgs/octocat/projectsV2/1',
		html_url          => 'https://github.com/orgs/octocat/projects/1/views/1',
		creator           => { login => 'octocat', id => 1 },
		created_at        => '2022-04-28T12:00:00Z',
		updated_at        => '2022-04-28T12:00:00Z',
		visible_fields    => [ 123, 456 ],
		sort_by           => [ [ 123, 'asc' ] ],
		group_by          => [],
		vertical_group_by => [ 456 ],
		} );

	say $view->name;    # Sprint Board
	say $view->layout;  # board

=head1 DESCRIPTION

This represents a view in a project, such as a table, a board, or a
roadmap. Creating a view in an organization's or a user's project
returns one of these.

It comes from these API schemas:

=over 4

=item * C<projects-v2-view>

=back

=over 4

=item * new( HASH_REF )

Create a new view from HASH_REF, a view as GitHub sends it. It warns
about each key that is not a view field and leaves it out. If
HASH_REF does not have one of C<id>, C<number>, C<name>, C<layout>,
C<node_id>, C<project_url>, C<html_url>, C<creator>, C<created_at>,
C<updated_at>, C<visible_fields>, C<sort_by>, C<group_by>, or
C<vertical_group_by>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the view was created.

=item * creator

A L<Ghojo::Type::User>. The user who created the view.

=item * filter

A string, or C<undef>. The filter query for the view, such as
C<is:issue is:open>.

=item * group_by

An array reference of integers. The IDs of the fields that group the
items in rows.

=item * html_url

A URL. The web page for the view.

=item * id

An integer. The view's ID.

=item * layout

One of C<table>, C<board>, or C<roadmap>. The view's layout.

=item * name

A string. The name of the view.

=item * node_id

A string. The node ID of the view.

=item * number

An integer. The number of the view within its project.

=item * project_url

A URL. The API URL of the project that holds the view.

=item * sort_by

An array reference of two-element array references, each a field ID
and a direction, C<asc> or C<desc>, applied in order.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the view was last updated.

=item * vertical_group_by

An array reference of integers. The IDs of the fields that make the
columns of a board.

=item * visible_fields

An array reference of integers. The IDs of the fields the view shows.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for project views

L<https://docs.github.com/en/rest/projects/views?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<projects-v2-view> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
