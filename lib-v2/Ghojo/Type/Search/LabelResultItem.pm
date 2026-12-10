package Ghojo::Type::Search::LabelResultItem;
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
		score
		text_matches
		url
		);
	}

sub _user_fields ( $class ) { qw(archived_by) }

sub _datetime_fields ( $class ) { qw(archived_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Search::LabelResultItem - a label that matched a label search

=head1 SYNOPSIS

	use Ghojo::Type::Search::LabelResultItem;

	my $item = Ghojo::Type::Search::LabelResultItem->new( {
		name  => 'bug',
		color => 'f29513',
		score => 1,
		} );

	say $item->name;  # bug

=head1 DESCRIPTION

This represents one label in a repository that matched a label search,
with how well it matched. The C</search/labels> endpoint sends a list
of them.

It comes from these API schemas:

=over 4

=item * C<label-search-result-item>

=back

=over 4

=item * new( HASH_REF )

Create a new label search result from HASH_REF, one item as GitHub
sends it. It warns about each key that is not a label search result
field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * archived_at

A L<Ghojo::Type::Value::DateTime>. When the label was archived, or
C<undef> if it has not been.

=item * archived_by

A L<Ghojo::Type::User>. The person who archived the label, or C<undef>
if it has not been archived.

=item * color

A string. The label's color as six hexadecimal digits, such as
C<f29513>.

=item * default

A boolean. Whether the label is one of GitHub's default labels.

=item * description

A string. The label's description, or C<undef>.

=item * id

An integer. GitHub's unique identifier for the label.

=item * name

A string. The label's name.

=item * node_id

A string. GitHub's GraphQL identifier for the label.

=item * score

A number. How well the label matched the query.

=item * text_matches

A list of hashes, one for each matching fragment, each with
C<object_url>, C<object_type>, C<property>, C<fragment>, and
C<matches>. GitHub sends it only when the request asks for the
C<text-match> media type.

=item * url

A URL. The API URL for the label.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::User>

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for search

L<https://docs.github.com/en/rest/search/search?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<label-search-result-item> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
