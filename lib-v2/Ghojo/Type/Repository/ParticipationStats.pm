package Ghojo::Type::Repository::ParticipationStats;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		all
		owner
		);
	}

sub _required ( $class ) {
	qw(
		all
		owner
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

Ghojo::Type::Repository::ParticipationStats - a repository's weekly commit counts

=head1 SYNOPSIS

	use Ghojo::Type::Repository::ParticipationStats;

	my $stats = Ghojo::Type::Repository::ParticipationStats->new( {
		all   => [ 11, 21, 15, 2, 8 ],
		owner => [ 3, 2, 3, 0, 2 ],
		} );

	say $stats->all->[-1];    # 8
	say $stats->owner->[-1];  # 2

=head1 DESCRIPTION

This represents the number of commits to a repository in each of the
last 52 weeks, for everyone and for the repository owner alone.
C</repos/{owner}/{repo}/stats/participation> returns one of these.
Each list goes from the oldest week to the most recent one, and the
most recent week is the seven days that end at the latest UTC
midnight. To get the commits by everyone but the owner, subtract each
C<owner> count from the C<all> count for the same week.

It comes from these API schemas:

=over 4

=item * C<participation-stats>

=back

=over 4

=item * new( HASH_REF )

Create new participation stats from HASH_REF, the stats as GitHub
sends them. It warns about each key that is not a participation stats
field and leaves it out. If HASH_REF does not have one of C<all> or
C<owner>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * all

An array reference of integers, one for each week. The number of
commits by everyone, the owner included.

=item * owner

An array reference of integers, one for each week. The number of
commits by the repository owner.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for repository statistics

L<https://docs.github.com/en/rest/metrics/statistics?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<participation-stats> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
