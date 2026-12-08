package Ghojo::Type::Repository::Deployment::Status;
use v5.40;
use parent qw(Ghojo::Type::Base);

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

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Deployment::Status - the status of a deployment

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<deployment-status>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * created_at

A timestamp.

=item * creator

A L<Ghojo::Type::User>. A GitHub user.

=item * deployment_url

A URL.

=item * description

A string. A short description of the status.

=item * environment

A string. The environment of the deployment that the status is for.

=item * environment_url

A URL. The URL for accessing your environment.

=item * id

An integer.

=item * log_url

A URL. The URL to associate with this status.

=item * node_id

A string.

=item * performed_via_github_app

A L<Ghojo::Type::App>. GitHub apps are a new way to extend GitHub.

=item * repository_url

A URL.

=item * state

One of C<error>, C<failure>, C<inactive>, C<pending>, C<success>, C<queued>, C<in_progress>. The state of the status.

=item * target_url

A URL. Closing down notice: the URL to associate with this status.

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
