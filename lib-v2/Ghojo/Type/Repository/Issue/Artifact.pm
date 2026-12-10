package Ghojo::Type::Repository::Issue::Artifact;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		body
		body_html
		created_at
		creator
		description
		html_url
		id
		name
		number
		type
		updated_at
		updated_by_actor
		);
	}

sub _required ( $class ) {
	qw(
		body
		body_html
		created_at
		creator
		description
		id
		name
		number
		type
		updated_at
		updated_by_actor
		);
	}

sub _user_fields ( $class ) { qw(creator updated_by_actor) }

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

Ghojo::Type::Repository::Issue::Artifact - a named piece of content attached to an issue

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Issue::Artifact;

	my $artifact = Ghojo::Type::Repository::Issue::Artifact->new( {
		id               => 42,
		number           => 1,
		type             => 'generic',
		name             => 'Research notes',
		body             => "## Findings\n\nThe API supports issue artifacts.",
		body_html        => "<h2>Findings</h2>\n<p>The API supports issue artifacts.</p>",
		description      => 'The API supports issue artifacts.',
		creator          => { login => 'octocat', id => 1 },
		updated_by_actor => { login => 'octocat', id => 1 },
		created_at       => '2026-09-21T15:00:00Z',
		updated_at       => '2026-09-21T15:00:00Z',
		} );

	say $artifact->name;            # Research notes
	say $artifact->creator->login;  # octocat

=head1 DESCRIPTION

This represents an issue artifact, a named, typed piece of content,
such as notes or a plan, that people and agents attach to an issue.
Each artifact has a number unique within its issue. Creating one with
C</repos/{owner}/{repo}/issues/{issue_number}/artifacts> returns one of
these.

It comes from these API schemas:

=over 4

=item * C<issue-artifact>

=back

=over 4

=item * new( HASH_REF )

Create a new issue artifact from HASH_REF, an issue artifact as GitHub
sends it. It warns about each key that is not an issue artifact field
and leaves it out. If HASH_REF does not have one of C<body>,
C<body_html>, C<created_at>, C<creator>, C<description>, C<id>,
C<name>, C<number>, C<type>, C<updated_at>, or C<updated_by_actor>, it
warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * body

A string. The artifact's content. For an C<embedded_html> artifact,
this is the HTML source.

=item * body_html

A string, or C<undef>. The content rendered as HTML. This is C<undef>
when GitHub skipped the rendering or it took too long; C<body> still
has the content.

=item * created_at

A L<Ghojo::Type::Value::DateTime>, or C<undef>. When the artifact was
created.

=item * creator

A L<Ghojo::Type::User>, or C<undef>. The user or integration that
created the artifact. It has only C<login> and C<id>.

=item * description

A string. A short summary of the artifact that GitHub generates.

=item * html_url

A string. The URL of the artifact on its issue's web page.

=item * id

An integer. The artifact's ID, unique across GitHub.

=item * name

A string. The name of the artifact, such as C<Research notes>.

=item * number

An integer. The artifact's number within its issue.

=item * type

A string. The kind of artifact: C<generic> (a Markdown document),
C<link> (a named link), C<plan> (a Markdown plan), or C<embedded_html>
(an HTML document).

=item * updated_at

A L<Ghojo::Type::Value::DateTime>, or C<undef>. When the artifact was
last updated.

=item * updated_by_actor

A L<Ghojo::Type::User>, or C<undef>. The user or integration that last
updated the artifact. It has only C<login> and C<id>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for issue artifacts

L<https://docs.github.com/en/rest/issues/artifacts?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<issue-artifact> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
