package Ghojo::Type::Repository::Branch::Protection;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Ghojo::Type::Repository::Branch::Protection::AdminEnforced;
use Ghojo::Type::Repository::Branch::Protection::Restrictions;

sub _accepts ( $class ) {
	qw(
		allow_deletions
		allow_force_pushes
		allow_fork_syncing
		block_creations
		enabled
		enforce_admins
		lock_branch
		name
		protection_url
		required_conversation_resolution
		required_linear_history
		required_pull_request_reviews
		required_signatures
		required_status_checks
		restrictions
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Branch::Protection - a branch's protection settings

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Branch::Protection;

	my $protection = Ghojo::Type::Repository::Branch::Protection->new( {
		url            => 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection',
		enforce_admins => {
			url     => 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection/enforce_admins',
			enabled => true,
			},
		required_linear_history => { enabled => true },
		allow_force_pushes      => { enabled => false },
		} );

	say $protection->enforce_admins->enabled ? 'admins too' : 'not admins';
	say $protection->required_linear_history->{enabled} ? 'linear' : 'merges allowed';

=head1 DESCRIPTION

This represents the protection settings of a branch. Getting them with
C</repos/{owner}/{repo}/branches/{branch}/protection> returns one of
these, and so does updating them at the same path. The C<protection>
of a L<Ghojo::Type::Repository::Branch> is one of these too.

It comes from these API schemas:

=over 4

=item * C<branch-protection>, when getting the settings

=item * C<protected-branch>, when updating the settings

=back

=over 4

=item * new( HASH_REF )

Create a new set of protection settings from HASH_REF, the settings as
GitHub sends them. The C<enforce_admins> becomes a
L<Ghojo::Type::Repository::Branch::Protection::AdminEnforced>, and the
C<restrictions> become a
L<Ghojo::Type::Repository::Branch::Protection::Restrictions>. It warns
about each key that is not a protection field and leaves it out.

=cut

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{enforce_admins} = Ghojo::Type::Repository::Branch::Protection::AdminEnforced->new( $data{enforce_admins} )
		if defined $data{enforce_admins};

	$data{restrictions} = Ghojo::Type::Repository::Branch::Protection::Restrictions->new( $data{restrictions} )
		if defined $data{restrictions};

	$class->SUPER::new( \%data );
	}

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * allow_deletions

A hash reference with the key C<enabled>, a boolean. Whether people
with push access may delete the branch.

=item * allow_force_pushes

A hash reference with the key C<enabled>, a boolean. Whether people
with push access may force push to the branch.

=item * allow_fork_syncing

A hash reference with the key C<enabled>, a boolean. Whether people
may pull changes from upstream when the branch is locked.

=item * block_creations

A hash reference with the key C<enabled>, a boolean. Whether only the
people, teams, and apps in C<restrictions> may make branches that
match this branch's rule.

=item * enabled

A boolean. Whether the branch is protected. Only when getting the
settings.

=item * enforce_admins

A L<Ghojo::Type::Repository::Branch::Protection::AdminEnforced>.
Whether the settings apply to administrators too.

=item * lock_branch

A hash reference with the key C<enabled>, a boolean. Whether the
branch is read-only, so no one may push to it.

=item * name

A string. The name of the branch. Only when getting the settings.

=item * protection_url

A URL. The API URL of these settings. Only when getting the settings.

=item * required_conversation_resolution

A hash reference with the key C<enabled>, a boolean. Whether every
conversation on the code must be resolved before a pull request
merges.

=item * required_linear_history

A hash reference with the key C<enabled>, a boolean. Whether the
branch's history must be linear, with no merge commits.

=item * required_pull_request_reviews

A hash reference. The pull request reviews the branch requires, with
the keys C<url>, C<dismiss_stale_reviews>,
C<require_code_owner_reviews>, C<required_approving_review_count>,
C<require_last_push_approval>, C<dismissal_restrictions>, and
C<bypass_pull_request_allowances>.

=item * required_signatures

A hash reference with the keys C<url> and C<enabled>, a boolean.
Whether commits must be signed.

=item * required_status_checks

A hash reference. The status checks that must pass before a pull
request merges, with the keys C<url>, C<strict>, C<contexts>,
C<contexts_url>, and C<checks>, and, when getting the settings,
C<enforcement_level>.

=item * restrictions

A L<Ghojo::Type::Repository::Branch::Protection::Restrictions>. The
users, teams, and apps that may push to the branch.

=item * url

A URL. The API URL of these settings.

=back

=head1 SEE ALSO

=over 4

=item * About protected branches

L<https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches>

=item * The REST endpoints for protected branches

L<https://docs.github.com/en/rest/branches/branch-protection?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<branch-protection> and C<protected-branch> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
