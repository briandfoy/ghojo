package Ghojo::Type::Repository::Commit::Identity;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		date
		email
		name
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Commit::Identity - the author or committer recorded in a commit: name, email, date

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<git-user>

=item * C<nullable-git-user>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * date

A timestamp.

=item * email

A string.

=item * name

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
