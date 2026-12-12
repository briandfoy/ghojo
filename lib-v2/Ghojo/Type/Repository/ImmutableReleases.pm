package Ghojo::Type::Repository::ImmutableReleases;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		enabled
		enforced_by_owner
		);
	}

sub _required ( $class ) {
	qw(
		enabled
		enforced_by_owner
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

Ghojo::Type::Repository::ImmutableReleases - whether a repository has immutable releases

=head1 SYNOPSIS

	use Ghojo::Type::Repository::ImmutableReleases;

	my $immutable = Ghojo::Type::Repository::ImmutableReleases->new( {
		enabled           => true,
		enforced_by_owner => false,
		} );

	say 'releases are immutable' if $immutable->enabled;

=head1 DESCRIPTION

This represents whether a repository's releases are immutable, and
whether the repository's owner enforces that. Checking a repository
with C</repos/{owner}/{repo}/immutable-releases> returns one of these.
GitHub answers that check with 404 when immutable releases are not
enabled, so you get one of these only when they are.

It comes from these API schemas:

=over 4

=item * C<check-immutable-releases>

=back

=over 4

=item * new( HASH_REF )

Create a new answer from HASH_REF, the answer as GitHub sends it. It
warns about each key that is not one of its fields and leaves it out.
If HASH_REF does not have one of C<enabled> or C<enforced_by_owner>, it
warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * enabled

A boolean. Whether immutable releases are enabled for the repository.

=item * enforced_by_owner

A boolean. Whether the repository's owner, such as its organization,
enforces immutable releases.

=back

=head1 SEE ALSO

=over 4

=item * Immutable releases

L<https://docs.github.com/en/code-security/supply-chain-security/understanding-your-software-supply-chain/immutable-releases>

=item * The REST endpoints for repositories

L<https://docs.github.com/en/rest/repos/repos?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<check-immutable-releases> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
