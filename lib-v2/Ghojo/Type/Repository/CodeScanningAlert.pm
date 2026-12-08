package Ghojo::Type::Repository::CodeScanningAlert;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		assignees
		created_at
		dismissal_approved_by
		dismissed_at
		dismissed_by
		dismissed_comment
		dismissed_reason
		fixed_at
		html_url
		instances_url
		linked_issues
		linked_pull_requests
		most_recent_instance
		number
		rule
		state
		tool
		updated_at
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::CodeScanningAlert - a code scanning alert

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<code-scanning-alert>

=item * C<code-scanning-alert-items>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * assignees

A list of L<Ghojo::Type::User>.

=item * created_at

A timestamp. The time that the alert was created in ISO 8601 format: C<YYYY-MM-DDTHH:MM:SSZ>.

=item * dismissal_approved_by

A L<Ghojo::Type::User>. A GitHub user.

=item * dismissed_at

A timestamp. The time that the alert was dismissed in ISO 8601 format: C<YYYY-MM-DDTHH:MM:SSZ>.

=item * dismissed_by

A L<Ghojo::Type::User>. A GitHub user.

=item * dismissed_comment

A string. The dismissal comment associated with the dismissal of the alert.

=item * dismissed_reason

One of C<false positive>, C<won't fix>, C<used in tests>, C<mitigated>. **Required when the state is dismissed.** The reason for dismissing or closing the alert.

=item * fixed_at

A timestamp. The time that the alert was no longer detected and was considered fixed in ISO 8601 format: C<YYYY-MM-DDTHH:MM:SSZ>.

=item * html_url

A URL. The GitHub URL of the alert resource.

=item * instances_url

A URL. The REST API URL for fetching the list of instances for an alert.

=item * linked_issues

A list of object. Issues linked to this alert.

=item * linked_pull_requests

A list of L<Ghojo::Type::Repository::PullRequest>. Pull requests linked to this alert.

=item * most_recent_instance

An object.

=item * number

An integer. The security alert number.

=item * rule

An object.

=item * state

One of C<open>, C<dismissed>, C<fixed>. State of a code scanning alert.

=item * tool

An object.

=item * updated_at

A timestamp. The time that the alert was last updated in ISO 8601 format: C<YYYY-MM-DDTHH:MM:SSZ>.

=item * url

A URL. The REST API URL of the alert resource.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Organization::IssueType>

=item * L<Ghojo::Type::Repository>

=item * L<Ghojo::Type::Repository::PullRequest>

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
