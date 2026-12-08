package Ghojo::Type::Repository::Advisory;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		author
		closed_at
		collaborating_teams
		collaborating_users
		created_at
		credits
		credits_detailed
		cve_id
		cvss
		cvss_severities
		cwe_ids
		cwes
		description
		ghsa_id
		html_url
		identifiers
		private_fork
		published_at
		publisher
		severity
		state
		submission
		summary
		updated_at
		url
		vulnerabilities
		withdrawn_at
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Advisory - a repository's security advisory

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<repository-advisory>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * author

A L<Ghojo::Type::User>. The author of the advisory.

=item * closed_at

A timestamp. The date and time of when the advisory was closed, in ISO 8601 format.

=item * collaborating_teams

A list of L<Ghojo::Type::Organization::Team>. A list of teams that collaborate on the advisory.

=item * collaborating_users

A list of L<Ghojo::Type::User>. A list of users that collaborate on the advisory.

=item * created_at

A timestamp. The date and time of when the advisory was created, in ISO 8601 format.

=item * credits

A list of object.

=item * credits_detailed

A list of object.

=item * cve_id

A string. The Common Vulnerabilities and Exposures (CVE) ID.

=item * cvss

An object.

=item * cvss_severities

An object.

=item * cwe_ids

A list of string. A list of only the CWE IDs.

=item * cwes

A list of object.

=item * description

A string. A detailed description of what the advisory entails.

=item * ghsa_id

A string. The GitHub Security Advisory ID.

=item * html_url

A URL. The URL for the advisory.

=item * identifiers

A list of object.

=item * private_fork

A L<Ghojo::Type::Repository>. A temporary private fork of the advisory's repository for collaborating on a fix.

=item * published_at

A timestamp. The date and time of when the advisory was published, in ISO 8601 format.

=item * publisher

A L<Ghojo::Type::User>. The publisher of the advisory.

=item * severity

One of C<critical>, C<high>, C<medium>, C<low>. The severity of the advisory.

=item * state

One of C<published>, C<closed>, C<withdrawn>, C<draft>, C<triage>. The state of the advisory.

=item * submission

An object.

=item * summary

A string. A short summary of the advisory.

=item * updated_at

A timestamp. The date and time of when the advisory was last updated, in ISO 8601 format.

=item * url

A URL. The API URL for the advisory.

=item * vulnerabilities

A list of object.

=item * withdrawn_at

A timestamp. The date and time of when the advisory was withdrawn, in ISO 8601 format.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Organization::Team>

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
