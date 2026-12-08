package Ghojo::Type::Repository::CheckSuite;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		after
		app
		before
		check_runs_url
		conclusion
		created_at
		head_branch
		head_commit
		head_sha
		id
		latest_check_runs_count
		node_id
		pull_requests
		repository
		rerequestable
		runs_rerequestable
		status
		updated_at
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::CheckSuite - a check suite

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<check-suite>

=item * C<simple-check-suite>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * after

A string.

=item * app

A L<Ghojo::Type::App>. GitHub apps are a new way to extend GitHub.

=item * before

A string.

=item * check_runs_url

A string. Only in C<check-suite>.

=item * conclusion

One of C<success>, C<failure>, C<neutral>, C<cancelled>, C<skipped>, C<timed_out>, C<action_required>, C<startup_failure>, C<stale>.

=item * created_at

A timestamp.

=item * head_branch

A string.

=item * head_commit

A L<Ghojo::Type::Repository::Commit>. A commit. Only in C<check-suite>.

=item * head_sha

A string. The SHA of the head commit that is being checked.

=item * id

An integer.

=item * latest_check_runs_count

An integer. Only in C<check-suite>.

=item * node_id

A string.

=item * pull_requests

A list of L<Ghojo::Type::Repository::PullRequest>.

=item * repository

A L<Ghojo::Type::Repository>. Minimal Repository.

=item * rerequestable

A boolean. Only in C<check-suite>.

=item * runs_rerequestable

A boolean. Only in C<check-suite>.

=item * status

One of C<queued>, C<in_progress>, C<completed>, C<waiting>, C<requested>, C<pending>. The phase of the lifecycle that the check suite is currently in.

=item * updated_at

A timestamp.

=item * url

A string.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::App>

=item * L<Ghojo::Type::Repository>

=item * L<Ghojo::Type::Repository::Commit>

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
