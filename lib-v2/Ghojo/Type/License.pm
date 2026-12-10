package Ghojo::Type::License;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		_links
		body
		conditions
		content
		description
		download_url
		encoding
		featured
		git_url
		html_url
		implementation
		key
		license
		limitations
		name
		node_id
		path
		permissions
		sha
		size
		spdx_id
		type
		url
		);
	}

sub _validate ( $self ) {
	$self->{license} = ref( $self )->new( $self->{license} ) if defined $self->{license};
	return true;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::License - an open source license

=head1 SYNOPSIS

	use Ghojo::Type::License;

	my $license = Ghojo::Type::License->new( {
		key     => 'mit',
		name    => 'MIT License',
		spdx_id => 'MIT',
		} );

	say $license->name;     # MIT License
	say $license->spdx_id;  # MIT

=head1 DESCRIPTION

This represents an open source license, such as the MIT License, or a
repository's license file. GitHub sends a license in three shapes, and
this type holds any of them. Which fields have values depends on the
shape:

=over 4

=item * A short license

The C</licenses> endpoint lists the commonly used licenses, and a
repository has a C<license> field. Each of those is a short license,
with C<key>, C<name>, C<spdx_id>, C<url>, C<node_id>, and sometimes
C<html_url>.

=item * A full license

The C</licenses/{license}> endpoint gets one license. That has
everything a short license has, plus what the license lets people do,
requires, and forbids, how to use it, and its text.

=item * A repository's license file

The C</repos/{owner}/{repo}/license> endpoint gets a repository's license
file. That has the file's C<name>, C<path>, C<sha>, C<size>, URLs, and
encoded C<content>, and a C<license> field with the short license GitHub
detected in it.

=back

It comes from these API schemas:

=over 4

=item * C<license>

=item * C<license-simple>

=item * C<nullable-license-simple>

=item * C<license-content>

=back

=over 4

=item * new( HASH_REF )

Create a new license from HASH_REF, a license in any of the shapes GitHub
sends. It warns about each key that is not a license field and leaves it
out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * _links

An object with the C<self>, C<git>, and C<html> URLs of the license
file. Only in a repository's license file.

=item * body

A string. The text of the license, with placeholders such as C<[year]>
and C<[fullname]>. Only in a full license.

=item * conditions

A list of strings. What the license requires, such as
C<include-copyright>. Only in a full license.

=item * content

A string. The contents of the license file, encoded as C<encoding> says.
Only in a repository's license file.

=item * description

A string. A short description of the license. Only in a full license.

=item * download_url

A URL. Where to download the raw license file, or C<undef>. Only in a
repository's license file.

=item * encoding

A string. How C<content> is encoded, such as C<base64>. Only in a
repository's license file.

=item * featured

A boolean. Whether GitHub features the license when it offers licenses
for a new repository. Only in a full license.

=item * git_url

A URL. The API URL of the license file's git blob, or C<undef>. Only in a
repository's license file.

=item * html_url

A URL. For a license, its page on choosealicense.com. For a repository's
license file, the file's web page, or C<undef>.

=item * implementation

A string. How to apply the license to a project. Only in a full license.

=item * key

A string. GitHub's lowercase name for the license, such as C<mit>. Not
in a repository's license file.

=item * license

A L<Ghojo::Type::License>. The short license GitHub detected in the
file, or C<undef> if it detected none. Only in a repository's license
file.

=item * limitations

A list of strings. What the license does not allow or does not promise,
such as C<no-liability>. Only in a full license.

=item * name

A string. For a license, its full name, such as C<MIT License>. For a
repository's license file, the file name, such as C<LICENSE>.

=item * node_id

A string. GitHub's GraphQL identifier for the license. Not in a
repository's license file.

=item * path

A string. The path of the license file in the repository. Only in a
repository's license file.

=item * permissions

A list of strings. What the license lets people do, such as
C<commercial-use>. Only in a full license.

=item * sha

A string. The SHA of the license file's git blob. Only in a repository's
license file.

=item * size

An integer. The size of the license file in bytes. Only in a
repository's license file.

=item * spdx_id

A string. The license's SPDX identifier, such as C<MIT>, or C<undef>.
Not in a repository's license file.

=item * type

A string. The kind of content, C<file>. Only in a repository's license
file.

=item * url

A URL. For a license, its API URL, or C<undef>. For a repository's
license file, the file's API URL.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::License>

=back

=head1 SEE ALSO

=over 4

=item * Licensing a repository

L<https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/licensing-a-repository>

=item * The REST endpoints for licenses

L<https://docs.github.com/en/rest/licenses/licenses?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<license>, C<license-simple>, and C<license-content> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
