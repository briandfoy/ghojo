package Ghojo::Type::Enterprise::ActionsCacheRetentionLimit;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		max_cache_retention_days
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Enterprise::ActionsCacheRetentionLimit - an enterprise's GitHub Actions cache retention limit

=head1 SYNOPSIS

	use Ghojo::Type::Enterprise::ActionsCacheRetentionLimit;

	my $limit = Ghojo::Type::Enterprise::ActionsCacheRetentionLimit->new( {
		max_cache_retention_days => 14,
		} );

	say $limit->max_cache_retention_days;  # 14

=head1 DESCRIPTION

This represents the longest time that a repository in an enterprise,
or in one of its organizations, may keep its GitHub Actions caches.
The C</enterprises/{enterprise}/actions/cache/retention-limit>
endpoint returns one of these.

It comes from these API schemas:

=over 4

=item * C<actions-cache-retention-limit-for-enterprise>

=back

=over 4

=item * new( HASH_REF )

Create a new cache retention limit from HASH_REF, a cache retention
limit as GitHub sends it. It warns about each key that is not a cache
retention limit field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * max_cache_retention_days

An integer. The most days a repository in the enterprise may keep a
cache, such as C<14>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for the GitHub Actions cache

L<https://docs.github.com/en/rest/actions/cache?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions-cache-retention-limit-for-enterprise> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
