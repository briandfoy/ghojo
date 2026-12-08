package Ghojo::Type::Repository::Commit::CombinedStatus;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		commit_url
		repository
		sha
		state
		statuses
		total_count
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Commit::CombinedStatus - the combined status for a ref

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<combined-commit-status>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * commit_url

A URL.

=item * repository

A L<Ghojo::Type::Repository>. Minimal Repository.

=item * sha

A string.

=item * state

A string.

=item * statuses

A list of object.

=item * total_count

An integer.

=item * url

A URL.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository>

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
