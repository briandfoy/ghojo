package Ghojo::Porcelain::Git;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Git' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Git - the friendly layer for the Git database

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for a repository's Git database:
the work that takes several of the operations in
L<Ghojo::Plumbing::Git>. L<Ghojo> loads it. It gives Ghojo a method
for each operation in L<Ghojo::Plumbing::Git>, and has no other
behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<git_get_ref_p>. The twin takes the same arguments and returns a
L<Mojo::Promise> that resolves to the same result. Every method
returns a result; see L<Ghojo::Engine> for the errors a result can
have.

=head2 Methods

=over 4

=item * git_create_blob( owner => OWNER, repo => REPO, content => TEXT [, encoding => ENCODING ] )

Store content as a blob in the repository's Git database. A success
holds a L<Ghojo::Type::Repository::Blob> with the new blob's C<sha>
and C<url>.

=item * git_create_commit( owner => OWNER, repo => REPO, message => TEXT, tree => SHA [, parents => ARRAY_REF, author => HASH_REF, committer => HASH_REF, signature => TEXT ] )

Create a commit object without moving any branch. A success holds the
new L<Ghojo::Type::Repository::Commit>.

=item * git_create_ref( owner => OWNER, repo => REPO, ref => REF, sha => SHA )

Create a reference, such as a branch or a tag, pointing at a SHA. A
success holds the new L<Ghojo::Type::Repository::GitRef>.

=item * git_create_tag( owner => OWNER, repo => REPO, tag => NAME, message => TEXT, object => SHA, type => TYPE [, tagger => HASH_REF ] )

Create an annotated tag object. A success holds the new
L<Ghojo::Type::Repository::GitTag>.

=item * git_create_tree( owner => OWNER, repo => REPO, tree => ARRAY_REF [, base_tree => SHA ] )

Create a tree object. A success holds the new
L<Ghojo::Type::Repository::Tree>.

=item * git_delete_ref( owner => OWNER, repo => REPO, ref => REF )

Delete a reference, such as C<heads/feature>.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * git_get_blob( owner => OWNER, repo => REPO, file_sha => SHA )

Get a blob by its SHA.

=item * git_get_commit( owner => OWNER, repo => REPO, commit_sha => SHA )

Get a commit object by its SHA.

=item * git_get_ref( owner => OWNER, repo => REPO, ref => REF )

Get one reference, such as C<heads/main>.

=item * git_get_tag( owner => OWNER, repo => REPO, tag_sha => SHA )

Get an annotated tag object by its SHA.

=item * git_get_tree( owner => OWNER, repo => REPO, tree_sha => SHA [, recursive => VALUE ] )

Get a tree object, optionally with everything under it.

=item * git_list_matching_refs( owner => OWNER, repo => REPO, ref => REF )

List the references whose names start with REF.

=item * git_update_ref( owner => OWNER, repo => REPO, ref => REF, sha => SHA [, force => BOOLEAN ] )

Point a reference at a new SHA.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Git>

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
