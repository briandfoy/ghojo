package Ghojo::Type::Runner::VersionDeprecation;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		registration_deprecates_at
		runner_version
		runtime_deprecates_at
		);
	}

sub _required ( $class ) {
	qw(
		runner_version
		);
	}

sub _datetime_fields ( $class ) {
	qw(
		registration_deprecates_at
		runtime_deprecates_at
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

Ghojo::Type::Runner::VersionDeprecation - the end-of-life schedule for a version of the self-hosted runner software

=head1 SYNOPSIS

	use Ghojo::Type::Runner::VersionDeprecation;

	my $schedule = Ghojo::Type::Runner::VersionDeprecation->new( {
		runner_version             => '2.328.0',
		registration_deprecates_at => '2026-09-29T00:00:00Z',
		runtime_deprecates_at      => '2025-12-16T17:40:26Z',
		} );

	say $schedule->runner_version;  # 2.328.0

=head1 DESCRIPTION

This represents when a version of the GitHub Actions runner software
stops working: when a runner on that version can no longer register,
and when GitHub stops sending jobs to it. Getting the schedule with
C</orgs/{org}/actions/runners/deprecations/{version}> or
C</repos/{owner}/{repo}/actions/runners/deprecations/{version}>
returns one of these.

It comes from these API schemas:

=over 4

=item * inline response of C<actions/get-runner-version-deprecation-for-org>

=item * inline response of C<actions/get-runner-version-deprecation-for-repo>

=back

=over 4

=item * new( HASH_REF )

Create a new schedule from HASH_REF, a schedule as GitHub sends it. It
warns about each key that is not a schedule field and leaves it out.
If HASH_REF does not have C<runner_version>, it warns and returns
nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * registration_deprecates_at

A L<Ghojo::Type::Value::DateTime>, or C<undef>. After this time, a
runner on this version can no longer register. It is C<undef> for a
version that has no such date.

=item * runner_version

A string. The version of the runner software, such as C<2.328.0>.

=item * runtime_deprecates_at

A L<Ghojo::Type::Value::DateTime>, or C<undef>. After this time,
GitHub no longer sends jobs to a runner on this version. It is
C<undef> when there is no newer version of the runner yet.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for self-hosted runners

L<https://docs.github.com/en/rest/actions/self-hosted-runners?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions/get-runner-version-deprecation-for-org> and C<actions/get-runner-version-deprecation-for-repo> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
