package Ghojo::Type::Repository::PullRequest::AgentMerge;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		allowed_actions
		created_at
		updated_at
		user
		);
	}

sub _required ( $class ) {
	qw(
		allowed_actions
		created_at
		updated_at
		user
		);
	}

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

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

Ghojo::Type::Repository::PullRequest::AgentMerge - a pull request's Agent Merge configuration

=head1 SYNOPSIS

	use Ghojo::Type::Repository::PullRequest::AgentMerge;

	my $agent_merge = Ghojo::Type::Repository::PullRequest::AgentMerge->new( {
		allowed_actions => [ 'fix_ci', 'resolve_merge_conflicts' ],
		created_at      => '2026-09-09T12:00:00Z',
		updated_at      => '2026-09-09T13:00:00Z',
		user            => { id => 9876 },
		} );

	say join ' ', $agent_merge->allowed_actions->@*;  # fix_ci resolve_merge_conflicts
	say $agent_merge->user->{id};                     # 9876

=head1 DESCRIPTION

This represents the Agent Merge configuration of a pull request that
is enrolled in Agent Merge: the actions Copilot may take so that the
pull request can merge, when the pull request was enrolled and last
updated, and the user who most recently turned it on. Getting the
configuration with
C</agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge>, and
turning it on or changing it there, return one of these.

It comes from these API schemas:

=over 4

=item * inline response of C<agent-merge/get-agent-merge-enrollment>

=item * inline response of C<agent-merge/put-agent-merge-enrollment>

=back

=over 4

=item * new( HASH_REF )

Create a new Agent Merge configuration from HASH_REF, an Agent Merge
configuration as GitHub sends it. It warns about each key that is not
an Agent Merge configuration field and leaves it out. If HASH_REF does
not have one of C<allowed_actions>, C<created_at>, C<updated_at>, or
C<user>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * allowed_actions

An array reference of one or more of C<fix_ci> and
C<resolve_merge_conflicts>. The actions Copilot may take on the pull
request: fix failing checks, and resolve merge conflicts.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the pull request was enrolled
in Agent Merge.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the Agent Merge configuration
last changed.

=item * user

A hash reference with the single key C<id>, the ID of the user who
most recently turned on Agent Merge for the pull request.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for Agent Merge

L<https://docs.github.com/en/rest/pulls/agent-merge?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<agent-merge> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
