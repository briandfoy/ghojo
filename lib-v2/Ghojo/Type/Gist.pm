package Ghojo::Type::Gist;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		comments
		comments_enabled
		comments_url
		commits_url
		created_at
		description
		files
		fork_of
		forks
		forks_url
		git_pull_url
		git_push_url
		history
		html_url
		id
		node_id
		owner
		public
		truncated
		updated_at
		url
		user
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Gist - a gist

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<base-gist>

=item * C<gist-simple>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * comments

An integer.

=item * comments_enabled

A boolean.

=item * comments_url

A URL.

=item * commits_url

A URL.

=item * created_at

A timestamp.

=item * description

A string.

=item * files

An object.

=item * fork_of

An object. Gist. Only in C<gist-simple>.

=item * forks

A list of value.

=item * forks_url

A URL.

=item * git_pull_url

A URL.

=item * git_push_url

A URL.

=item * history

A list of value.

=item * html_url

A URL.

=item * id

A string.

=item * node_id

A string.

=item * owner

A L<Ghojo::Type::User>. A GitHub user.

=item * public

A boolean.

=item * truncated

A boolean.

=item * updated_at

A timestamp.

=item * url

A URL.

=item * user

A L<Ghojo::Type::User>. A GitHub user.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Gist::Commit>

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
