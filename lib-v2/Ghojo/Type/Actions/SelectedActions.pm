package Ghojo::Type::Actions::SelectedActions;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		github_owned_allowed
		patterns_allowed
		verified_allowed
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Actions::SelectedActions - the actions and reusable workflows allowed to run

=head1 SYNOPSIS

	use Ghojo::Type::Actions::SelectedActions;

	my $selected = Ghojo::Type::Actions::SelectedActions->new( {
		github_owned_allowed => true,
		verified_allowed     => false,
		patterns_allowed     => [ 'monalisa/octocat@*' ],
		} );

	say $selected->github_owned_allowed ? 'yes' : 'no';  # yes
	say join ' ', $selected->patterns_allowed->@*;      # monalisa/octocat@*

=head1 DESCRIPTION

This represents the actions and reusable workflows that an
organization or a repository allows to run when its C<allowed_actions>
setting is C<selected>. Getting them with
C</orgs/{org}/actions/permissions/selected-actions> or
C</repos/{owner}/{repo}/actions/permissions/selected-actions> returns
one of these.

It comes from these API schemas:

=over 4

=item * C<selected-actions>

=back

=over 4

=item * new( HASH_REF )

Create a new set of selected actions from HASH_REF, the setting as
GitHub sends it. It warns about each key that is not a selected-actions
field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * github_owned_allowed

A boolean. Whether GitHub-owned actions, such as those in the
C<actions> organization, may run.

=item * patterns_allowed

An array reference of strings. Patterns for the actions and reusable
workflows that may run, such as C<monalisa/octocat@*>,
C<monalisa/octocat@v2>, or C<monalisa/*>. These apply only to public
repositories.

=item * verified_allowed

A boolean. Whether actions from GitHub Marketplace verified creators
may run.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub Actions permissions

L<https://docs.github.com/en/rest/actions/permissions?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<selected-actions> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
