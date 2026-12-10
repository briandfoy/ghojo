package Ghojo::Type::Repository::Content::Submodule;
use v5.40;
use parent qw(Ghojo::Type::Repository::Content);

sub _accepts ( $class ) {
	qw(
		_links
		download_url
		git_url
		html_url
		name
		path
		sha
		size
		submodule_git_url
		type
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Content::Submodule - a submodule in a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Content::Submodule;

	my $submodule = Ghojo::Type::Repository::Content::Submodule->new( {
		type              => 'submodule',
		name              => 'dotjs',
		path              => 'vendor/dotjs',
		submodule_git_url => 'git://github.com/defunkt/dotjs.git',
		} );

	say $submodule->submodule_git_url;  # git://github.com/defunkt/dotjs.git

=head1 DESCRIPTION

This represents a git submodule in a repository: a path that holds a
commit from another repository.

Submodules come from the C</repos/{owner}/{repo}/contents/{path}>
endpoint when the path is a submodule.

It comes from these API schemas:

=over 4

=item * C<content-submodule>

=back

=over 4

=item * new( HASH_REF )

Create a new submodule from HASH_REF, a submodule as GitHub sends it.
It warns about each key that is not a submodule field and leaves it
out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * _links

A hash reference of the submodule's URLs: C<self>, its API URL; C<git>,
the API URL for the other repository's tree; and C<html>, the other
repository's web page at that commit.

=item * download_url

A URL, but always C<undef> for a submodule.

=item * git_url

A URL. The API URL for the git tree of the other repository at the
submodule's commit.

=item * html_url

A URL. The other repository's web page at the submodule's commit.

=item * name

A string. The submodule's name.

=item * path

A string. The submodule's path from the top of the repository.

=item * sha

A string. The SHA of the commit the submodule holds.

=item * size

An integer. Always C<0> for a submodule.

=item * submodule_git_url

A URL. The git URL of the other repository.

=item * type

A string. Always C<submodule>.

=item * url

A URL. The submodule's API URL.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for repository contents

L<https://docs.github.com/en/rest/repos/contents?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<content-submodule> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
