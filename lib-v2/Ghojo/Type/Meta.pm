package Ghojo::Type::Meta;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		actions
		actions_macos
		api
		codespaces
		commit_signing_keys
		copilot
		dependabot
		domains
		git
		github_enterprise_importer
		hooks
		importer
		packages
		pages
		shared_ingress
		ssh_key_fingerprints
		ssh_keys
		verifiable_password_authentication
		web
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Meta - GitHub's API meta information

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<api-overview>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * actions

A list of string.

=item * actions_macos

A list of string.

=item * api

A list of string.

=item * codespaces

A list of string.

=item * commit_signing_keys

A list of string.

=item * copilot

A list of string.

=item * dependabot

A list of string.

=item * domains

An object.

=item * git

A list of string.

=item * github_enterprise_importer

A list of string.

=item * hooks

A list of string.

=item * importer

A list of string.

=item * packages

A list of string.

=item * pages

A list of string.

=item * shared_ingress

A list of string. Public destination IP ranges in CIDR notation for shared GitHub-managed ingress infrastructure.

=item * ssh_key_fingerprints

An object.

=item * ssh_keys

A list of string.

=item * verifiable_password_authentication

A boolean.

=item * web

A list of string.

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
