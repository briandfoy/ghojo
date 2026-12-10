package Ghojo::Type::Attestation::CreateResult;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		id
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Attestation::CreateResult - the attestation GitHub stored for a repository

=head1 SYNOPSIS

	use Ghojo::Type::Attestation::CreateResult;

	my $result = Ghojo::Type::Attestation::CreateResult->new( {
		id => 2,
		} );

	say $result->id;  # 2

=head1 DESCRIPTION

This represents what GitHub answers when you store an artifact
attestation for a repository with C<POST /repos/{owner}/{repo}/attestations>:
the ID of the new attestation.

It comes from these API schemas:

=over 4

=item * the unnamed C<201> response schema of the
C<repos/create-attestation> operation

=back

=over 4

=item * new( HASH_REF )

Create a new attestation result from HASH_REF, the response as GitHub
sends it. It warns about each key that is not an attestation result
field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * id

An integer. The ID of the attestation GitHub stored.

=back

=head1 SEE ALSO

=over 4

=item * Using artifact attestations to establish provenance for builds

L<https://docs.github.com/actions/security-guides/using-artifact-attestations-to-establish-provenance-for-builds>

=item * The REST endpoints for artifact attestations

L<https://docs.github.com/en/rest/repos/attestations?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<repos/create-attestation> operation in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
