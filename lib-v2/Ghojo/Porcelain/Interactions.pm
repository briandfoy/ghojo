package Ghojo::Porcelain::Interactions;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Interactions' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Interactions - the friendly layer for interaction limits

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for interaction limits and pull
request creation caps: the work that takes several of the operations
in L<Ghojo::Plumbing::Interactions>. L<Ghojo> loads it. It gives Ghojo
a method for each operation in L<Ghojo::Plumbing::Interactions>, and
has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<interactions_get_restrictions_for_repo_p>. The twin takes the same
arguments and returns a L<Mojo::Promise> that resolves to the same
result. Every method returns a result; see L<Ghojo::Engine> for the
errors a result can have.

=head2 Methods

=over 4

=item * interactions_remove_pull_request_bypass_list_for_repo( owner => OWNER, repo => REPO, users => ARRAY_REF )

Remove users from a repository's pull request creation cap bypass list.

=item * interactions_remove_restrictions_for_authenticated_user

Remove the interaction restrictions from the token user's public repositories.

=item * interactions_remove_restrictions_for_org( org => ORG )

Remove the interaction restrictions from an organization's public repositories.

=item * interactions_remove_restrictions_for_repo( owner => OWNER, repo => REPO )

Remove the interaction restrictions from a repository.

=item * interactions_set_pull_request_bypass_list_for_repo( owner => OWNER, repo => REPO, users => ARRAY_REF )

Add users to a repository's pull request creation cap bypass list.

=item * interactions_set_restrictions_for_authenticated_user( limit => LIMIT [, expiry => EXPIRY ] )

Restrict who can interact with the token user's public repositories.

=item * interactions_set_restrictions_for_org( org => ORG, limit => LIMIT [, expiry => EXPIRY ] )

Restrict who can interact with an organization's public repositories.

=item * interactions_set_restrictions_for_repo( owner => OWNER, repo => REPO, limit => LIMIT [, expiry => EXPIRY ] )

Restrict who can interact with a repository.

=item * interactions_update_pull_request_creation_cap_for_org( org => ORG, enabled => BOOLEAN [, max_open_pull_requests => COUNT, include_drafts => BOOLEAN ] )

Change an organization's cap on open pull requests per user.

=item * interactions_update_pull_request_creation_cap_for_repo( owner => OWNER, repo => REPO, enabled => BOOLEAN [, max_open_pull_requests => COUNT, include_drafts => BOOLEAN ] )

Change a repository's cap on open pull requests per user.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * interactions_get_pull_request_bypass_list_for_repo( owner => OWNER, repo => REPO )

List the users who bypass a repository's pull request creation cap.

=item * interactions_get_pull_request_creation_cap_for_org( org => ORG )

Get an organization's cap on open pull requests per user.

=item * interactions_get_pull_request_creation_cap_for_repo( owner => OWNER, repo => REPO )

Get a repository's cap on open pull requests per user.

=item * interactions_get_restrictions_for_authenticated_user

Get the interaction restrictions on the token user's public repositories.

=item * interactions_get_restrictions_for_org( org => ORG )

Get the interaction restrictions on an organization's public repositories.

=item * interactions_get_restrictions_for_repo( owner => OWNER, repo => REPO )

Get the interaction restrictions on a repository.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Interactions>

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
