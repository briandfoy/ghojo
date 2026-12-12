package Ghojo::Type::Repository::Workflow::Run::Usage;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		billable
		run_duration_ms
		);
	}

sub _required ( $class ) {
	qw(
		billable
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

Ghojo::Type::Repository::Workflow::Run::Usage - the billable time of a workflow run

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Workflow::Run::Usage;

	my $usage = Ghojo::Type::Repository::Workflow::Run::Usage->new( {
		billable => {
			UBUNTU => {
				total_ms => 180000,
				jobs     => 1,
				job_runs => [ { job_id => 1, duration_ms => 180000 } ],
				},
			},
		run_duration_ms => 500000,
		} );

	say $usage->billable->{UBUNTU}{total_ms};  # 180000
	say $usage->run_duration_ms;               # 500000

=head1 DESCRIPTION

This represents how long a workflow run took, and how much of that
time GitHub bills for on each operating system. Getting the usage of
a run with C</repos/{owner}/{repo}/actions/runs/{run_id}/timing>
returns one of these. GitHub is closing down this endpoint.

It comes from these API schemas:

=over 4

=item * C<workflow-run-usage>

=back

=over 4

=item * new( HASH_REF )

Create a new workflow run usage from HASH_REF, a usage as GitHub sends
it. It warns about each key that is not a usage field and leaves it
out. If HASH_REF does not have C<billable>, it warns and returns
nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * billable

A hash reference with a key for each operating system the run used,
C<UBUNTU>, C<MACOS>, or C<WINDOWS>. Each value is a hash reference
with the keys C<total_ms> (the billable milliseconds), C<jobs> (the
number of jobs), and C<job_runs>, an array reference of hash
references with the keys C<job_id> and C<duration_ms>.

=item * run_duration_ms

An integer. How long the run took, in milliseconds.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for workflow runs

L<https://docs.github.com/en/rest/actions/workflow-runs?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<workflow-run-usage> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
