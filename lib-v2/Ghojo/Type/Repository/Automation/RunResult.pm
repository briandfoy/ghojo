package Ghojo::Type::Repository::Automation::RunResult;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		automation_id
		event
		task_id
		);
	}

sub _required ( $class ) {
	qw(
		automation_id
		event
		task_id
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

Ghojo::Type::Repository::Automation::RunResult - an accepted request to run an automation

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Automation::RunResult;

	my $result = Ghojo::Type::Repository::Automation::RunResult->new( {
		task_id       => '6f7b2fd5-bc70-4f55-befe-8653bd76045f',
		automation_id => 'a1b2c3d4-e5f6-7890-abcd-ef1234567890',
		event         => 'manual',
		} );

	say $result->task_id;  # 6f7b2fd5-bc70-4f55-befe-8653bd76045f
	say $result->event;    # manual

=head1 DESCRIPTION

This represents GitHub's answer when it accepts a request to run an
automation in a repository. GitHub runs the automation later, so this
does not say that the run happened or that its task exists. It gives
the ID that the task will have, if GitHub creates it. Fetching that
task right away may not find it.

It comes from these API schemas:

=over 4

=item * The 202 response of C<agent-automations/create-repo-automation-task>, which has no schema name

=back

=over 4

=item * new( HASH_REF )

Create a new run result from HASH_REF, a run result as GitHub sends
it. It warns about each key that is not a run result field and leaves
it out. If C<task_id>, C<automation_id>, or C<event> is missing, it
warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * automation_id

A string. The ID of the automation that GitHub will run, such as
C<a1b2c3d4-e5f6-7890-abcd-ef1234567890>.

=item * event

A string. The event that started the run. This is always C<manual>.

=item * task_id

A string. The ID GitHub set aside for the run's task, such as
C<6f7b2fd5-bc70-4f55-befe-8653bd76045f>. GitHub may not have created
the task yet, and it may never create it if the run is skipped or
fails.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoint to run an automation

L<https://docs.github.com/en/rest/agent-automations/agent-automations?apiVersion=2026-03-10#run-an-automation>

=item * GitHub's OpenAPI description of the REST API, which defines the C<agent-automations/create-repo-automation-task> response in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
