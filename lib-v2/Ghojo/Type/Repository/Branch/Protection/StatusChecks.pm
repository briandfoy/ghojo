package Ghojo::Type::Repository::Branch::Protection::StatusChecks;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		checks
		contexts
		contexts_url
		strict
		url
		);
	}

sub _required ( $class ) {
	qw(
		checks
		contexts
		contexts_url
		strict
		url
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

Ghojo::Type::Repository::Branch::Protection::StatusChecks - the status checks a protected branch requires

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Branch::Protection::StatusChecks;

	my $checks = Ghojo::Type::Repository::Branch::Protection::StatusChecks->new( {
		url          => 'https://api.github.com/repos/octocat/Hello-World/branches/master/protection/required_status_checks',
		contexts_url => 'https://api.github.com/repos/octocat/Hello-World/branches/master/protection/required_status_checks/contexts',
		strict       => true,
		contexts     => [ 'continuous-integration/travis-ci' ],
		checks       => [ { context => 'continuous-integration/travis-ci', app_id => undef } ],
		} );

	say $checks->strict ? 'must be up to date' : 'may be behind';
	say for $checks->contexts->@*;

=head1 DESCRIPTION

This represents the status checks that must pass before a pull request
can merge into a protected branch, and whether the branch must be up
to date first. Getting the status checks with
C</repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks>
returns one of these, and so does updating them at the same path.

It comes from these API schemas:

=over 4

=item * C<status-check-policy>

=back

The C<required_status_checks> field of a branch's protection in
L<Ghojo::Type::Repository::Branch::Protection> has this schema when it
comes from C<protected-branch>, but it is the different
C<protected-branch-required-status-check> schema when it comes from
C<branch-protection>, and that type keeps it as a hash reference.

=over 4

=item * new( HASH_REF )

Create a new status check policy from HASH_REF, a status check policy
as GitHub sends it. It warns about each key that is not a status check
policy field and leaves it out. If HASH_REF does not have one of
C<checks>, C<contexts>, C<contexts_url>, C<strict>, or C<url>, it warns
and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * checks

An array reference of hash references, one for each required check.
Each hash has C<context>, the name of the check, such as
C<continuous-integration/travis-ci>, and C<app_id>, the ID of the
GitHub App that must set the check, or C<undef> when any app may set
it.

=item * contexts

An array reference of strings. The names of the required checks, such
as C<continuous-integration/travis-ci>. GitHub is closing this down in
favour of C<checks>.

=item * contexts_url

A string. The API URL of the required check names, such as
C<https://api.github.com/repos/octocat/Hello-World/branches/master/protection/required_status_checks/contexts>.

=item * strict

A boolean. Whether a branch must be up to date with the protected
branch before it can merge.

=item * url

A string. The API URL of the status check policy, such as
C<https://api.github.com/repos/octocat/Hello-World/branches/master/protection/required_status_checks>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for protected branches

L<https://docs.github.com/en/rest/branches/branch-protection?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<status-check-policy> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
