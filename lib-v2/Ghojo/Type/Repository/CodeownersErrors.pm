package Ghojo::Type::Repository::CodeownersErrors;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		errors
		);
	}

sub _required ( $class ) {
	qw(
		errors
		);
	}

sub _validate ( $self ) {
	foreach my $field ( $self->_required ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required key <$field>";
		return false;
		}
	return true;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::CodeownersErrors - the errors in a repository's CODEOWNERS file

=head1 SYNOPSIS

	use Ghojo::Type::Repository::CodeownersErrors;

	my $codeowners = Ghojo::Type::Repository::CodeownersErrors->new( {
		errors => [
			{
			line    => 7,
			column  => 3,
			kind    => 'Invalid owner',
			message => "Invalid owner on line 7:\n\n  * user\n    ^",
			path    => '.github/CODEOWNERS',
			},
			],
		} );

	foreach my $error ( $codeowners->errors->@* ) {
		say "$error->{path} line $error->{line}: $error->{kind}";
		}

=head1 DESCRIPTION

This represents the syntax errors GitHub found in a repository's
CODEOWNERS file. Listing them with
C</repos/{owner}/{repo}/codeowners/errors> returns one of these. A file
with no errors gives an empty list.

It comes from these API schemas:

=over 4

=item * C<codeowners-errors>

=back

=over 4

=item * new( HASH_REF )

Create a new list of CODEOWNERS errors from HASH_REF, the list as
GitHub sends it. It warns about each key that is not one of its fields
and leaves it out. If HASH_REF does not have C<errors>, it warns and
returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * errors

An array reference of hash references, one for each error, possibly
empty. Each error has these keys:

=over 4

=item * column

An integer. The column where the error is.

=item * kind

A string. The kind of error, such as C<Invalid owner>.

=item * line

An integer. The line where the error is.

=item * message

A string. A description of the error for a person to read, laid out
for a monospaced font, such as C<"Invalid owner on line 7:\n\n  * user\n    ^">.

=item * path

A string. The path of the file with the error, such as
C<.github/CODEOWNERS>.

=item * source

A string. The text of the line with the error, such as C<* user>.

=item * suggestion

A string, or C<undef>. How to fix the error, for some common errors.

=back

Every error has C<column>, C<kind>, C<line>, C<message>, and C<path>.

=back

=head1 SEE ALSO

=over 4

=item * About code owners

L<https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners>

=item * The REST endpoints for repositories

L<https://docs.github.com/en/rest/repos/repos?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<codeowners-errors> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
