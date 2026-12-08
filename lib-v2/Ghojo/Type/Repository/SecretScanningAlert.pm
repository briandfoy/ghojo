package Ghojo::Type::Repository::SecretScanningAlert;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		assigned_to
		closure_request_comment
		closure_request_reviewer
		closure_request_reviewer_comment
		created_at
		first_location_detected
		has_more_locations
		html_url
		is_base64_encoded
		locations_url
		multi_repo
		number
		provider
		provider_slug
		publicly_leaked
		push_protection_bypass_request_comment
		push_protection_bypass_request_html_url
		push_protection_bypass_request_reviewer
		push_protection_bypass_request_reviewer_comment
		push_protection_bypassed
		push_protection_bypassed_at
		push_protection_bypassed_by
		repository
		resolution
		resolution_comment
		resolved_at
		resolved_by
		secret
		secret_type
		secret_type_display_name
		state
		updated_at
		url
		validity
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::SecretScanningAlert - a secret scanning alert

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<secret-scanning-alert>

=item * C<organization-secret-scanning-alert>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * assigned_to

A L<Ghojo::Type::User>. A GitHub user.

=item * closure_request_comment

A string. An optional comment from the closure request author.

=item * closure_request_reviewer

A L<Ghojo::Type::User>. A GitHub user.

=item * closure_request_reviewer_comment

A string. An optional comment from the closure request reviewer.

=item * created_at

A timestamp. The time that the alert was created in ISO 8601 format: C<YYYY-MM-DDTHH:MM:SSZ>.

=item * first_location_detected

An object. Details on the location where the token was initially detected.

=item * has_more_locations

A boolean. A boolean value representing whether or not the token in the alert was detected in more than one location.

=item * html_url

A URL. The GitHub URL of the alert resource.

=item * is_base64_encoded

A boolean. A boolean value representing whether or not alert is base64 encoded.

=item * locations_url

A URL. The REST API URL of the code locations for this alert.

=item * multi_repo

A boolean. Whether the detected secret was found in multiple repositories under the same organization or enterprise.

=item * number

An integer. The security alert number.

=item * provider

A string. The provider of the secret that was detected.

=item * provider_slug

A string. The slug identifier for the provider of the secret that was detected.

=item * publicly_leaked

A boolean. Whether the detected secret was publicly leaked.

=item * push_protection_bypass_request_comment

A string. An optional comment when requesting a push protection bypass.

=item * push_protection_bypass_request_html_url

A URL. The URL to a push protection bypass request.

=item * push_protection_bypass_request_reviewer

A L<Ghojo::Type::User>. A GitHub user.

=item * push_protection_bypass_request_reviewer_comment

A string. An optional comment when reviewing a push protection bypass.

=item * push_protection_bypassed

A boolean. Whether push protection was bypassed for the detected secret.

=item * push_protection_bypassed_at

A timestamp. The time that push protection was bypassed in ISO 8601 format: C<YYYY-MM-DDTHH:MM:SSZ>.

=item * push_protection_bypassed_by

A L<Ghojo::Type::User>. A GitHub user.

=item * repository

A L<Ghojo::Type::Repository>. A GitHub repository. Only in C<organization-secret-scanning-alert>.

=item * resolution

One of C<false_positive>, C<wont_fix>, C<revoked>, C<used_in_tests>. **Required when the C<state> is C<resolved>.** The reason for resolving the alert.

=item * resolution_comment

A string. An optional comment to resolve an alert.

=item * resolved_at

A timestamp. The time that the alert was resolved in ISO 8601 format: C<YYYY-MM-DDTHH:MM:SSZ>.

=item * resolved_by

A L<Ghojo::Type::User>. A GitHub user.

=item * secret

A string. The secret that was detected.

=item * secret_type

A string. The type of secret that secret scanning detected.

=item * secret_type_display_name

A string. User-friendly name for the detected secret, matching the C<secret_type>.

=item * state

One of C<open>, C<resolved>. Sets the state of the secret scanning alert.

=item * updated_at

A timestamp. The time that the alert was last updated in ISO 8601 format: C<YYYY-MM-DDTHH:MM:SSZ>.

=item * url

A URL. The REST API URL of the alert resource.

=item * validity

One of C<active>, C<inactive>, C<unknown>. The token status as of the latest validity check.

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
