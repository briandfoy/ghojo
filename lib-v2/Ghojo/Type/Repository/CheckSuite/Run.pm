package Ghojo::Type::Repository::CheckSuite::Run;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		app
		check_suite
		completed_at
		conclusion
		deployment
		details_url
		external_id
		head_sha
		html_url
		id
		name
		node_id
		output
		pull_requests
		started_at
		status
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::CheckSuite::Run - a check run

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<check-run>

=item * C<check-run-with-simple-check-suite>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * app

A L<Ghojo::Type::App>. GitHub apps are a new way to extend GitHub.

=item * check_suite

An object.

=item * completed_at

A timestamp.

=item * conclusion

One of C<success>, C<failure>, C<neutral>, C<cancelled>, C<skipped>, C<timed_out>, C<action_required>.

=item * deployment

An object. A deployment created as the result of an Actions check run from a workflow that references an environment.

=item * details_url

A string.

=item * external_id

A string.

=item * head_sha

A string. The SHA of the commit that is being checked.

=item * html_url

A string.

=item * id

An integer. The id of the check.

=item * name

A string. The name of the check.

=item * node_id

A string.

=item * output

An object.

=item * pull_requests

A list of L<Ghojo::Type::Repository::PullRequest>. Pull requests that are open with a C<head_sha> or C<head_branch> that matches the check.

=item * started_at

A timestamp.

=item * status

One of C<queued>, C<in_progress>, C<completed>, C<waiting>, C<requested>, C<pending>. The phase of the lifecycle that the check is currently in.

=item * url

A string.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::App>

=item * L<Ghojo::Type::Repository::CheckSuite>

=item * L<Ghojo::Type::Repository::PullRequest>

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
