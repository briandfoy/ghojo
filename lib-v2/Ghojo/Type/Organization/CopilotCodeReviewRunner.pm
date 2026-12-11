package Ghojo::Type::Organization::CopilotCodeReviewRunner;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		allow_repository_customization
		configured_by
		runner_group_name
		runner_labels
		runner_type
		);
	}

sub _required ( $class ) {
	qw(
		allow_repository_customization
		configured_by
		runner_group_name
		runner_labels
		runner_type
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

Ghojo::Type::Organization::CopilotCodeReviewRunner - the runner configuration Copilot code review uses for an organization

=head1 SYNOPSIS

	use Ghojo::Type::Organization::CopilotCodeReviewRunner;

	my $runner = Ghojo::Type::Organization::CopilotCodeReviewRunner->new( {
		runner_type                    => 'labeled',
		runner_labels                  => [ 'copilot-review' ],
		runner_group_name              => 'copilot-runners',
		allow_repository_customization => false,
		configured_by                  => 'code_review',
		} );

	say $runner->runner_type;    # labeled
	say $runner->configured_by;  # code_review

=head1 DESCRIPTION

This represents the runner configuration that Copilot code review uses
for an organization. Getting it with
C</orgs/{org}/copilot/code-review/runner> returns one of these, and so
does setting it. Until the organization saves its own configuration,
the values come from its Copilot coding agent runner configuration.

It comes from these API schemas:

=over 4

=item * C<organization-copilot-code-review-runner>

=back

=over 4

=item * new( HASH_REF )

Create a new runner configuration from HASH_REF, a runner configuration
as GitHub sends it. It warns about each key that is not a runner
configuration field and leaves it out. If HASH_REF does not have one of
C<allow_repository_customization>, C<configured_by>,
C<runner_group_name>, C<runner_labels>, or C<runner_type>, it warns and
returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * allow_repository_customization

A boolean. Whether repositories can use their own runner configuration.

=item * configured_by

One of C<code_review> or C<coding_agent>. Where the values come from.
C<code_review> means the organization has saved a Copilot code review
runner configuration. C<coding_agent> means it has not, and the values
come from its Copilot coding agent runner configuration.

=item * runner_group_name

A string, or C<undef>. The runner group a C<labeled> runner uses, such
as C<copilot-runners>.

=item * runner_labels

An array reference of strings. The labels a C<labeled> runner uses,
such as C<copilot-review>. Empty for a C<standard> runner.

=item * runner_type

One of C<standard> or C<labeled>. A C<standard> runner is GitHub-hosted.
A C<labeled> runner is one that matches the labels or the runner group.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for Copilot code review

L<https://docs.github.com/en/rest/copilot/copilot-code-review?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<organization-copilot-code-review-runner> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
