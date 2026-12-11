package Ghojo::Type::Repository::CodeScanningAnalysis::Deletion;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		confirm_delete_url
		next_analysis_url
		);
	}

sub _required ( $class ) {
	qw(
		confirm_delete_url
		next_analysis_url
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

Ghojo::Type::Repository::CodeScanningAnalysis::Deletion - the answer to deleting a code scanning analysis

=head1 SYNOPSIS

	use Ghojo::Type::Repository::CodeScanningAnalysis::Deletion;

	my $deletion = Ghojo::Type::Repository::CodeScanningAnalysis::Deletion->new( {
		next_analysis_url  => 'https://api.github.com/repos/octocat/hello-world/code-scanning/analyses/41',
		confirm_delete_url => 'https://api.github.com/repos/octocat/hello-world/code-scanning/analyses/41?confirm_delete',
		} );

	say $deletion->next_analysis_url;

=head1 DESCRIPTION

This represents the answer GitHub gives when you delete a code
scanning analysis from a repository with
C</repos/{owner}/{repo}/code-scanning/analyses/{analysis_id}>. It
gives two URLs for deleting the next analysis in the same set, which
is the analyses with the same ref, tool, and category. Delete a set
by starting with its most recent analysis and following one of these
URLs until they are C<undef>.

It comes from these API schemas:

=over 4

=item * C<code-scanning-analysis-deletion>

=back

=over 4

=item * new( HASH_REF )

Create a new analysis deletion from HASH_REF, the answer as GitHub
sends it. It warns about each key that is not an analysis deletion
field and leaves it out. If HASH_REF does not have
C<confirm_delete_url> or C<next_analysis_url>, it warns and returns
nothing. Either may be C<undef>.

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * confirm_delete_url

A URL. The API URL that deletes the next analysis in the set, even if
it is the last one, or C<undef> when the deleted analysis was the last
in its set. Use it to remove all of a tool's analyses.

=item * next_analysis_url

A URL. The API URL that deletes the next analysis in the set, but not
if it is the last one, or C<undef> when the deleted analysis was the
last in its set. Use it to keep at least one of a tool's analyses.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for code scanning

L<https://docs.github.com/en/rest/code-scanning/code-scanning?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<code-scanning-analysis-deletion> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
