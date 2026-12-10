package Ghojo::Type::Search::CommitResultItem;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		author
		comments_url
		commit
		committer
		html_url
		node_id
		parents
		repository
		score
		sha
		text_matches
		url
		);
	}

sub _user_fields ( $class ) { qw(author) }

sub _repository_fields ( $class ) { qw(repository) }

=encoding utf8

=head1 NAME

Ghojo::Type::Search::CommitResultItem - a commit that matched a commit search

=head1 SYNOPSIS

	use Ghojo::Type::Search::CommitResultItem;

	my $item = Ghojo::Type::Search::CommitResultItem->new( {
		sha   => 'bb4cc8d3b2e14b3af5df699876dd4ff3acd00b7f',
		score => 1,
		} );

	say $item->sha;  # bb4cc8d3b2e14b3af5df699876dd4ff3acd00b7f

=head1 DESCRIPTION

This represents one commit that matched a commit search, with the
repository it is in and how well it matched. The C</search/commits>
endpoint sends a list of them.

It comes from these API schemas:

=over 4

=item * C<commit-search-result-item>

=back

=over 4

=item * new( HASH_REF )

Create a new commit search result from HASH_REF, one item as GitHub
sends it. It warns about each key that is not a commit search result
field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * author

A L<Ghojo::Type::User>. The GitHub account matched to the commit's
author, or C<undef> if GitHub matched none.

=item * comments_url

A URL. The API URL for the commit's comments.

=item * commit

A hash, git's half of the record: C<author> (with C<name>, C<email>,
and C<date>), C<committer> (the same, or C<undef>), C<message>,
C<tree> (with C<sha> and C<url>), C<comment_count>, C<url>, and
sometimes C<verification>.

=item * committer

A hash with the committer's C<name>, C<email>, and C<date> as git
recorded them, or C<undef>.

=item * html_url

A URL. The commit's web page.

=item * node_id

A string. GitHub's GraphQL identifier for the commit.

=item * parents

A list of hashes, one for each parent commit, each with C<sha>,
C<url>, and C<html_url>.

=item * repository

A L<Ghojo::Type::Repository>. The repository the commit is in.

=item * score

A number. How well the commit matched the query.

=item * sha

A string. The commit's SHA.

=item * text_matches

A list of hashes, one for each matching fragment, each with
C<object_url>, C<object_type>, C<property>, C<fragment>, and
C<matches>. GitHub sends it only when the request asks for the
C<text-match> media type.

=item * url

A URL. The API URL for the commit.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository>

=item * L<Ghojo::Type::User>

=back

=head1 SEE ALSO

=over 4

=item * Searching commits

L<https://docs.github.com/en/search-github/searching-on-github/searching-commits>

=item * The REST endpoints for search

L<https://docs.github.com/en/rest/search/search?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<commit-search-result-item> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
