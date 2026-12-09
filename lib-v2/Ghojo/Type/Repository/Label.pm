package Ghojo::Type::Repository::Label;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		archived_at
		archived_by
		color
		default
		description
		id
		name
		node_id
		url
		);
	}

sub _datetime_fields ( $class ) { qw(archived_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Label - a label in a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Label;

	my $label = Ghojo::Type::Repository::Label->new( {
		name        => 'bug',
		description => "Something isn't working",
		color       => 'f29513',
		} );

	say $label->name;   # bug
	say $label->color;  # f29513

=head1 DESCRIPTION

This represents a label, the tag that marks an issue or a pull request in a
repository. Each repository has its own set of labels, each with a name, a
color, and an optional description. A new repository starts with GitHub's
default labels, such as C<bug> and C<enhancement>.

Labels come from the C</repos/{owner}/{repo}/labels> endpoints, which list,
create, update, and delete a repository's labels, and from the issue and
pull request endpoints, which list the labels on each one.

It comes from these API schemas:

=over 4

=item * C<label>

=back

=over 4

=item * new( HASH_REF )

Create a new label from HASH_REF, a label as GitHub sends it. It warns
about each key that is not a label field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * archived_at

A L<Ghojo::Type::Value::DateTime>. When the label was archived, or
C<undef> if it has not been archived.

=item * archived_by

A L<Ghojo::Type::User>. The user who archived the label, or C<undef> if
it has not been archived.

=item * color

A string. The label's color as six hex digits, without the leading C<#>,
such as C<f29513>.

=item * default

A boolean. Whether this label is one of GitHub's default labels for a
new repository.

=item * description

A string. What the label is for, or C<undef> if it has no description.

=item * id

An integer. GitHub's unique identifier for the label.

=item * name

A string. The name of the label. A repository's label names are unique,
ignoring case.

=item * node_id

A string. GitHub's GraphQL identifier for the label.

=item * url

A URL. The API URL for the label.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::User>

=back

=head1 SEE ALSO

=over 4

=item * Managing labels

L<https://docs.github.com/en/issues/using-labels-and-milestones-to-track-work/managing-labels>

=item * The REST endpoints for labels

L<https://docs.github.com/en/rest/issues/labels?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<label> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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

__DATA__
{
  "id": 208045946,
  "node_id": "MDU6TGFiZWwyMDgwNDU5NDY=",
  "url": "https://api.github.com/repos/octocat/Hello-World/labels/bug",
  "name": "bug",
  "description": "Something isn't working",
  "color": "f29513",
  "default": true,
  "archived_at": null,
  "archived_by": null
}
