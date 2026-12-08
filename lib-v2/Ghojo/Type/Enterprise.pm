package Ghojo::Type::Enterprise;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		avatar_url
		created_at
		description
		html_url
		id
		name
		node_id
		slug
		updated_at
		website_url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Enterprise - a GitHub enterprise

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<enterprise>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * avatar_url

A URL.

=item * created_at

A timestamp.

=item * description

A string. A short description of the enterprise.

=item * html_url

A URL.

=item * id

An integer. Unique identifier of the enterprise.

=item * name

A string. The name of the enterprise.

=item * node_id

A string.

=item * slug

A string. The slug url identifier for the enterprise.

=item * updated_at

A timestamp.

=item * website_url

A URL. The enterprise's website URL.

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
