package Ghojo::Type::Repository::GitTag;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		message
		node_id
		object
		sha
		tag
		tagger
		url
		verification
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::GitTag - an annotated git tag object

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<git-tag>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * message

A string. Message describing the purpose of the tag.

=item * node_id

A string.

=item * object

An object.

=item * sha

A string.

=item * tag

A string. Name of the tag.

=item * tagger

An object.

=item * url

A URL. URL for the tag.

=item * verification

A L<Ghojo::Type::Verification>.

=back

=head2 Contains

These fields hold other types:

=over 4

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
