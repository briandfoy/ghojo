package Ghojo::Type::Repository::Deployment;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

use Ghojo::Type::App;

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Deployment - a deployment

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Deployment;

	my $deployment = Ghojo::Type::Repository::Deployment->new( $hash_from_json );

	say $deployment->ref;             # topic-branch
	say $deployment->environment;     # production
	say $deployment->creator->login;  # octocat

=head1 DESCRIPTION

This represents a deployment, a request to deploy a ref (a branch,
tag, or SHA) to an environment. Getting or creating a deployment under
C</repos/{owner}/{repo}/deployments> returns one of these, and listing
a repository's deployments, or reviewing the pending deployments of a
workflow run, returns a list of them.

It comes from these API schemas:

=over 4

=item * C<deployment>

=item * C<nullable-deployment>

=back

=over 4

=item * new( HASH_REF )

Create a new deployment from HASH_REF, a deployment as GitHub sends
it. It warns about each key that is not a deployment field and leaves
it out. C<creator> comes back as a L<Ghojo::Type::User>,
C<performed_via_github_app> as a L<Ghojo::Type::App>, and the
timestamps as L<Ghojo::Type::Value::DateTime> objects. If HASH_REF
does not have one of C<created_at>, C<creator>, C<description>,
C<environment>, C<id>, C<node_id>, C<payload>, C<ref>,
C<repository_url>, C<sha>, C<statuses_url>, C<task>, C<updated_at>,
or C<url>, it warns and returns nothing. A field that is C<undef>
stays C<undef>.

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
		description
		environment
		id
		node_id
		original_environment
		payload
		performed_via_github_app
		production_environment
		ref
		repository_url
		sha
		statuses_url
		task
		transient_environment
		updated_at
		url
		);
	}

sub _required ( $class ) {
	qw(
		created_at
		creator
		description
		environment
		id
		node_id
		payload
		ref
		repository_url
		sha
		statuses_url
		task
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

A L<Ghojo::Type::Value::DateTime>. When the deployment was created.

=item * creator

A L<Ghojo::Type::User>, or C<undef>. The user who created the
deployment.

=item * description

A string, or C<undef>. A short description of the deployment, such as
C<Deploy request from hubot>.

=item * environment

A string. The name of the environment the ref deploys to, such as
C<production>.

=item * id

An integer. The ID of the deployment.

=item * node_id

A string. The GraphQL ID of the deployment.

=item * original_environment

A string. The name of the environment the deployment was first made
for, such as C<staging>.

=item * payload

A hash reference or a string. Extra information that the deployment
system can use, as the creator of the deployment gave it.

=item * performed_via_github_app

A L<Ghojo::Type::App>, or C<undef>. The GitHub App that made the
deployment.

=item * production_environment

A boolean. Whether end users use the environment directly.

=item * ref

A string. The ref to deploy, a branch, tag, or SHA, such as
C<topic-branch>.

=item * repository_url

A URL. The API address of the repository.

=item * sha

A string. The SHA of the commit to deploy.

=item * statuses_url

A URL. The API address of the deployment's statuses.

=item * task

A string. The task to run, such as C<deploy>.

=item * transient_environment

A boolean. Whether the environment will go away at some point.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the deployment last changed.

=item * url

A URL. The API address of the deployment.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for deployments

L<https://docs.github.com/en/rest/deployments/deployments?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<deployment> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
