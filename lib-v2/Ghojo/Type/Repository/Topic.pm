package Ghojo::Type::Repository::Topic;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		names
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Topic - a repository's topics

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Topic;

	my $topics = Ghojo::Type::Repository::Topic->new( {
		names => [ qw(octocat atom electron api) ],
		} );

	say join ' ', $topics->names->@*;  # octocat atom electron api

=head1 DESCRIPTION

This represents the topics of a repository, the words that classify it
on GitHub, such as C<perl> or C<github-api>. GitHub stores topics in
lowercase.

Topics come from the C</repos/{owner}/{repo}/topics> endpoints, which
get a repository's topics and replace all of them.

It comes from these API schemas:

=over 4

=item * C<topic>

=back

=over 4

=item * new( HASH_REF )

Create a new set of topics from HASH_REF, topics as GitHub sends them.
It warns about each key that is not a topic field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * names

An array reference of the repository's topics, which is empty if it has
none.

=back

=head1 SEE ALSO

=over 4

=item * Classifying your repository with topics

L<https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/classifying-your-repository-with-topics>

=item * The REST endpoints for a repository's topics

L<https://docs.github.com/en/rest/repos/repos?apiVersion=2026-03-10#get-all-repository-topics>

=item * GitHub's OpenAPI description of the REST API, which defines the C<topic> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

L<https://github.com/github/rest-api-description>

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
