package Ghojo::Type::Repository::ActionsCacheUsage;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		active_caches_count
		active_caches_size_in_bytes
		full_name
		);
	}

sub _required ( $class ) {
	qw(
		active_caches_count
		active_caches_size_in_bytes
		full_name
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

Ghojo::Type::Repository::ActionsCacheUsage - a repository's GitHub Actions cache usage

=head1 SYNOPSIS

	use Ghojo::Type::Repository::ActionsCacheUsage;

	my $usage = Ghojo::Type::Repository::ActionsCacheUsage->new( {
		full_name                   => 'octo-org/Hello-World',
		active_caches_size_in_bytes => 2322142,
		active_caches_count         => 3,
		} );

	say $usage->full_name;            # octo-org/Hello-World
	say $usage->active_caches_count;  # 3

=head1 DESCRIPTION

This represents how many GitHub Actions caches a repository has, and
how much space they use. The C</repos/{owner}/{repo}/actions/cache/usage>
endpoint returns one of these, and
C</orgs/{org}/actions/cache/usage-by-repository> lists one for each
repository in an organization.

It comes from these API schemas:

=over 4

=item * C<actions-cache-usage-by-repository>

=back

=over 4

=item * new( HASH_REF )

Create a new cache usage from HASH_REF, a cache usage as GitHub sends
it. It warns about each key that is not a cache usage field and leaves
it out. If HASH_REF does not have one of C<active_caches_count>,
C<active_caches_size_in_bytes>, or C<full_name>, it warns and returns
nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * active_caches_count

An integer. The number of active caches in the repository, such as
C<3>.

=item * active_caches_size_in_bytes

An integer. The number of bytes all the repository's active caches use
together, such as C<2322142>.

=item * full_name

A string. The repository's owner and name, such as
C<octo-org/Hello-World>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for the GitHub Actions cache

L<https://docs.github.com/en/rest/actions/cache?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions-cache-usage-by-repository> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
