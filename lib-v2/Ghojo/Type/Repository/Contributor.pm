package Ghojo::Type::Repository::Contributor;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		avatar_url
		contributions
		email
		events_url
		followers_url
		following_url
		gists_url
		gravatar_id
		html_url
		id
		login
		name
		node_id
		organizations_url
		received_events_url
		repos_url
		site_admin
		starred_url
		subscriptions_url
		type
		url
		user_view_type
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Contributor - a contributor to a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Contributor;

	my $contributor = Ghojo::Type::Repository::Contributor->new( {
		login         => 'octocat',
		id            => 1,
		type          => 'User',
		contributions => 32,
		} );

	say $contributor->login;          # octocat
	say $contributor->contributions;  # 32

=head1 DESCRIPTION

This represents someone who committed to a repository, with how many
commits they made.

Contributors come from the C</repos/{owner}/{repo}/contributors>
endpoint. A contributor that GitHub matched to an account has the
account's short user record, the same fields as a short
L<Ghojo::Type::User>. When the endpoint is asked to include anonymous
contributors, one that GitHub matched to no account has only C<type>
C<Anonymous>, the C<name> and C<email> from the commits, and
C<contributions>.

It comes from these API schemas:

=over 4

=item * C<contributor>

=back

=over 4

=item * new( HASH_REF )

Create a new contributor from HASH_REF, a contributor as GitHub sends
it. It warns about each key that is not a contributor field and leaves
it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>. Only C<contributions>, C<type>, and, for an
anonymous contributor, C<name> and C<email> are in every contributor.

=over 4

=item * avatar_url

A URL. The account's avatar image.

=item * contributions

An integer. How many commits the contributor made to the repository.

=item * email

A string. The email address from an anonymous contributor's commits.

=item * events_url

A URL template for the account's events.

=item * followers_url

A URL. The API URL for the account's followers.

=item * following_url

A URL template for the users the account follows.

=item * gists_url

A URL template for the account's gists.

=item * gravatar_id

A string. A Gravatar ID, which GitHub now always sends empty.

=item * html_url

A URL. The account's page on GitHub.

=item * id

An integer. The account's numeric ID.

=item * login

A string. The account's username.

=item * name

A string. The name from an anonymous contributor's commits.

=item * node_id

A string. The account's GraphQL identifier.

=item * organizations_url

A URL. The API URL for the account's public organization memberships.

=item * received_events_url

A URL. The API URL for the events the account receives.

=item * repos_url

A URL. The API URL for the account's public repositories.

=item * site_admin

A boolean. Whether the account administers this GitHub site.

=item * starred_url

A URL template for the repositories the account starred.

=item * subscriptions_url

A URL. The API URL for the repositories the account watches.

=item * type

A string. The kind of contributor: C<User> or C<Bot> for an account,
or C<Anonymous>.

=item * url

A URL. The account's API URL.

=item * user_view_type

A string. Which view of the account GitHub sent, C<public> or
C<private>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoint that lists a repository's contributors

L<https://docs.github.com/en/rest/repos/repos?apiVersion=2026-03-10#list-repository-contributors>

=item * GitHub's OpenAPI description of the REST API, which defines the C<contributor> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
