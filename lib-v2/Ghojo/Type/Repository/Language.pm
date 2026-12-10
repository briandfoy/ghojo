package Ghojo::Type::Repository::Language;
use v5.40;
use parent qw(Ghojo::Type::Base);

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Language - a language in a repository and its byte count

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Language;

	my $language = Ghojo::Type::Repository::Language->new(
		{ key => 'Python', value => 7769 }
		);

	say $language->name, ': ', $language->bytes;

=head1 DESCRIPTION

This represents one language GitHub detected in a repository, and how
many bytes of the repository's code are in it. GitHub uses these
counts to show what proportion of a repository is in each language.

The C</repos/{owner}/{repo}/languages> endpoint answers with one
object that maps each language's name to its byte count. Each name
and count in it becomes one of these, with the name as C<key> and the
count as C<value>.

=over 4

=item * new( HASH_REF )

Create a new language from HASH_REF, which has the language's name as
C<key> and its byte count as C<value>.

=cut

sub _accepts ( $class ) { qw(key value) }

=item * name

Returns the language's name, such as C<Python>.

=cut

sub name ( $self ) {
	$self->{key};
	}

=item * bytes

Returns the number of bytes of the repository's code in this language.

=cut

sub bytes ( $self ) {
	$self->{value};
	}

=back

=head1 SEE ALSO

=over 4

=item * About repository languages

L<https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-repository-languages>

=item * Linguist, the library GitHub uses to detect languages

L<https://github.com/github-linguist/linguist>

=item * How Linguist works

L<https://github.com/github-linguist/linguist/blob/main/docs/how-linguist-works.md>

=item * Linguist overrides, to change which files count and as what language

L<https://github.com/github-linguist/linguist/blob/main/docs/overrides.md>

=item * The REST endpoint that lists a repository's languages

L<https://docs.github.com/en/rest/repos/repos?apiVersion=2026-03-10#list-repository-languages>

=item * GitHub's OpenAPI description of the REST API, which defines the C<language> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
  "C": 78769,
  "Python": 7769
}
