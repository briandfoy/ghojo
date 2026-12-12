package Ghojo::Type::Actions::CacheUsageOrgEnterprise;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		total_active_caches_count
		total_active_caches_size_in_bytes
		);
	}

sub _required ( $class ) {
	qw(
		total_active_caches_count
		total_active_caches_size_in_bytes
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

Ghojo::Type::Actions::CacheUsageOrgEnterprise - the GitHub Actions cache usage of an organization or enterprise

=head1 SYNOPSIS

	use Ghojo::Type::Actions::CacheUsageOrgEnterprise;

	my $usage = Ghojo::Type::Actions::CacheUsageOrgEnterprise->new( {
		total_active_caches_count         => 3,
		total_active_caches_size_in_bytes => 2322142,
		} );

	say $usage->total_active_caches_count;  # 3

=head1 DESCRIPTION

This represents how many GitHub Actions caches all the repositories of
an organization or an enterprise have, and how much space they use.
The C</orgs/{org}/actions/cache/usage> endpoint returns one of these.

It comes from these API schemas:

=over 4

=item * C<actions-cache-usage-org-enterprise>

=back

=over 4

=item * new( HASH_REF )

Create a new cache usage from HASH_REF, a cache usage as GitHub sends
it. It warns about each key that is not a cache usage field and leaves
it out. If HASH_REF does not have one of C<total_active_caches_count>
or C<total_active_caches_size_in_bytes>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * total_active_caches_count

An integer. The number of active caches in all the repositories, such
as C<3>.

=item * total_active_caches_size_in_bytes

An integer. The number of bytes all the active caches in all the
repositories use together, such as C<2322142>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for the GitHub Actions cache

L<https://docs.github.com/en/rest/actions/cache?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions-cache-usage-org-enterprise> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
