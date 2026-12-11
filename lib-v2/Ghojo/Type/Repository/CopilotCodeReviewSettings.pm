package Ghojo::Type::Repository::CopilotCodeReviewSettings;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		available_review_efforts
		cross_repo_context_enabled
		custom_instructions_enabled
		mcp_enabled
		review_effort
		severity_filter
		);
	}

sub _required ( $class ) {
	qw(
		available_review_efforts
		cross_repo_context_enabled
		custom_instructions_enabled
		mcp_enabled
		review_effort
		severity_filter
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

Ghojo::Type::Repository::CopilotCodeReviewSettings - a repository's Copilot code review settings

=head1 SYNOPSIS

	use Ghojo::Type::Repository::CopilotCodeReviewSettings;

	my $settings = Ghojo::Type::Repository::CopilotCodeReviewSettings->new( {
		review_effort => {
			configured => 'balanced',
			effective  => 'balanced',
			},
		available_review_efforts    => [ 'lite', 'balanced' ],
		severity_filter             => 'low',
		custom_instructions_enabled => true,
		mcp_enabled                 => true,
		cross_repo_context_enabled  => true,
		} );

	say $settings->review_effort->{effective};  # balanced
	say $settings->severity_filter;              # low

=head1 DESCRIPTION

This represents a repository's Copilot code review settings. These
settings tune how Copilot code review reviews pull requests in the
repository; they do not turn Copilot code review on. Getting the
settings with C</repos/{owner}/{repo}/copilot/code-review/settings>
returns one of these, and so does updating them.

It comes from these API schemas:

=over 4

=item * C<repository-copilot-code-review-settings>

=back

=over 4

=item * new( HASH_REF )

Create a new settings object from HASH_REF, the settings as GitHub
sends them. It warns about each key that is not a settings field and
leaves it out. If HASH_REF does not have one of
C<available_review_efforts>, C<cross_repo_context_enabled>,
C<custom_instructions_enabled>, C<mcp_enabled>, C<review_effort>, or
C<severity_filter>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * available_review_efforts

An array reference of strings. The review efforts the repository can
set now, in the order GitHub shows them.

=item * cross_repo_context_enabled

A boolean. Whether reviews can use public repository search.

=item * custom_instructions_enabled

A boolean. Whether reviews use the repository's custom instructions.

=item * mcp_enabled

A boolean. Whether reviews can use MCP servers.

=item * review_effort

A hash reference. The review effort for the repository. It has these
keys:

=over 4

=item * configured

A string, or C<undef>. The review effort the repository stored.
C<undef> means the repository inherits the effort from the
organization, the enterprise, or GitHub's default, or stored an effort
that is not available now.

=item * effective

A string. The review effort reviews use when the requester and the pull
request do not choose one. When that effort is not available now, this
is the effort reviews would use without it.

=back

=item * severity_filter

One of C<no_filter>, C<low>, or C<low_and_medium>. Which review comment
severities Copilot code review leaves out: C<no_filter> keeps every
comment, C<low> leaves out low-severity comments, and
C<low_and_medium> leaves out low- and medium-severity comments.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for Copilot code review

L<https://docs.github.com/en/rest/copilot/copilot-code-review?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<repository-copilot-code-review-settings> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
