package Ghojo::Porcelain::AgentMerge;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::AgentMerge' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::AgentMerge - the friendly layer for Copilot Agent Merge

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for Copilot Agent Merge on pull
requests: the work that takes several of the operations in
L<Ghojo::Plumbing::AgentMerge>. L<Ghojo> loads it. It gives Ghojo a
method for each operation in L<Ghojo::Plumbing::AgentMerge>, and has
no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<agent_merge_get_agent_merge_enrollment_p>. The twin takes the same
arguments and returns a L<Mojo::Promise> that resolves to the same
result. Every method returns a result; see L<Ghojo::Engine> for the
errors a result can have.

=head2 Methods

=over 4

=item * agent_merge_delete_agent_merge_enrollment( owner => OWNER, repo => REPO, pull_number => NUMBER )

Disable Agent Merge for a pull request.

=item * agent_merge_put_agent_merge_enrollment( owner => OWNER, repo => REPO, pull_number => NUMBER, allowed_actions => ARRAY_REF )

Turn on Agent Merge for a pull request, or change what Copilot may do
on it, and get the configuration as a
L<Ghojo::Type::Repository::PullRequest::AgentMerge>.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * agent_merge_get_agent_merge_enrollment( owner => OWNER, repo => REPO, pull_number => NUMBER )

Get the Agent Merge configuration for a pull request.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::AgentMerge>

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
