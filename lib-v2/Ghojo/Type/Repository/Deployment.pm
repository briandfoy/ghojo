package Ghojo::Type::Repository::Deployment;
use v5.40;
use parent qw(Ghojo::Type::Base);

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

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Deployment - a deployment

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<deployment>

=item * C<nullable-deployment>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * created_at

A timestamp.

=item * creator

A L<Ghojo::Type::User>. A GitHub user.

=item * description

A string.

=item * environment

A string. Name for the target deployment environment.

=item * id

An integer. Unique identifier of the deployment.

=item * node_id

A string.

=item * original_environment

A string.

=item * payload

An object or a string.

=item * performed_via_github_app

A L<Ghojo::Type::App>. GitHub apps are a new way to extend GitHub.

=item * production_environment

A boolean. Specifies if the given environment is one that end-users directly interact with.

=item * ref

A string. The ref to deploy.

=item * repository_url

A URL.

=item * sha

A string.

=item * statuses_url

A URL.

=item * task

A string. Parameter to specify a task to execute.

=item * transient_environment

A boolean. Specifies if the given environment is will no longer exist at some point in the future.

=item * updated_at

A timestamp.

=item * url

A URL.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::App>

=item * L<Ghojo::Type::User>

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
