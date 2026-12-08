package Ghojo::Type::Repository::ActionsCache;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		actions_caches
		total_count
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::ActionsCache - an Actions cache entry

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<actions-cache-list>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * actions_caches

A list of object. Array of caches.

=item * total_count

An integer. Total number of caches.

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
