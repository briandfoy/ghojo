package Ghojo::Type::Repository::Language;
use v5.40;
use parent qw(Ghojo::Type::Base);

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Language - the languages in a repository and their byte counts

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Language;

	my $languages = Ghojo::Type::Repository::Language->new(
		{ C => 78769, Python => 7769 }
		);

	foreach my $language ( $languages->languages ) {
		say "$language: ", $languages->count_for( $language );
		}

	say "Has Perl" if $languages->has_language( 'perl' );

=head1 DESCRIPTION

This represents the idea of "Repository Languages", in which GitHub tries to
quantify the proportion of

C</repos/{owner}/{repo}/languages> endpoint, which lists the languages
GitHub detected in one repository.

The object has no fixed fields. Each key is the name of a language,
and its value is the number of bytes of code in that language.

=over 4

=item * new( HASH_REF )

Create a new instance. HASH is a hash reference that GitHub uses to count the
fractions in the repository:

	my $hash = {
		C      => 78769,
		Python => 7769,
		};

=cut

sub _accepts ($class) { () }

sub new ( $class, $hash = {} ) {
	bless $hash, $class;
	}

=item * count_for( LANGUAGE )

Returns the number of bytes for LANGUAGE, or C<undef> if the repository
does not have that language. LANGUAGE is case insensitive, so C<perl>
and C<Perl> are the same.

=cut

sub count_for ( $self, $language ) {
	my( $key ) = grep { fc $_ eq fc $language } keys $self->%*;
	no warnings;
	$self->{$key};
	}

=item * has_language( LANGUAGE )

Returns true if the repository has LANGUAGE, and false otherwise.
LANGUAGE is case insensitive, so C<perl> and C<Perl> are the same.
If LANGUAGE has a count of 0, this still returns true because it
is in the list.

=cut

sub has_language ( $self, $language ) {
	defined $self->count_for($language) ? true : false;
	}

=item * languages

Returns the sorted list of language names.

=cut

sub languages ( $self ) {
	sort { fc $a cmp fc $b } keys $self->%*;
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

L<https://docs.github.com/en/rest/repos/repos#list-repository-languages>

=item * GitHub's OpenAPI description of the REST API, which defines the C<language> schema in F<descriptions/api.github.com/api.github.com.json>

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
