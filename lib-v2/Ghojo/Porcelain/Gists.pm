package Ghojo::Porcelain::Gists;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Gists' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Gists - the friendly layer for gists

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for gists: the work that takes
several of the operations in L<Ghojo::Plumbing::Gists>. L<Ghojo> loads
it. It gives Ghojo a method for each operation in
L<Ghojo::Plumbing::Gists>, and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<gists_get_p>. The twin takes the same arguments and returns a
L<Mojo::Promise> that resolves to the same result. Every method
returns a result; see L<Ghojo::Engine> for the errors a result can
have.

=head2 Methods

=over 4

=item * gists_create( files => HASH_REF [, description => TEXT, public => BOOLEAN ] )

Create a gist for the token user from FILES, and get it as a
L<Ghojo::Type::Gist>.

=item * gists_create_comment( gist_id => ID, body => TEXT )

Comment on the gist, and get the comment as a
L<Ghojo::Type::Gist::Comment>.

=item * gists_fork( gist_id => ID )

Fork the gist for the token user, and get the new fork as a
L<Ghojo::Type::Gist>.

=item * gists_get( gist_id => ID )

Get the gist with that ID, as a L<Ghojo::Type::Gist>.

=item * gists_get_comment( gist_id => ID, comment_id => ID )

Get one of the gist's comments, as a L<Ghojo::Type::Gist::Comment>.

=item * gists_get_revision( gist_id => ID, sha => SHA )

Get the gist as it was at revision SHA, as a L<Ghojo::Type::Gist>.

=item * gists_list( [ since => TIMESTAMP, per_page => N, page => N ] )

Get the token user's gists, as a list of L<Ghojo::Type::Gist>
objects. With C<since>, get only the gists updated after TIMESTAMP.

=item * gists_list_comments( gist_id => ID [, per_page => N, page => N ] )

Get the gist's comments, as a list of L<Ghojo::Type::Gist::Comment>
objects.

=item * gists_list_commits( gist_id => ID [, per_page => N, page => N ] )

Get the gist's revisions, as a list of L<Ghojo::Type::Gist::Commit>
objects.

=item * gists_list_for_user( username => USERNAME [, since => TIMESTAMP, per_page => N, page => N ] )

Get USERNAME's public gists, as a list of L<Ghojo::Type::Gist>
objects. With C<since>, get only the gists updated after TIMESTAMP.

=item * gists_list_forks( gist_id => ID [, per_page => N, page => N ] )

Get the gist's forks, as a list of L<Ghojo::Type::Gist> objects.

=item * gists_list_public( [ since => TIMESTAMP, per_page => N, page => N ] )

Get public gists, as a list of L<Ghojo::Type::Gist> objects. With C<since>, get only the gists updated after TIMESTAMP.

=item * gists_list_starred( [ since => TIMESTAMP, per_page => N, page => N ] )

Get the gists the token user has starred, as a list of
L<Ghojo::Type::Gist> objects. With C<since>, get only the gists
updated after TIMESTAMP.

=item * gists_update( gist_id => ID [, description => TEXT, files => HASH_REF ] )

Change the gist's description or files, and get the updated
L<Ghojo::Type::Gist>. Give at least one of the two.

=item * gists_update_comment( gist_id => ID, comment_id => ID, body => TEXT )

Change the text of one of the gist's comments, and get the updated
L<Ghojo::Type::Gist::Comment>.

=back

Each of these gets the same kind of response from GitHub. This
response returns no message body.

=over 4

=item * gists_delete( gist_id => ID )

Delete the gist.

=item * gists_delete_comment( gist_id => ID, comment_id => ID )

Delete one of the gist's comments.

=item * gists_star( gist_id => ID )

The token user stars the gist.

=item * gists_unstar( gist_id => ID )

The token user unstars the gist.

=back

Each of these answers yes or no. A success holds true for yes and false
for no.

=over 4

=item * gists_check_is_starred( gist_id => ID )

Whether the token user has starred the gist.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Gists>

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
