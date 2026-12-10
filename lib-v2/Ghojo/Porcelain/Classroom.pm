package Ghojo::Porcelain::Classroom;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Classroom' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Classroom - the friendly layer for GitHub Classroom

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for GitHub Classroom's
classrooms, assignments, and grades: the work that takes several of
the operations in L<Ghojo::Plumbing::Classroom>. L<Ghojo> loads it. It
gives Ghojo a method for each operation in
L<Ghojo::Plumbing::Classroom>, and has no other behaviors yet. GitHub
has closed every one of these operations.

Each method has a twin whose name ends in C<_p>, such as
C<classroom_get_a_classroom_p>. The twin takes the same arguments and
returns a L<Mojo::Promise> that resolves to the same result. Every
method returns a result; see L<Ghojo::Engine> for the errors a result
can have.

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * classroom_get_a_classroom( classroom_id => ID )

Get a classroom. GitHub has closed this operation.

=item * classroom_get_an_assignment( assignment_id => ID )

Get a classroom assignment. GitHub has closed this operation.

=item * classroom_get_assignment_grades( assignment_id => ID )

Get the grades for a classroom assignment. GitHub has closed this
operation.

=item * classroom_list_accepted_assignments_for_an_assignment( assignment_id => ID )

List the accepted assignments for a classroom assignment. GitHub has
closed this operation.

=item * classroom_list_assignments_for_a_classroom( classroom_id => ID )

List the assignments for a classroom. GitHub has closed this
operation.

=item * classroom_list_classrooms

List the token user's classrooms. GitHub has closed this operation.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Classroom>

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
