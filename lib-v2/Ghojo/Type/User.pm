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

=encoding utf8

=head1 NAME

Ghojo::Type::User - a GitHub user account

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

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

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * avatar_url

A URL. Not in C<stargazer>.

=item * bio

A string. Only in C<private-user>, C<public-user>.

=item * blog

A string. Only in C<private-user>, C<public-user>.

=item * business_plus

A boolean. Only in C<private-user>.

=item * collaborators

An integer. Only in C<private-user>, C<public-user>.

=item * company

A string. Only in C<private-user>, C<public-user>.

=item * created_at

A timestamp. Only in C<private-user>, C<public-user>.

=item * disk_usage

An integer. Only in C<private-user>, C<public-user>.

=item * email

A string. Not in C<stargazer>.

=item * events_url

A string. Not in C<stargazer>.

=item * followers

An integer. Only in C<private-user>, C<public-user>.

=item * followers_url

A URL. Not in C<stargazer>.

=item * following

An integer. Only in C<private-user>, C<public-user>.

=item * following_url

A string. Not in C<stargazer>.

=item * gists_url

A string. Not in C<stargazer>.

=item * gravatar_id

A string. Not in C<stargazer>.

=item * hireable

A boolean. Only in C<private-user>, C<public-user>.

=item * html_url

A URL. Not in C<stargazer>.

=item * id

An integer. Not in C<stargazer>.

=item * ldap_dn

A string. Only in C<private-user>.

=item * location

A string. Only in C<private-user>, C<public-user>.

=item * login

A string. Not in C<stargazer>.

=item * name

A string. Not in C<stargazer>.

=item * node_id

A string. Not in C<stargazer>.

=item * notification_email

A string. Only in C<private-user>, C<public-user>.

=item * organizations_url

A URL. Not in C<stargazer>.

=item * owned_private_repos

An integer. Only in C<private-user>, C<public-user>.

=item * permissions

An object. Only in C<collaborator>, C<nullable-collaborator>.

=item * plan

An object. Only in C<private-user>, C<public-user>.

=item * private_gists

An integer. Only in C<private-user>, C<public-user>.

=item * public_gists

An integer. Only in C<private-user>, C<public-user>.

=item * public_repos

An integer. Only in C<private-user>, C<public-user>.

=item * received_events_url

A URL. Not in C<stargazer>.

=item * repos_url

A URL. Not in C<stargazer>.

=item * role_name

A string. Only in C<collaborator>, C<nullable-collaborator>.

=item * site_admin

A boolean. Not in C<stargazer>.

=item * starred_at

A string. Only in C<simple-user>, C<nullable-simple-user>, C<stargazer>.

=item * starred_url

A string. Not in C<stargazer>.

=item * subscriptions_url

A URL. Not in C<stargazer>.

=item * total_private_repos

An integer. Only in C<private-user>, C<public-user>.

=item * twitter_username

A string. Only in C<private-user>, C<public-user>.

=item * two_factor_authentication

A boolean. Only in C<private-user>.

=item * type

A string. Not in C<stargazer>.

=item * updated_at

A timestamp. Only in C<private-user>, C<public-user>.

=item * url

A URL. Not in C<stargazer>.

=item * user

A L<Ghojo::Type::User>. A GitHub user. Only in C<stargazer>.

=item * user_view_type

A string. Not in C<stargazer>.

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
