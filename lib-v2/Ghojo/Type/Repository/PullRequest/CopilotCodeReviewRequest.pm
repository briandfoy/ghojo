package Ghojo::Type::Repository::PullRequest::CopilotCodeReviewRequest;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		node_id
		state
		);
	}

sub _required ( $class ) {
	qw(
		node_id
		state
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

Ghojo::Type::Repository::PullRequest::CopilotCodeReviewRequest - a request for Copilot to review a pull request

=head1 SYNOPSIS

	use Ghojo::Type::Repository::PullRequest::CopilotCodeReviewRequest;

	my $request = Ghojo::Type::Repository::PullRequest::CopilotCodeReviewRequest->new( {
		node_id => 'RRR_kwDOAA',
		state   => 'PENDING',
		} );

	say $request->node_id;  # RRR_kwDOAA
	say $request->state;    # PENDING

=head1 DESCRIPTION

This represents a request for Copilot to review a pull request.
Requesting a Copilot code review with
C</repos/{owner}/{repo}/pulls/{pull_number}/copilot-code-review>
returns one of these.

It comes from these API schemas:

=over 4

=item * C<copilot-code-review-request>

=back

=over 4

=item * new( HASH_REF )

Create a new Copilot code review request from HASH_REF, a Copilot code
review request as GitHub sends it. It warns about each key that is not
a Copilot code review request field and leaves it out. If HASH_REF
does not have one of C<node_id> or C<state>, it warns and returns
nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * node_id

A string. The global node ID of the review request, such as
C<RRR_kwDOAA>.

=item * state

The string C<PENDING>. The state of the review request.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for Copilot code review

L<https://docs.github.com/en/rest/pulls/copilot-code-review?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<copilot-code-review-request> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
