package Ghojo::Type::Repository::Autolink;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		id
		is_alphanumeric
		key_prefix
		updated_at
		url_template
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Autolink - an autolink reference in a repository

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<autolink>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * id

An integer.

=item * is_alphanumeric

A boolean. Whether this autolink reference matches alphanumeric characters.

=item * key_prefix

A string. The prefix of a key that is linkified.

=item * updated_at

A timestamp.

=item * url_template

A string. A template for the target URL that is generated if a key was found.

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
