package Ghojo::Type::Repository::DependabotAlert;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		assignees
		auto_dismissed_at
		created_at
		dependency
		dismissal_request
		dismissed_at
		dismissed_by
		dismissed_comment
		dismissed_reason
		fixed_at
		html_url
		number
		reachability
		repository
		security_advisory
		security_vulnerability
		state
		updated_at
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::DependabotAlert - a Dependabot alert

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<dependabot-alert>

=item * C<dependabot-alert-with-repository>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * assignees

A list of L<Ghojo::Type::User>. The users assigned to this alert.

=item * auto_dismissed_at

A timestamp. The time that the alert was auto-dismissed in ISO 8601 format: C<YYYY-MM-DDTHH:MM:SSZ>.

=item * created_at

A timestamp. The time that the alert was created in ISO 8601 format: C<YYYY-MM-DDTHH:MM:SSZ>.

=item * dependency

An object. Details for the vulnerable dependency.

=item * dismissal_request

An object. Information about an active dismissal request for this Dependabot alert.

=item * dismissed_at

A timestamp. The time that the alert was dismissed in ISO 8601 format: C<YYYY-MM-DDTHH:MM:SSZ>.

=item * dismissed_by

A L<Ghojo::Type::User>. A GitHub user.

=item * dismissed_comment

A string. An optional comment associated with the alert's dismissal.

=item * dismissed_reason

One of C<fix_started>, C<inaccurate>, C<no_bandwidth>, C<not_used>, C<tolerable_risk>. The reason that the alert was dismissed.

=item * fixed_at

A timestamp. The time that the alert was no longer detected and was considered fixed in ISO 8601 format: C<YYYY-MM-DDTHH:MM:SSZ>.

=item * html_url

A URL. The GitHub URL of the alert resource.

=item * number

An integer. The security alert number.

=item * reachability

An object. The reachability result for the vulnerability that triggered the alert, indicating whether a vulnerable function is reachable from the repository's own code.

=item * repository

A L<Ghojo::Type::Repository>. A GitHub repository. Only in C<dependabot-alert-with-repository>.

=item * security_advisory

An object. Details for the GitHub Security Advisory.

=item * security_vulnerability

An object. Details pertaining to one vulnerable version range for the advisory.

=item * state

One of C<auto_dismissed>, C<dismissed>, C<fixed>, C<open>. The state of the Dependabot alert.

=item * updated_at

A timestamp. The time that the alert was last updated in ISO 8601 format: C<YYYY-MM-DDTHH:MM:SSZ>.

=item * url

A URL. The REST API URL of the alert resource.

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
