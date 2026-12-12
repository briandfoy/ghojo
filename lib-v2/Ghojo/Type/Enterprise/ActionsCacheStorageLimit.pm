package Ghojo::Type::Enterprise::ActionsCacheStorageLimit;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		max_cache_size_gb
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Enterprise::ActionsCacheStorageLimit - an enterprise's GitHub Actions cache storage limit

=head1 SYNOPSIS

	use Ghojo::Type::Enterprise::ActionsCacheStorageLimit;

	my $limit = Ghojo::Type::Enterprise::ActionsCacheStorageLimit->new( {
		max_cache_size_gb => 10,
		} );

	say $limit->max_cache_size_gb;  # 10

=head1 DESCRIPTION

This represents the most space that the GitHub Actions caches of a
repository in an enterprise, or in one of its organizations, may use
together. The C</enterprises/{enterprise}/actions/cache/storage-limit>
endpoint returns one of these.

It comes from these API schemas:

=over 4

=item * C<actions-cache-storage-limit-for-enterprise>

=back

=over 4

=item * new( HASH_REF )

Create a new cache storage limit from HASH_REF, a cache storage limit
as GitHub sends it. It warns about each key that is not a cache
storage limit field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * max_cache_size_gb

An integer. The most gigabytes all the caches of a repository in the
enterprise may use together, such as C<10>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for the GitHub Actions cache

L<https://docs.github.com/en/rest/actions/cache?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions-cache-storage-limit-for-enterprise> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
