package Ghojo::Type::Repository::OidcCustomSub;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		include_claim_keys
		sub_claim_prefix
		use_default
		use_immutable_subject
		);
	}

sub _required ( $class ) {
	qw(
		use_default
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

Ghojo::Type::Repository::OidcCustomSub - a repository's template for the OIDC subject claim

=head1 SYNOPSIS

	use Ghojo::Type::Repository::OidcCustomSub;

	my $template = Ghojo::Type::Repository::OidcCustomSub->new( {
		use_default        => false,
		include_claim_keys => [ 'repo', 'context' ],
		} );

	say join ' ', $template->include_claim_keys->@*;  # repo context

=head1 DESCRIPTION

This represents how a repository builds the C<sub> (subject) claim of
the OpenID Connect tokens that GitHub Actions gives its workflows.
Getting the template with
C</repos/{owner}/{repo}/actions/oidc/customization/sub> returns one of
these.

It comes from these API schemas:

=over 4

=item * C<oidc-custom-sub-repo>

=back

=over 4

=item * new( HASH_REF )

Create a new OIDC subject template from HASH_REF, the template as
GitHub sends it. It warns about each key that is not a template field
and leaves it out. If HASH_REF does not have C<use_default>, it warns
and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * include_claim_keys

An array reference of strings. The claim keys that make up the
subject, such as C<repo> and C<context>. GitHub ignores these when
C<use_default> is true.

=item * sub_claim_prefix

A string. The prefix the repository's C<sub> claim has now.

=item * use_default

A boolean. Whether the repository uses the default template instead
of C<include_claim_keys>.

=item * use_immutable_subject

A boolean. Whether the repository uses the immutable subject format,
which is based on the repository ID rather than its name. Without a
repository setting, the organization's setting applies.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub Actions OIDC

L<https://docs.github.com/en/rest/actions/oidc?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<oidc-custom-sub-repo> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
