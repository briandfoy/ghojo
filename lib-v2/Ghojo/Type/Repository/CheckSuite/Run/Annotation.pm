package Ghojo::Type::Repository::CheckSuite::Run::Annotation;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		annotation_level
		blob_href
		end_column
		end_line
		message
		path
		raw_details
		start_column
		start_line
		title
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::CheckSuite::Run::Annotation - an annotation on a check run

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<check-annotation>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * annotation_level

A string.

=item * blob_href

A string.

=item * end_column

An integer.

=item * end_line

An integer.

=item * message

A string.

=item * path

A string.

=item * raw_details

A string.

=item * start_column

An integer.

=item * start_line

An integer.

=item * title

A string.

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
