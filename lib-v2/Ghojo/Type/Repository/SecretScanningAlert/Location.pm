package Ghojo::Type::Repository::SecretScanningAlert::Location;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		details
		type
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::SecretScanningAlert::Location - where a secret scanning alert was found

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<secret-scanning-location>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * details

An object.

=item * type

One of C<commit>, C<wiki_commit>, C<issue_title>, C<issue_body>, C<issue_comment>, C<discussion_title>, C<discussion_body>, C<discussion_comment>, C<pull_request_title>, C<pull_request_body>, C<pull_request_comment>, C<pull_request_review>, C<pull_request_review_comment>, C<actions_log>. The location type.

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
