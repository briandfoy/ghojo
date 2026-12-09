package Ghojo::Type::User;
use v5.40;
use parent qw(Ghojo::Type::Owner);

sub _accepts ( $class ) {
	qw(
		avatar_url
		bio
		blog
		business_plus
		collaborators
		company
		created_at
		disk_usage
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
		ldap_dn
		location
		login
		name
		node_id
		notification_email
		organizations_url
		owned_private_repos
		permissions
		plan
		private_gists
		public_gists
		public_repos
		received_events_url
		repos_url
		role_name
		site_admin
		starred_at
		starred_url
		subscriptions_url
		total_private_repos
		twitter_username
		two_factor_authentication
		type
		updated_at
		url
		user
		user_view_type
		);
	}

sub _user_fields ( $class ) { qw(user) }

sub _datetime_fields ( $class ) { qw(created_at updated_at starred_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::User - a GitHub user account

=head1 SYNOPSIS

	use Ghojo::Type::User;

	my $user = Ghojo::Type::User->new( {
		login      => 'octocat',
		id         => 1,
		name       => 'monalisa octocat',
		created_at => '2008-01-14T04:33:35Z',
		} );

	say $user->login;                       # octocat
	say $user->name;                        # monalisa octocat
	say $user->created_at->as_utc_string;   # 2008-01-14T04:33:35Z

=head1 DESCRIPTION

This represents a GitHub user account: a person, or a bot such as an
app's account. Organizations are not users, though both can own
repositories (see L<Ghojo::Type::Owner>).

GitHub sends a user in two sizes. Most responses that mention a user,
such as the author of a commit or the owner of a repository, send the
short record: the login, the IDs, the avatar, and URLs. The
C</user>, C</users/{username}>, and C</user/{account_id}> endpoints
send the full record, which adds the profile (C<name>, C<bio>,
C<company>, and so on) and counts of followers, repositories, and
gists. When you ask about your own account, GitHub also sends private
details, such as C<plan> and C<two_factor_authentication>.

A collaborator on a repository is a user with the collaborator's
C<permissions> and C<role_name>. A stargazer is a C<user> with the
time they starred the repository, C<starred_at>.

It comes from these API schemas:

=over 4

=item * C<simple-user>

=item * C<nullable-simple-user>

=item * C<private-user>

=item * C<public-user>

=item * C<collaborator>

=item * C<nullable-collaborator>

=item * C<stargazer>

=back

=over 4

=item * new( HASH_REF )

Create a new user from HASH_REF, a user as GitHub sends it. It warns
about each key that is not a user field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * avatar_url

A URL. The user's avatar image.

=item * bio

A string. The bio from the user's profile. Only in the full record.

=item * blog

A string. The website from the user's profile, which may be empty. Only
in the full record.

=item * business_plus

A boolean. Whether the account is on GitHub's Business Plus plan. Only
for your own account.

=item * collaborators

An integer. How many collaborators the user's private repositories
have. Only for your own account.

=item * company

A string. The company from the user's profile. Only in the full record.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the account was created. Only
in the full record.

=item * disk_usage

An integer. How much disk space the user's repositories use, in
kilobytes. Only for your own account.

=item * email

A string. The user's public email address, or C<undef> if they don't
show one.

=item * events_url

A URL template for the user's events, such as
C<https://api.github.com/users/octocat/events{/privacy}>.

=item * followers

An integer. How many users follow this user. Only in the full record.

=item * followers_url

A URL. The API URL for the users who follow this user.

=item * following

An integer. How many users this user follows. Only in the full record.

=item * following_url

A URL template for the users this user follows, such as
C<https://api.github.com/users/octocat/following{/other_user}>.

=item * gists_url

A URL template for the user's gists, such as
C<https://api.github.com/users/octocat/gists{/gist_id}>.

=item * gravatar_id

A string. A Gravatar ID, which GitHub now always sends empty.

=item * hireable

A boolean. Whether the user's profile says they are available for
hire. Only in the full record.

=item * html_url

A URL. The user's page on GitHub.

=item * id

An integer. The user's numeric ID, which never changes, even if the
login does.

=item * ldap_dn

A string. The user's LDAP distinguished name, on GitHub Enterprise
Server with LDAP sign-in. Only for your own account.

=item * location

A string. The location from the user's profile. Only in the full
record.

=item * login

A string. The user's username, such as C<octocat>. The user can change
it.

=item * name

A string. The user's display name, such as C<monalisa octocat>.

=item * node_id

A string. The user's ID in GitHub's GraphQL API.

=item * notification_email

A string. The address GitHub sends the user's notifications to. Only
for your own account.

=item * organizations_url

A URL. The API URL for the user's public organization memberships.

=item * owned_private_repos

An integer. How many private repositories the user owns. Only for your
own account.

=item * permissions

A hash reference of what a collaborator can do in the repository, with
the booleans C<admin>, C<maintain>, C<push>, C<triage>, and C<pull>.
Only for a collaborator.

=item * plan

A hash reference of the account's GitHub plan, with C<name>, C<space>,
C<private_repos>, and C<collaborators>. Only for your own account.

=item * private_gists

An integer. How many secret gists the user has. Only for your own
account.

=item * public_gists

An integer. How many public gists the user has. Only in the full
record.

=item * public_repos

An integer. How many public repositories the user has. Only in the full
record.

=item * received_events_url

A URL. The API URL for the events the user receives.

=item * repos_url

A URL. The API URL for the user's public repositories.

=item * role_name

A string. A collaborator's role in the repository, such as C<admin>,
C<write>, or C<read>. Only for a collaborator.

=item * site_admin

A boolean. Whether the user administers this GitHub site: GitHub staff
on github.com, or an administrator on GitHub Enterprise Server.

=item * starred_at

A L<Ghojo::Type::Value::DateTime>. When the user starred the
repository. Only for a stargazer, or when you ask for star times.

=item * starred_url

A URL template for the repositories the user starred, such as
C<https://api.github.com/users/octocat/starred{/owner}{/repo}>.

=item * subscriptions_url

A URL. The API URL for the repositories the user watches.

=item * total_private_repos

An integer. How many private repositories the user can see, including
ones they don't own. Only for your own account.

=item * twitter_username

A string. The X (Twitter) username from the user's profile. Only in the
full record.

=item * two_factor_authentication

A boolean. Whether the account uses two-factor authentication. Only for
your own account.

=item * type

A string. The kind of account, such as C<User> or C<Bot>.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the account was last updated.
Only in the full record.

=item * url

A URL. The user's API URL.

=item * user

A L<Ghojo::Type::User>. The user who starred the repository. Only for a
stargazer.

=item * user_view_type

A string. Which view of the user GitHub sent, C<public> or C<private>.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::User>

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * About your personal account

L<https://docs.github.com/en/account-and-profile/setting-up-and-managing-your-personal-account-on-github>

=item * The REST endpoints for users

L<https://docs.github.com/en/rest/users/users?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<simple-user>, C<private-user>, C<public-user>, C<collaborator>, and C<stargazer> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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

__DATA__
{
  "login": "octocat",
  "id": 1,
  "node_id": "MDQ6VXNlcjE=",
  "avatar_url": "https://github.com/images/error/octocat_happy.gif",
  "gravatar_id": "",
  "url": "https://api.github.com/users/octocat",
  "html_url": "https://github.com/octocat",
  "followers_url": "https://api.github.com/users/octocat/followers",
  "following_url": "https://api.github.com/users/octocat/following{/other_user}",
  "gists_url": "https://api.github.com/users/octocat/gists{/gist_id}",
  "starred_url": "https://api.github.com/users/octocat/starred{/owner}{/repo}",
  "subscriptions_url": "https://api.github.com/users/octocat/subscriptions",
  "organizations_url": "https://api.github.com/users/octocat/orgs",
  "repos_url": "https://api.github.com/users/octocat/repos",
  "events_url": "https://api.github.com/users/octocat/events{/privacy}",
  "received_events_url": "https://api.github.com/users/octocat/received_events",
  "type": "User",
  "site_admin": false,
  "name": "monalisa octocat",
  "company": "GitHub",
  "blog": "https://github.com/blog",
  "location": "San Francisco",
  "email": "octocat@github.com",
  "hireable": false,
  "bio": "There once was...",
  "twitter_username": "monatheoctocat",
  "public_repos": 2,
  "public_gists": 1,
  "followers": 20,
  "following": 0,
  "created_at": "2008-01-14T04:33:35Z",
  "updated_at": "2008-01-14T04:33:35Z"
}
