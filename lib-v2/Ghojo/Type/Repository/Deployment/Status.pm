package Ghojo::Type::Repository::Deployment::Status;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

use Ghojo::Type::App;

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Deployment::Status - the status of a deployment

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Deployment::Status;

	my $status = Ghojo::Type::Repository::Deployment::Status->new( $hash_from_json );

	say $status->state;           # success
	say $status->environment;     # production
	say $status->creator->login;  # octocat

=head1 DESCRIPTION

This represents one status of a deployment, such as C<pending> or
C<success>. Getting or creating a status under
C</repos/{owner}/{repo}/deployments/{deployment_id}/statuses> returns
one of these, and listing a deployment's statuses returns a list of
them.

It comes from these API schemas:

=over 4

=item * C<deployment-status>

=back

=over 4

=item * new( HASH_REF )

Create a new deployment status from HASH_REF, a deployment status as
GitHub sends it. It warns about each key that is not a deployment
status field and leaves it out. C<creator> comes back as a
L<Ghojo::Type::User>, C<performed_via_github_app> as a
L<Ghojo::Type::App>, and the timestamps as
L<Ghojo::Type::Value::DateTime> objects. If HASH_REF does not have one
of C<created_at>, C<creator>, C<deployment_url>, C<description>,
C<id>, C<node_id>, C<repository_url>, C<state>, C<target_url>,
C<updated_at>, or C<url>, it warns and returns nothing. A field that
is C<undef> stays C<undef>.

=cut

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{performed_via_github_app} = Ghojo::Type::App->new( $data{performed_via_github_app} )
		if defined $data{performed_via_github_app};

	$class->SUPER::new( \%data );
	}

sub _accepts ( $class ) {
	qw(
		created_at
		creator
		deployment_url
		description
		environment
		environment_url
		id
		log_url
		node_id
		performed_via_github_app
		repository_url
		state
		target_url
		updated_at
		url
		);
	}

sub _required ( $class ) {
	qw(
		created_at
		creator
		deployment_url
		description
		id
		node_id
		repository_url
		state
		target_url
		updated_at
		url
		);
	}

sub _user_fields ( $class ) { qw(creator) }

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

sub _validate ( $self ) {
	foreach my $field ( $self->_required ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required key <$field>";
		return false;
		}
	return true;
	}

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the status was created.

=item * creator

A L<Ghojo::Type::User>, or C<undef>. The user who created the status.

=item * deployment_url

A URL. The API address of the deployment.

=item * description

A string, perhaps empty. A short description of the status, at most
140 characters, such as C<Deployment finished successfully.>

=item * environment

A string, perhaps empty. The name of the environment the status is
for, such as C<production>.

=item * environment_url

A URL, perhaps empty. The address of the deployed environment, such as
C<https://staging.example.com/>.

=item * id

An integer. The ID of the status.

=item * log_url

A URL, perhaps empty. The address of the deployment's output.

=item * node_id

A string. The GraphQL ID of the status.

=item * performed_via_github_app

A L<Ghojo::Type::App>, or C<undef>. The GitHub App that made the
status.

=item * repository_url

A URL. The API address of the repository.

=item * state

One of C<error>, C<failure>, C<inactive>, C<pending>, C<success>,
C<queued>, or C<in_progress>. The state of the deployment.

=item * target_url

A URL, perhaps empty. The address of the deployment's output. GitHub
is closing this down; use C<log_url> instead.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the status last changed.

=item * url

A URL. The API address of the status.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for deployment statuses

L<https://docs.github.com/en/rest/deployments/statuses?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<deployment-status> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
