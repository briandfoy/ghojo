package Ghojo::Type::Search::CodeResultItem;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		file_size
		git_url
		html_url
		language
		last_modified_at
		line_numbers
		name
		path
		repository
		score
		sha
		text_matches
		url
		);
	}

sub _repository_fields ( $class ) { qw(repository) }

sub _datetime_fields ( $class ) { qw(last_modified_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Search::CodeResultItem - a file that matched a code search

=head1 SYNOPSIS

	use Ghojo::Type::Search::CodeResultItem;

	my $item = Ghojo::Type::Search::CodeResultItem->new( {
		name  => 'Ghojo.pm',
		path  => 'lib/Ghojo.pm',
		score => 1,
		} );

	say $item->path;  # lib/Ghojo.pm

=head1 DESCRIPTION

This represents one file that matched a code search, with the
repository it is in and how well it matched. The C</search/code>
endpoint sends a list of them.

It comes from these API schemas:

=over 4

=item * C<code-search-result-item>

=back

=over 4

=item * new( HASH_REF )

Create a new code search result from HASH_REF, one item as GitHub sends
it. It warns about each key that is not a code search result field and
leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * file_size

An integer. The size of the file in bytes.

=item * git_url

A URL. The API URL of the file's git blob.

=item * html_url

A URL. The file's web page.

=item * language

A string. The file's programming language, or C<undef>.

=item * last_modified_at

A L<Ghojo::Type::Value::DateTime>. When the file last changed.

=item * line_numbers

A list of strings, each a range of matching lines, such as C<73..77>.

=item * name

A string. The file's name.

=item * path

A string. The file's path in the repository.

=item * repository

A L<Ghojo::Type::Repository>. The repository the file is in.

=item * score

A number. How well the file matched the query.

=item * sha

A string. The SHA of the file's git blob.

=item * text_matches

A list of hashes, one for each matching fragment, each with
C<object_url>, C<object_type>, C<property>, C<fragment>, and
C<matches>. GitHub sends it only when the request asks for the
C<text-match> media type.

=item * url

A URL. The API URL of the file's contents.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository>

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * Searching code

L<https://docs.github.com/en/search-github/searching-on-github/searching-code>

=item * The REST endpoints for search

L<https://docs.github.com/en/rest/search/search?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<code-search-result-item> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
