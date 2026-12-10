package Ghojo::Type::Secret;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		created_at
		name
		selected_repositories_url
		updated_at
		visibility
		);
	}

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Secret - an Actions, Dependabot or Codespaces secret

=head1 SYNOPSIS

	use Ghojo::Type::Secret;

	my $secret = Ghojo::Type::Secret->new( {
		name       => 'GH_TOKEN',
		created_at => '2019-08-10T14:59:22Z',
		updated_at => '2020-01-10T14:59:22Z',
		visibility => 'selected',
		} );

	say $secret->name;        # GH_TOKEN
	say $secret->visibility;  # selected

=head1 DESCRIPTION

This represents a secret, a named, encrypted value that GitHub Actions
workflows, Dependabot, or Codespaces can use. GitHub never sends a
secret's value, only its name, when it was created and last updated,
and, for an organization or user secret, which repositories can use it.

Secrets come from the secret endpoints in three categories, at several
levels:

=over 4

=item * Actions: C</repos/{owner}/{repo}/actions/secrets>,
C</repos/{owner}/{repo}/environments/{environment_name}/secrets>,
C</repos/{owner}/{repo}/actions/organization-secrets>, and
C</orgs/{org}/actions/secrets>

=item * Dependabot: C</repos/{owner}/{repo}/dependabot/secrets> and
C</orgs/{org}/dependabot/secrets>

=item * Codespaces: C</repos/{owner}/{repo}/codespaces/secrets>,
C</orgs/{org}/codespaces/secrets>, and C</user/codespaces/secrets>

=back

A repository or environment secret has only C<name>, C<created_at>, and
C<updated_at>. An organization or user secret also has C<visibility> and
C<selected_repositories_url>.

It comes from these API schemas:

=over 4

=item * C<actions-secret>

=item * C<codespaces-org-secret>

=item * C<codespaces-secret>

=item * C<dependabot-secret>

=item * C<organization-actions-secret>

=item * C<organization-dependabot-secret>

=item * C<repo-codespaces-secret>

=back

=over 4

=item * new( HASH_REF )

Create a new secret from HASH_REF, a secret as GitHub sends it. It warns
about each key that is not a secret field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the secret was created.

=item * name

A string. The name of the secret, such as C<GH_TOKEN>. GitHub stores
secret names in uppercase.

=item * selected_repositories_url

A URL. The API URL that lists the repositories that can use the secret
when its C<visibility> is C<selected>. Only organization and user
secrets have it.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the secret was last updated.

=item * visibility

A string, one of C<all>, C<private>, or C<selected>. Which of the
organization's repositories can use the secret: all of them, only the
private ones, or only the ones selected for it. Only organization and
user secrets have it.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * Using secrets in GitHub Actions

L<https://docs.github.com/en/actions/security-for-github-actions/security-guides/using-secrets-in-github-actions>

=item * The REST endpoints for GitHub Actions secrets

L<https://docs.github.com/en/rest/actions/secrets?apiVersion=2026-03-10>

=item * The REST endpoints for Dependabot secrets

L<https://docs.github.com/en/rest/dependabot/secrets?apiVersion=2026-03-10>

=item * The REST endpoints for Codespaces secrets

L<https://docs.github.com/en/rest/codespaces/secrets?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the secret schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
