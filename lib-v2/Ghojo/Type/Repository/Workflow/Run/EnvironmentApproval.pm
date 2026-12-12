package Ghojo::Type::Repository::Workflow::Run::EnvironmentApproval;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		comment
		environments
		state
		user
		);
	}

sub _required ( $class ) { $class->_accepts }

sub _user_fields ( $class ) { qw(user) }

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

Ghojo::Type::Repository::Workflow::Run::EnvironmentApproval - a review of a workflow run's deployment

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Workflow::Run::EnvironmentApproval;

	my $approval = Ghojo::Type::Repository::Workflow::Run::EnvironmentApproval->new( {
		environments => [ { id => 161088068, name => 'staging' } ],
		state        => 'approved',
		user         => { login => 'octocat', id => 1 },
		comment      => 'Ship it!',
		} );

	say $approval->state;        # approved
	say $approval->user->login;  # octocat

=head1 DESCRIPTION

This represents one entry in the review history of a workflow run: a
reviewer approving or rejecting deployment to one or more environments.
Getting the review history with
C</repos/{owner}/{repo}/actions/runs/{run_id}/approvals> returns a
list of these.

It comes from these API schemas:

=over 4

=item * C<environment-approvals>

=back

=over 4

=item * new( HASH_REF )

Create a new environment approval from HASH_REF, an approval as GitHub
sends it. It warns about each key that is not an approval field and
leaves it out. If HASH_REF does not have one of C<comment>,
C<environments>, C<state>, or C<user>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * comment

A string. The comment the reviewer left with the review, such as
C<Ship it!>.

=item * environments

An array reference of hash references, one for each environment the
review covers, with the keys C<id>, C<node_id>, C<name> (such as
C<staging>), C<url>, C<html_url>, C<created_at>, and C<updated_at>.
The times stay strings.

=item * state

One of C<approved>, C<rejected>, or C<pending>. What the reviewer
decided.

=item * user

A L<Ghojo::Type::User>. The reviewer.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::User>

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for workflow runs

L<https://docs.github.com/en/rest/actions/workflow-runs?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<environment-approvals> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
