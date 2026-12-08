package Ghojo::Type::Codespace;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		billable_owner
		created_at
		devcontainer_path
		display_name
		environment_id
		git_status
		id
		idle_timeout_minutes
		idle_timeout_notice
		last_known_stop_notice
		last_used_at
		location
		machine
		machines_url
		name
		owner
		pending_operation
		pending_operation_disabled_reason
		prebuild
		publish_url
		pulls_url
		recent_folders
		repository
		retention_expires_at
		retention_period_minutes
		runtime_constraints
		start_url
		state
		stop_url
		updated_at
		url
		web_url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Codespace - a codespace

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<codespace>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * billable_owner

A L<Ghojo::Type::User>. A GitHub user.

=item * created_at

A timestamp.

=item * devcontainer_path

A string. Path to devcontainer.json from repo root used to create Codespace.

=item * display_name

A string. Display name for this codespace.

=item * environment_id

A string. UUID identifying this codespace's environment.

=item * git_status

An object. Details about the codespace's git repository.

=item * id

An integer.

=item * idle_timeout_minutes

An integer. The number of minutes of inactivity after which this codespace will be automatically stopped.

=item * idle_timeout_notice

A string. Text to show user when codespace idle timeout minutes has been overriden by an organization policy.

=item * last_known_stop_notice

A string. The text to display to a user when a codespace has been stopped for a potentially actionable reason.

=item * last_used_at

A timestamp. Last known time this codespace was started.

=item * location

One of C<EastUs>, C<SouthEastAsia>, C<WestEurope>, C<WestUs2>. The initally assigned location of a new codespace.

=item * machine

An object. A description of the machine powering a codespace.

=item * machines_url

A URL. API URL to access available alternate machine types for this codespace.

=item * name

A string. Automatically generated name of this codespace.

=item * owner

A L<Ghojo::Type::User>. A GitHub user.

=item * pending_operation

A boolean. Whether or not a codespace has a pending async operation.

=item * pending_operation_disabled_reason

A string. Text to show user when codespace is disabled by a pending operation.

=item * prebuild

A boolean. Whether the codespace was created from a prebuild.

=item * publish_url

A URL. API URL to publish this codespace to a new repository.

=item * pulls_url

A URL. API URL for the Pull Request associated with this codespace, if any.

=item * recent_folders

A list of string.

=item * repository

A L<Ghojo::Type::Repository>. Minimal Repository.

=item * retention_expires_at

A timestamp. When a codespace will be auto-deleted based on the "retention_period_minutes" and "last_used_at".

=item * retention_period_minutes

An integer. Duration in minutes after codespace has gone idle in which it will be deleted.

=item * runtime_constraints

An object.

=item * start_url

A URL. API URL to start this codespace.

=item * state

One of C<Unknown>, C<Created>, C<Queued>, C<Provisioning>, C<Available>, C<Awaiting>, C<Unavailable>, C<Deleted>, C<Moved>, C<Shutdown>, C<Archived>, C<Starting>, C<ShuttingDown>, C<Failed>, C<Exporting>, C<Updating>, C<Rebuilding>. State of this codespace.

=item * stop_url

A URL. API URL to stop this codespace.

=item * updated_at

A timestamp.

=item * url

A URL. API URL for this codespace.

=item * web_url

A URL. URL to access this codespace on the web.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository>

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
