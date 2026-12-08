package Ghojo::Type::Project::Item;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		archived_at
		content
		content_node_id
		content_type
		created_at
		creator
		fields
		id
		item_url
		node_id
		project_node_id
		project_url
		updated_at
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Project::Item - an item in a project

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<projects-v2-item>

=item * C<projects-v2-item-simple>

=item * C<projects-v2-item-with-content>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * archived_at

A timestamp. The time when the item was archived.

=item * content

A L<Ghojo::Type::Repository::Issue> or a L<Ghojo::Type::Repository::PullRequest> or an object. The content represented by the item. Not in C<projects-v2-item>.

=item * content_node_id

A string. The node ID of the content represented by this item. Only in C<projects-v2-item>.

=item * content_type

One of C<Issue>, C<PullRequest>, C<DraftIssue>. The type of content tracked in a project item.

=item * created_at

A timestamp. The time when the item was created.

=item * creator

A L<Ghojo::Type::User>. A GitHub user.

=item * fields

A list of object. The fields and values associated with this item. Only in C<projects-v2-item-with-content>.

=item * id

A number. The unique identifier of the project item.

=item * item_url

A URL. The URL of the item in the project. Not in C<projects-v2-item>.

=item * node_id

A string. The node ID of the project item.

=item * project_node_id

A string. The node ID of the project that contains this item. Only in C<projects-v2-item>.

=item * project_url

A URL. The URL of the project this item belongs to. Not in C<projects-v2-item>.

=item * updated_at

A timestamp. The time when the item was last updated.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository::Issue>

=item * L<Ghojo::Type::Repository::PullRequest>

=item * L<Ghojo::Type::User>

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
