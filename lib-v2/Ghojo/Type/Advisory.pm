package Ghojo::Type::Advisory;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		credits
		cve_id
		cvss
		cvss_severities
		cwes
		description
		epss
		ghsa_id
		github_reviewed_at
		html_url
		identifiers
		nvd_published_at
		published_at
		references
		repository_advisory_url
		severity
		source_code_location
		summary
		type
		updated_at
		url
		vulnerabilities
		withdrawn_at
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Advisory - a global security advisory

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<global-advisory>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * credits

A list of object. The users who contributed to the advisory.

=item * cve_id

A string. The Common Vulnerabilities and Exposures (CVE) ID.

=item * cvss

An object.

=item * cvss_severities

An object.

=item * cwes

A list of object.

=item * description

A string. A detailed description of what the advisory entails.

=item * epss

An object. The EPSS scores as calculated by the Exploit Prediction Scoring System.

=item * ghsa_id

A string. The GitHub Security Advisory ID.

=item * github_reviewed_at

A timestamp. The date and time of when the advisory was reviewed by GitHub, in ISO 8601 format.

=item * html_url

A URL. The URL for the advisory.

=item * identifiers

A list of object.

=item * nvd_published_at

A timestamp. The date and time when the advisory was published in the National Vulnerability Database, in ISO 8601 format.

=item * published_at

A timestamp. The date and time of when the advisory was published, in ISO 8601 format.

=item * references

A list of string.

=item * repository_advisory_url

A URL. The API URL for the repository advisory.

=item * severity

One of C<critical>, C<high>, C<medium>, C<low>, C<unknown>. The severity of the advisory.

=item * source_code_location

A URL. The URL of the advisory's source code.

=item * summary

A string. A short summary of the advisory.

=item * type

One of C<reviewed>, C<unreviewed>, C<malware>. The type of advisory.

=item * updated_at

A timestamp. The date and time of when the advisory was last updated, in ISO 8601 format.

=item * url

A string. The API URL for the advisory.

=item * vulnerabilities

A list of object. The products and respective version ranges affected by the advisory.

=item * withdrawn_at

A timestamp. The date and time of when the advisory was withdrawn, in ISO 8601 format.

=back

=head2 Contains

These fields hold other types:

=over 4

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
