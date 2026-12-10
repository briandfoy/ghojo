package Ghojo::Porcelain::PullRequestStacks;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::PullRequestStacks' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::PullRequestStacks - the friendly layer for pull request stacks

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for pull request stacks: the
work that takes several of the operations in
L<Ghojo::Plumbing::PullRequestStacks>. L<Ghojo> loads it. It gives
Ghojo a method for each operation in
L<Ghojo::Plumbing::PullRequestStacks>, and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<pull_request_stacks_list_p>. The twin takes the same arguments and
returns a L<Mojo::Promise> that resolves to the same result. Every
method returns a result; see L<Ghojo::Engine> for the errors a result
can have.

=head2 Methods

=over 4

=item * pull_request_stacks_add( owner => OWNER, repo => REPO, stack_number => NUMBER, pull_requests => ARRAY_REF )

Add pull requests to the top of a stack.

=item * pull_request_stacks_create( owner => OWNER, repo => REPO, pull_requests => ARRAY_REF )

Make a stack from pull requests, listed from the bottom up.

=item * pull_request_stacks_unstack( owner => OWNER, repo => REPO, stack_number => NUMBER )

Take the unmerged pull requests out of a stack. If some pull requests
stay, the result holds the updated stack; if none do, the stack is
gone and the result has no objects.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * pull_request_stacks_get( owner => OWNER, repo => REPO, stack_number => NUMBER )

Get a pull request stack.

=item * pull_request_stacks_list( owner => OWNER, repo => REPO [, pull_request => NUMBER, per_page => N, page => N ] )

List the repository's pull request stacks.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::PullRequestStacks>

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
