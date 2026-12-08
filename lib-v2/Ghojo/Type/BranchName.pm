package Ghojo::Type::BranchName;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		full_name
		name
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::BranchName - the address of a branch: a FullName and a branch name

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * full_name

A L<Ghojo::Type::FullName>. The repository the branch is in.

=item * name

A string. The name of the branch.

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
