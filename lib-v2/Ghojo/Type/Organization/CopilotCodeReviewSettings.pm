package Ghojo::Type::Organization::CopilotCodeReviewSettings;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		available_review_efforts
		default_review_effort
		);
	}

sub _required ( $class ) {
	qw(
		available_review_efforts
		default_review_effort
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

Ghojo::Type::Organization::CopilotCodeReviewSettings - an organization's Copilot code review settings

=head1 SYNOPSIS

	use Ghojo::Type::Organization::CopilotCodeReviewSettings;

	my $settings = Ghojo::Type::Organization::CopilotCodeReviewSettings->new( {
		default_review_effort => {
			configured     => 'high',
			effective      => 'high',
			github_default => 'medium',
			editable       => true,
			managed_by     => 'organization',
			},
		available_review_efforts => [ 'low', 'medium', 'high' ],
		} );

	say $settings->default_review_effort->{effective};  # high
	say join ' ', $settings->available_review_efforts->@*;

=head1 DESCRIPTION

This represents an organization's Copilot code review settings. For
now that is the default review effort that repositories in the
organization use when they do not choose their own. Getting the
settings with C</orgs/{org}/copilot/code-review/settings> returns one
of these, and so does updating them.

It comes from these API schemas:

=over 4

=item * C<organization-copilot-code-review-settings>

=back

=over 4

=item * new( HASH_REF )

Create a new settings object from HASH_REF, the settings as GitHub
sends them. It warns about each key that is not a settings field and
leaves it out. If HASH_REF does not have one of
C<available_review_efforts> or C<default_review_effort>, it warns and
returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * available_review_efforts

An array reference of strings. The review efforts the organization can
set now, in the order GitHub shows them.

=item * default_review_effort

A hash reference. The default review effort for repositories in the
organization that do not choose their own. It has these keys:

=over 4

=item * configured

A string, or C<undef>. The review effort the organization stored.
C<undef> means the organization inherits the default, or stored an
effort that is not available now.

=item * effective

A string. The review effort that repositories without their own
setting use. When that effort is not available now, this is the
fallback effort instead.

=item * github_default

A string. The review effort the organization inherits when it does not
set one: the enterprise default when there is one, otherwise GitHub's
default.

=item * editable

A boolean. Whether organization administrators can change the setting.

=item * managed_by

One of C<enterprise> or C<organization>. Which one controls the
setting.

=back

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for Copilot code review

L<https://docs.github.com/en/rest/copilot/copilot-code-review?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<organization-copilot-code-review-settings> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
