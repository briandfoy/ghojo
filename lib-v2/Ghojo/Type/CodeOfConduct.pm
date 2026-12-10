package Ghojo::Type::CodeOfConduct;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		body
		html_url
		key
		name
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::CodeOfConduct - a code of conduct

=head1 SYNOPSIS

	use Ghojo::Type::CodeOfConduct;

	my $code = Ghojo::Type::CodeOfConduct->new( {
		key  => 'contributor_covenant',
		name => 'Contributor Covenant',
		} );

	say $code->name;  # Contributor Covenant
	say $code->key;   # contributor_covenant

=head1 DESCRIPTION

This represents a code of conduct that GitHub offers for a project,
such as the Contributor Covenant. Which fields have values depends on
where it comes from:

=over 4

=item * A code of conduct in a list

The C</codes_of_conduct> endpoint lists the codes of conduct GitHub
offers. Each of those has C<key>, C<name>, C<url>, and C<html_url>, but
no C<body>.

=item * One code of conduct

The C</codes_of_conduct/{key}> endpoint gets one code of conduct. That
has everything a code of conduct in a list has, plus its text in
C<body>.

=back

It comes from these API schemas:

=over 4

=item * C<code-of-conduct>

=back

A repository's C<code_of_conduct> field, in the C<code-of-conduct-simple>
schema, has the same fields as a code of conduct in a list, but
L<Ghojo::Type::Repository> keeps it as a hash reference.

=over 4

=item * new( HASH_REF )

Create a new code of conduct from HASH_REF, a code of conduct as GitHub
sends it. It warns about each key that is not a code of conduct field
and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * body

A string. The text of the code of conduct, in Markdown, with
placeholders such as C<[EMAIL]>. Only in one code of conduct, not in a
list.

=item * html_url

A URL. The web page of the code of conduct, such as
C<https://www.contributor-covenant.org/version/2/0/code_of_conduct/>, or
C<undef>.

=item * key

A string. GitHub's name for the code of conduct, such as
C<contributor_covenant>. Give it to C</codes_of_conduct/{key}> to get
the code of conduct.

=item * name

A string. The full name of the code of conduct, such as
C<Contributor Covenant>.

=item * url

A URL. The API URL of the code of conduct, such as
C<https://api.github.com/codes_of_conduct/contributor_covenant>.

=back

=head1 SEE ALSO

=over 4

=item * Adding a code of conduct to your project

L<https://docs.github.com/en/communities/setting-up-your-project-for-healthy-contributions/adding-a-code-of-conduct-to-your-project>

=item * The REST endpoints for codes of conduct

L<https://docs.github.com/en/rest/codes-of-conduct/codes-of-conduct?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<code-of-conduct> and C<code-of-conduct-simple> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
