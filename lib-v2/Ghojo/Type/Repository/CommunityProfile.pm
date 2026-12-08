package Ghojo::Type::Repository::CommunityProfile;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		content_reports_enabled
		description
		documentation
		files
		health_percentage
		updated_at
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::CommunityProfile - a repository's community health metrics

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<community-profile>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * content_reports_enabled

A boolean.

=item * description

A string.

=item * documentation

A string.

=item * files

An object.

=item * health_percentage

An integer.

=item * updated_at

A timestamp.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::License>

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
