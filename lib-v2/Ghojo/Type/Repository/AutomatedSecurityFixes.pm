package Ghojo::Type::Repository::AutomatedSecurityFixes;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		enabled
		paused
		);
	}

sub _required ( $class ) {
	qw(
		enabled
		paused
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

Ghojo::Type::Repository::AutomatedSecurityFixes - whether a repository has Dependabot security updates

=head1 SYNOPSIS

	use Ghojo::Type::Repository::AutomatedSecurityFixes;

	my $fixes = Ghojo::Type::Repository::AutomatedSecurityFixes->new( {
		enabled => true,
		paused  => false,
		} );

	say 'Dependabot fixes things' if $fixes->enabled;

=head1 DESCRIPTION

This represents whether Dependabot security updates are on for a
repository, and whether they are paused. Checking a repository with
C</repos/{owner}/{repo}/automated-security-fixes> returns one of
these. GitHub answers that check with 404 when the updates are not
enabled, so you get one of these only when they are.

It comes from these API schemas:

=over 4

=item * C<check-automated-security-fixes>

=back

=over 4

=item * new( HASH_REF )

Create a new answer from HASH_REF, the answer as GitHub sends it. It
warns about each key that is not one of its fields and leaves it out.
If HASH_REF does not have one of C<enabled> or C<paused>, it warns and
returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * enabled

A boolean. Whether Dependabot security updates are enabled for the
repository.

=item * paused

A boolean. Whether Dependabot security updates are paused for the
repository.

=back

=head1 SEE ALSO

=over 4

=item * About Dependabot security updates

L<https://docs.github.com/en/code-security/dependabot/dependabot-security-updates/about-dependabot-security-updates>

=item * The REST endpoints for repositories

L<https://docs.github.com/en/rest/repos/repos?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<check-automated-security-fixes> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
