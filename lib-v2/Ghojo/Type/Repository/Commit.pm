package Ghojo::Type::Repository::Commit;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		author
		comments_url
		commit
		committer
		files
		html_url
		id
		message
		node_id
		parents
		sha
		stats
		timestamp
		tree
		tree_id
		url
		verification
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Commit - a commit: GitHub's and git's halves together

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<commit>

=item * C<git-commit>

=item * C<simple-commit>

=item * C<nullable-simple-commit>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * author

A L<Ghojo::Type::User> or an object.

=item * comments_url

A URL. Only in C<commit>.

=item * commit

An object. Only in C<commit>.

=item * committer

A L<Ghojo::Type::User> or an object.

=item * files

A list of L<Ghojo::Type::Repository::Commit::File>. Only in C<commit>.

=item * html_url

A URL. Only in C<commit>, C<git-commit>.

=item * id

A string. SHA for the commit. Only in C<simple-commit>, C<nullable-simple-commit>.

=item * message

A string. Message describing the purpose of the commit. Not in C<commit>.

=item * node_id

A string. Only in C<commit>, C<git-commit>.

=item * parents

A list of object. Only in C<commit>, C<git-commit>.

=item * sha

A string. Only in C<commit>, C<git-commit>.

=item * stats

An object. Only in C<commit>.

=item * timestamp

A timestamp. Timestamp of the commit. Only in C<simple-commit>, C<nullable-simple-commit>.

=item * tree

An object. Only in C<git-commit>.

=item * tree_id

A string. SHA for the commit's tree. Only in C<simple-commit>, C<nullable-simple-commit>.

=item * url

A URL. Only in C<commit>, C<git-commit>.

=item * verification

An object. Only in C<git-commit>.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository::Commit::File>

=item * L<Ghojo::Type::Repository::Commit::Identity>

=item * L<Ghojo::Type::User>

=item * L<Ghojo::Type::Verification>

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
