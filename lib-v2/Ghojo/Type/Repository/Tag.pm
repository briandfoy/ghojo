package Ghojo::Type::Repository::Tag;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		commit
		name
		node_id
		tarball_url
		zipball_url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Tag - a tag in a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Tag;

	my $tag = Ghojo::Type::Repository::Tag->new( {
		name   => 'v0.1',
		commit => {
			sha => 'c5b97d5ae6c19d5c5df71a34c7fbeeda2479ccbc',
			url => 'https://api.github.com/repos/octocat/Hello-World/commits/c5b97d5ae6c19d5c5df71a34c7fbeeda2479ccbc',
			},
		} );

	say $tag->name;            # v0.1
	say $tag->commit->{sha};   # c5b97d5ae6c19d5c5df71a34c7fbeeda2479ccbc

=head1 DESCRIPTION

This represents a git tag in a repository, by its name and the commit
it points to, with links to download the repository at that tag.

Tags come from the C</repos/{owner}/{repo}/tags> endpoint, which lists
a repository's tags. The git tag object of an annotated tag, with its
message and tagger, is L<Ghojo::Type::Repository::GitTag>.

It comes from these API schemas:

=over 4

=item * C<tag>

=back

=over 4

=item * new( HASH_REF )

Create a new tag from HASH_REF, a tag as GitHub sends it. It warns
about each key that is not a tag field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * commit

A hash reference of the commit the tag points to, with its C<sha> and
its API C<url>.

=item * name

A string. The tag's name, such as C<v0.1>.

=item * node_id

A string. GitHub's GraphQL identifier for the tag.

=item * tarball_url

A URL. Where to download the repository at the tag as a tar archive.

=item * zipball_url

A URL. Where to download the repository at the tag as a zip archive.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoint that lists a repository's tags

L<https://docs.github.com/en/rest/repos/repos?apiVersion=2026-03-10#list-repository-tags>

=item * GitHub's OpenAPI description of the REST API, which defines the C<tag> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
