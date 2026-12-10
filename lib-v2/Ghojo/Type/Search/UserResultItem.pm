package Ghojo::Type::Search::UserResultItem;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		avatar_url
		bio
		blog
		company
		created_at
		email
		events_url
		followers
		followers_url
		following
		following_url
		gists_url
		gravatar_id
		hireable
		html_url
		id
		location
		login
		name
		node_id
		organizations_url
		public_gists
		public_repos
		received_events_url
		repos_url
		score
		site_admin
		starred_url
		subscriptions_url
		suspended_at
		text_matches
		type
		updated_at
		url
		user_view_type
		);
	}

sub _datetime_fields ( $class ) { qw(created_at suspended_at updated_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Search::UserResultItem - an account that matched a user search

=head1 SYNOPSIS

	use Ghojo::Type::Search::UserResultItem;

	my $item = Ghojo::Type::Search::UserResultItem->new( {
		login => 'octocat',
		id    => 583231,
		score => 1,
		} );

	say $item->login;  # octocat

=head1 DESCRIPTION

This represents one user or organization account that matched a user
search, with how well it matched. The C</search/users> endpoint sends
a list of them.

It comes from these API schemas:

=over 4

=item * C<user-search-result-item>

=back

=over 4

=item * new( HASH_REF )

Create a new user search result from HASH_REF, one item as GitHub sends
it. It warns about each key that is not a user search result field and
leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * avatar_url

A URL. The account's avatar image.

=item * bio

A string. The account's profile bio, or C<undef>.

=item * blog

A string. The account's website, or C<undef>.

=item * company

A string. The account's company, or C<undef>.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the account was created.

=item * email

A string. The account's public email address, or C<undef>.

=item * events_url

A string. The API URL template for the account's events.

=item * followers

An integer. How many people follow the account.

=item * followers_url

A URL. The API URL for the account's followers.

=item * following

An integer. How many people the account follows.

=item * following_url

A string. The API URL template for the people the account follows.

=item * gists_url

A string. The API URL template for the account's gists.

=item * gravatar_id

A string. The account's Gravatar ID, usually empty, or C<undef>.

=item * hireable

A boolean. Whether the account is open to job offers, or C<undef>.

=item * html_url

A URL. The account's profile page.

=item * id

An integer. GitHub's unique identifier for the account.

=item * location

A string. The account's location, or C<undef>.

=item * login

A string. The account's username.

=item * name

A string. The account's display name, or C<undef>.

=item * node_id

A string. GitHub's GraphQL identifier for the account.

=item * organizations_url

A URL. The API URL for the account's organizations.

=item * public_gists

An integer. How many public gists the account has.

=item * public_repos

An integer. How many public repositories the account has.

=item * received_events_url

A URL. The API URL for the events the account received.

=item * repos_url

A URL. The API URL for the account's repositories.

=item * score

A number. How well the account matched the query.

=item * site_admin

A boolean. Whether the account is a GitHub site administrator.

=item * starred_url

A string. The API URL template for the repositories the account
starred.

=item * subscriptions_url

A URL. The API URL for the repositories the account watches.

=item * suspended_at

A L<Ghojo::Type::Value::DateTime>. When the account was suspended, or
C<undef>.

=item * text_matches

A list of hashes, one for each matching fragment, each with
C<object_url>, C<object_type>, C<property>, C<fragment>, and
C<matches>. GitHub sends it only when the request asks for the
C<text-match> media type.

=item * type

A string. The kind of account, C<User> or C<Organization>.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the account last changed.

=item * url

A URL. The API URL for the account.

=item * user_view_type

A string. How much of the account GitHub shows, such as C<public>.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * Searching users

L<https://docs.github.com/en/search-github/searching-on-github/searching-users>

=item * The REST endpoints for search

L<https://docs.github.com/en/rest/search/search?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<user-search-result-item> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
