package Ghojo::Type::Attestation::BulkList;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		attestations_subject_digests
		page_info
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Attestation::BulkList - one page of the attestations for a list of subject digests

=head1 SYNOPSIS

	use Ghojo::Type::Attestation::BulkList;

	my $list = Ghojo::Type::Attestation::BulkList->new( {
		attestations_subject_digests => {
			'sha256:abc123' => [
				{ repository_id => 1296269, bundle_url => 'https://example.com/bundle' },
				],
			},
		page_info => { has_next => false, has_previous => false },
		} );

	my $bundles = $list->attestations_subject_digests->{'sha256:abc123'};
	say $bundles->[0]{repository_id};  # 1296269

=head1 DESCRIPTION

This represents what GitHub answers when you ask for the artifact
attestations of a list of subject digests with
C<POST /orgs/{org}/attestations/bulk-list> or
C<POST /users/{username}/attestations/bulk-list>: for one page, each
subject digest and the attestation bundles for it, and where that page
is among the others.

It comes from these API schemas:

=over 4

=item * the unnamed C<200> response schema of the
C<orgs/list-attestations-bulk> operation

=item * the unnamed C<200> response schema of the
C<users/list-attestations-bulk> operation

=back

=over 4

=item * new( HASH_REF )

Create a new bulk attestation list from HASH_REF, the response as
GitHub sends it. It warns about each key that is not a bulk
attestation list field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * attestations_subject_digests

A hash. Each key is a subject digest, and its value is an array of
the attestation bundles for it, or C<undef>. Each bundle is a hash with
the C<repository_id> of the repository the attestation belongs to and
the C<bundle_url> to fetch the bundle from.

=item * page_info

A hash about this page: C<has_next> and C<has_previous> are true if
there is a next or previous page, and C<next> and C<previous> are the
cursors to pass as C<after> and C<before> to get those pages.

=back

=head1 SEE ALSO

=over 4

=item * Using artifact attestations to establish provenance for builds

L<https://docs.github.com/actions/security-guides/using-artifact-attestations-to-establish-provenance-for-builds>

=item * The REST endpoints for organization artifact attestations

L<https://docs.github.com/en/rest/orgs/attestations?apiVersion=2026-03-10>

=item * The REST endpoints for user artifact attestations

L<https://docs.github.com/en/rest/users/attestations?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<orgs/list-attestations-bulk> and C<users/list-attestations-bulk> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
