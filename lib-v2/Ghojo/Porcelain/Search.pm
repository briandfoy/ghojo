package Ghojo::Porcelain::Search;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Search' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Search - the friendly layer for search

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for searching code, commits,
issues and pull requests, labels, repositories, topics, and users: the
work that takes several of the operations in L<Ghojo::Plumbing::Search>.
L<Ghojo> loads it. It gives Ghojo a method for each operation in
L<Ghojo::Plumbing::Search>, and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<search_repos_p>. The twin takes the same arguments and returns a
L<Mojo::Promise> that resolves to the same result. Every method
returns a result; see L<Ghojo::Engine> for the errors a result can
have.

=head2 Methods

=over 4

=item * search_code( q => QUERY [, sort => SORT, order => ORDER, per_page => N, page => N ] )

Search the code in repositories' default branches for QUERY, as a list
of L<Ghojo::Type::Search::CodeResultItem> objects. It needs a token.

=item * search_commits( q => QUERY [, sort => SORT, order => ORDER, per_page => N, page => N ] )

Search the commits in repositories' default branches for QUERY, as a
list of L<Ghojo::Type::Search::CommitResultItem> objects. SORT can be
C<author-date> or C<committer-date>.

=item * search_issues_and_pull_requests( q => QUERY [, sort => SORT, order => ORDER, per_page => N, page => N, advanced_search => BOOLEAN, search_type => TYPE ] )

Search issues and pull requests for QUERY, as a list of
L<Ghojo::Type::Search::IssueResultItem> objects. TYPE can be
C<semantic> or C<hybrid> instead of the default lexical search.

=item * search_labels( repository_id => ID, q => QUERY [, sort => SORT, order => ORDER, per_page => N, page => N ] )

Search the names and descriptions of the labels in the repository with
id ID for the keywords in QUERY, as a list of
L<Ghojo::Type::Search::LabelResultItem> objects.

=item * search_repos( q => QUERY [, sort => SORT, order => ORDER, per_page => N, page => N ] )

Search repositories for QUERY, as a list of
L<Ghojo::Type::Search::RepoResultItem> objects. SORT can be C<stars>,
C<forks>, C<help-wanted-issues>, or C<updated>.

=item * search_topics( q => QUERY [, per_page => N, page => N ] )

Search topics for QUERY, as a list of
L<Ghojo::Type::Search::TopicResultItem> objects.

=item * search_users( q => QUERY [, sort => SORT, order => ORDER, per_page => N, page => N ] )

Search the publicly visible users for QUERY, as a list of
L<Ghojo::Type::Search::UserResultItem> objects. SORT can be
C<followers>, C<repositories>, or C<joined>.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Search>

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
