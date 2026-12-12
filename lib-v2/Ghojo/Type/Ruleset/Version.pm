package Ghojo::Type::Ruleset::Version;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		actor
		state
		updated_at
		version_id
		);
	}

sub _required ( $class ) {
	qw(
		actor
		updated_at
		version_id
		);
	}

sub _datetime_fields ( $class ) { qw(updated_at) }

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

Ghojo::Type::Ruleset::Version - one version in a ruleset's history

=head1 SYNOPSIS

	use Ghojo::Type::Ruleset::Version;

	my $version = Ghojo::Type::Ruleset::Version->new( {
		version_id => 3,
		actor      => { id => 1, type => 'User' },
		updated_at => '2026-12-01T12:00:00Z',
		} );

	say $version->version_id;    # 3
	say $version->actor->{type}; # User

=head1 DESCRIPTION

This represents one version of a ruleset: who changed the ruleset and
when. Listing a ruleset's history, with
C</repos/{owner}/{repo}/rulesets/{ruleset_id}/history> or
C</orgs/{org}/rulesets/{ruleset_id}/history>, returns these without
C<state>. Getting one version, with
C</repos/{owner}/{repo}/rulesets/{ruleset_id}/history/{version_id}> or
C</orgs/{org}/rulesets/{ruleset_id}/history/{version_id}>, returns one
of these with C<state>, the ruleset as it was in that version.

It comes from these API schemas:

=over 4

=item * C<ruleset-version>

=item * C<ruleset-version-with-state>

=back

=over 4

=item * new( HASH_REF )

Create a new ruleset version from HASH_REF, a ruleset version as
GitHub sends it. It warns about each key that is not a ruleset version
field and leaves it out. If HASH_REF does not have one of C<actor>,
C<updated_at>, or C<version_id>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * actor

A hash reference with the keys C<id> and C<type>. Who made this
version of the ruleset.

=item * state

A hash reference. The ruleset as it was in this version, with the
fields of a L<Ghojo::Type::Ruleset>. Only in one version, not in a
history.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When this version was made.

=item * version_id

An integer. The ID of this version.

=back

=head1 SEE ALSO

=over 4

=item * Managing rulesets for a repository

L<https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/managing-rulesets-for-a-repository>

=item * The REST endpoints for repository rules

L<https://docs.github.com/en/rest/repos/rules?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<ruleset-version> and C<ruleset-version-with-state> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
