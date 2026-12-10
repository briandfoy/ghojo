package Ghojo::Type::Search::TopicResultItem;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		aliases
		created_at
		created_by
		curated
		description
		display_name
		featured
		logo_url
		name
		related
		released
		repository_count
		score
		short_description
		text_matches
		updated_at
		);
	}

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Search::TopicResultItem - a topic that matched a topic search

=head1 SYNOPSIS

	use Ghojo::Type::Search::TopicResultItem;

	my $item = Ghojo::Type::Search::TopicResultItem->new( {
		name         => 'perl',
		display_name => 'Perl',
		score        => 1,
		} );

	say $item->display_name;  # Perl

=head1 DESCRIPTION

This represents one topic, a word that people use to label
repositories, that matched a topic search, with how well it matched.
The C</search/topics> endpoint sends a list of them.

It comes from these API schemas:

=over 4

=item * C<topic-search-result-item>

=back

=over 4

=item * new( HASH_REF )

Create a new topic search result from HASH_REF, one item as GitHub
sends it. It warns about each key that is not a topic search result
field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * aliases

A list of hashes, one for each other name of the topic, each with a
C<topic_relation> hash of C<id>, C<name>, C<topic_id>, and
C<relation_type>, or C<undef>.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the topic was created.

=item * created_by

A string. Who created the thing the topic names, or C<undef>.

=item * curated

A boolean. Whether GitHub curates the topic.

=item * description

A string. A long description of the topic, or C<undef>.

=item * display_name

A string. The topic's display name, such as C<Perl>, or C<undef>.

=item * featured

A boolean. Whether GitHub features the topic.

=item * logo_url

A URL. The topic's logo, or C<undef>.

=item * name

A string. The topic's name, such as C<perl>.

=item * related

A list of hashes, one for each related topic, each with a
C<topic_relation> hash of C<id>, C<name>, C<topic_id>, and
C<relation_type>, or C<undef>.

=item * released

A string. When the thing the topic names was released, or C<undef>.

=item * repository_count

An integer. How many repositories have the topic, or C<undef>.

=item * score

A number. How well the topic matched the query.

=item * short_description

A string. A short description of the topic, or C<undef>.

=item * text_matches

A list of hashes, one for each matching fragment, each with
C<object_url>, C<object_type>, C<property>, C<fragment>, and
C<matches>. GitHub sends it only when the request asks for the
C<text-match> media type.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the topic last changed.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * Searching topics

L<https://docs.github.com/en/search-github/searching-on-github/searching-topics>

=item * The REST endpoints for search

L<https://docs.github.com/en/rest/search/search?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<topic-search-result-item> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
