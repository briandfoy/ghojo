package Ghojo::Porcelain::DependencyGraph;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::DependencyGraph' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::DependencyGraph - the friendly layer for the dependency graph

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for dependency diffs, software
bills of materials, and dependency snapshots: the work that takes
several of the operations in
L<Ghojo::Plumbing::DependencyGraph>. L<Ghojo> loads it. It gives Ghojo
a method for each operation in L<Ghojo::Plumbing::DependencyGraph>,
and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<dependency_graph_diff_range_p>. The twin takes the same arguments
and returns a L<Mojo::Promise> that resolves to the same result. Every
method returns a result; see L<Ghojo::Engine> for the errors a result
can have.

=head2 Methods

=over 4

=item * dependency_graph_create_repository_snapshot( owner => OWNER, repo => REPO, version => NUMBER, job => HASH_REF, sha => SHA, ref => REF, detector => HASH_REF, scanned => TIMESTAMP [, metadata => HASH_REF, manifests => HASH_REF ] )

Submit a snapshot of a repository's dependencies, and get a
L<Ghojo::Type::Repository::DependencySnapshotResult>.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * dependency_graph_diff_range( owner => OWNER, repo => REPO, basehead => BASE...HEAD [, name => PATH ] )

Get the dependencies added and removed between two commits.

=item * dependency_graph_export_sbom( owner => OWNER, repo => REPO )

Export a repository's software bill of materials (closed down by GitHub).

=item * dependency_graph_fetch_sbom_report( owner => OWNER, repo => REPO, sbom_uuid => UUID )

Fetch a software bill of materials that was asked for earlier.

=item * dependency_graph_generate_sbom_report( owner => OWNER, repo => REPO )

Ask GitHub to make a software bill of materials for a repository.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::DependencyGraph>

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
