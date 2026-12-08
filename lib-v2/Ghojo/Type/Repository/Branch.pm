package Ghojo::Type::Repository::Branch;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		_links
		commit
		name
		pattern
		protected
		protection
		protection_url
		required_approving_review_count
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Branch - a branch in a repository

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<branch-with-protection>

=item * C<short-branch>

=item * C<branch-short>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * _links

An object. Only in C<branch-with-protection>.

=item * commit

A L<Ghojo::Type::Repository::Commit>. Commit.

=item * name

A string.

=item * pattern

A string. Only in C<branch-with-protection>.

=item * protected

A boolean.

=item * protection

A L<Ghojo::Type::Repository::Branch::Protection>. Branch Protection. Not in C<branch-short>.

=item * protection_url

A URL. Not in C<branch-short>.

=item * required_approving_review_count

An integer. Only in C<branch-with-protection>.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository::Branch::Protection>

=item * L<Ghojo::Type::Repository::Commit>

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
