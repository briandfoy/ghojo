package Ghojo::Type::Actions::ArtifactAndLogRetention;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		days
		maximum_allowed_days
		);
	}

sub _required ( $class ) {
	qw(
		days
		maximum_allowed_days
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

Ghojo::Type::Actions::ArtifactAndLogRetention - how long GitHub Actions keeps artifacts and logs

=head1 SYNOPSIS

	use Ghojo::Type::Actions::ArtifactAndLogRetention;

	my $retention = Ghojo::Type::Actions::ArtifactAndLogRetention->new( {
		days                 => 60,
		maximum_allowed_days => 90,
		} );

	say $retention->days;                  # 60
	say $retention->maximum_allowed_days;  # 90

=head1 DESCRIPTION

This represents how long an organization or a repository keeps the
checks, workflow runs, commit statuses, artifacts, and logs of GitHub
Actions. Getting the setting with
C</orgs/{org}/actions/permissions/artifact-and-log-retention> or
C</repos/{owner}/{repo}/actions/permissions/artifact-and-log-retention>
returns one of these.

It comes from these API schemas:

=over 4

=item * C<actions-artifact-and-log-retention-response>

=back

=over 4

=item * new( HASH_REF )

Create a new retention setting from HASH_REF, the setting as GitHub
sends it. It warns about each key that is not a retention field and
leaves it out. If HASH_REF does not have one of C<days> or
C<maximum_allowed_days>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * days

An integer. The number of days GitHub keeps checks, workflow runs,
commit statuses, artifacts, and logs.

=item * maximum_allowed_days

An integer. The most days that C<days> may be set to.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub Actions permissions

L<https://docs.github.com/en/rest/actions/permissions?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions-artifact-and-log-retention-response> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
