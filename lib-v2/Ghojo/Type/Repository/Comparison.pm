package Ghojo::Type::Repository::Comparison;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		ahead_by
		base_commit
		behind_by
		commits
		diff_url
		files
		html_url
		merge_base_commit
		patch_url
		permalink_url
		status
		total_commits
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Comparison - the comparison of two commits

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<commit-comparison>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * ahead_by

An integer.

=item * base_commit

A L<Ghojo::Type::Repository::Commit>. Commit.

=item * behind_by

An integer.

=item * commits

A list of L<Ghojo::Type::Repository::Commit>.

=item * diff_url

A URL.

=item * files

A list of L<Ghojo::Type::Repository::Commit::File>.

=item * html_url

A URL.

=item * merge_base_commit

A L<Ghojo::Type::Repository::Commit>. Commit.

=item * patch_url

A URL.

=item * permalink_url

A URL.

=item * status

One of C<diverged>, C<ahead>, C<behind>, C<identical>.

=item * total_commits

An integer.

=item * url

A URL.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository::Commit>

=item * L<Ghojo::Type::Repository::Commit::File>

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
