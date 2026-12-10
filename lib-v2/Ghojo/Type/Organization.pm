package Ghojo::Type::Organization;
use v5.40;
use parent qw(Ghojo::Type::Owner);

sub _accepts ( $class ) {
	qw(
		advanced_security_enabled_for_new_repositories
		archived_at
		avatar_url
		billing_email
		blog
		collaborators
		company
		created_at
		default_repository_branch
		default_repository_permission
		dependabot_alerts_enabled_for_new_repositories
		dependabot_security_updates_enabled_for_new_repositories
		dependency_graph_enabled_for_new_repositories
		deploy_keys_enabled_for_repositories
		description
		disk_usage
		display_commenter_full_name_setting_enabled
		email
		events_url
		followers
		following
		has_organization_projects
		has_repository_projects
		hooks_url
		html_url
		id
		is_verified
		issues_url
		location
		login
		members_allowed_repository_creation_type
		members_can_change_repo_visibility
		members_can_create_internal_repositories
		members_can_create_pages
		members_can_create_private_pages
		members_can_create_private_repositories
		members_can_create_public_pages
		members_can_create_public_repositories
		members_can_create_repositories
		members_can_create_teams
		members_can_delete_issues
		members_can_delete_repositories
		members_can_fork_private_repositories
		members_can_invite_outside_collaborators
		members_can_view_dependency_insights
		members_url
		name
		node_id
		owned_private_repos
		plan
		private_gists
		public_gists
		public_members_url
		public_repos
		readers_can_create_discussions
		repos_url
		secret_scanning_enabled_for_new_repositories
		secret_scanning_push_protection_custom_link
		secret_scanning_push_protection_custom_link_enabled
		secret_scanning_push_protection_enabled_for_new_repositories
		total_private_repos
		twitter_username
		two_factor_requirement_enabled
		type
		updated_at
		url
		web_commit_signoff_required
		);
	}

sub _datetime_fields ( $class ) { qw(created_at updated_at archived_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Organization - a GitHub organization

=head1 SYNOPSIS

	use Ghojo::Type::Organization;

	my $org = Ghojo::Type::Organization->new( {
		login      => 'github',
		id         => 1,
		name       => 'GitHub',
		created_at => '2008-01-14T04:33:35Z',
		} );

	say $org->login;                       # github
	say $org->name;                        # GitHub
	say $org->created_at->as_utc_string;   # 2008-01-14T04:33:35Z

=head1 DESCRIPTION

This represents a GitHub organization: an account that people share,
which owns repositories and has members and teams. Organizations are
not users, though both can own repositories (see L<Ghojo::Type::Owner>).

GitHub sends an organization in two sizes. Lists of organizations, such
as C</organizations>, C</user/orgs>, and C</users/{username}/orgs>,
and an organization inside another record, such as a membership, send
the short record: the login, the IDs, the avatar, the description, and
URLs. C</orgs/{org}> sends the full record, which adds the profile
(C<name>, C<company>, C<blog>, and so on), counts of repositories and
followers, and the organization's settings. Some settings and counts,
such as C<billing_email>, C<plan>, and C<total_private_repos>, come
only to the organization's owners.

A team's C<organization> is the full record too, without the newest
settings.

It comes from these API schemas:

=over 4

=item * C<organization-simple>

=item * C<organization-full>

=item * C<team-organization>

=back

=over 4

=item * new( HASH_REF )

Create a new organization from HASH_REF, an organization as GitHub
sends it. It warns about each key that is not an organization field and
leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * advanced_security_enabled_for_new_repositories

A boolean. Whether GitHub Advanced Security is turned on for new
repositories. Only for owners and security managers. GitHub is closing
this down in favor of code security configurations.

=item * archived_at

A L<Ghojo::Type::Value::DateTime>. When the organization was archived,
or C<undef> if it isn't archived. Only in the full record.

=item * avatar_url

A URL. The organization's avatar image.

=item * billing_email

A string. The address GitHub sends bills to. Only for owners.

=item * blog

A string. The website from the organization's profile. Only in the full
record.

=item * collaborators

An integer. How many collaborators the organization's private
repositories have, or C<undef> if it has more than 50,000 private
repositories. Only for owners.

=item * company

A string. The company from the organization's profile. Only in the full
record.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the organization was created.
Only in the full record.

=item * default_repository_branch

A string. The default branch for new repositories, such as C<main>.
Only for owners.

=item * default_repository_permission

A string. What members can do in the organization's repositories by
default: C<read>, C<write>, C<admin>, or C<none>. Only for owners.

=item * dependabot_alerts_enabled_for_new_repositories

A boolean. Whether Dependabot alerts are turned on for new
repositories. Only for owners and security managers. GitHub is closing
this down in favor of code security configurations.

=item * dependabot_security_updates_enabled_for_new_repositories

A boolean. Whether Dependabot security updates are turned on for new
repositories. Only for owners and security managers. GitHub is closing
this down in favor of code security configurations.

=item * dependency_graph_enabled_for_new_repositories

A boolean. Whether the dependency graph is turned on for new
repositories. Only for owners and security managers. GitHub is closing
this down in favor of code security configurations.

=item * deploy_keys_enabled_for_repositories

A boolean. Whether the organization's repositories can use deploy
keys. Only for owners.

=item * description

A string. The organization's description, or C<undef> if it has none.

=item * disk_usage

An integer. How much disk space the organization's repositories use,
in kilobytes. Only for owners.

=item * display_commenter_full_name_setting_enabled

A boolean. Whether comments show the commenter's profile name as well
as the login. Only for owners.

=item * email

A string. The organization's public email address, or C<undef> if it
doesn't show one. Only in the full record.

=item * events_url

A URL. The API URL for the organization's events.

=item * followers

An integer. How many users follow the organization. Only in the full
record.

=item * following

An integer. How many users the organization follows. Only in the full
record.

=item * has_organization_projects

A boolean. Whether the organization can have projects. Only in the full
record.

=item * has_repository_projects

A boolean. Whether the organization's repositories can have projects.
Only in the full record.

=item * hooks_url

A URL. The API URL for the organization's webhooks.

=item * html_url

A URL. The organization's page on GitHub. Only in the full record.

=item * id

An integer. The organization's numeric ID, which never changes, even if
the login does.

=item * is_verified

A boolean. Whether GitHub verified the organization's domain. Only in
the full record.

=item * issues_url

A URL. The API URL for the organization's issues.

=item * location

A string. The location from the organization's profile. Only in the
full record.

=item * login

A string. The organization's name in URLs, such as C<github>.

=item * members_allowed_repository_creation_type

A string. Which repositories members can create, such as C<all>,
C<private>, or C<none>. Only for owners.

=item * members_can_change_repo_visibility

A boolean. Whether members with admin access can change a repository's
visibility. Only for owners.

=item * members_can_create_internal_repositories

A boolean. Whether members can create internal repositories, on GitHub
Enterprise Cloud. Only for owners.

=item * members_can_create_pages

A boolean. Whether members can publish GitHub Pages sites. Only for
owners.

=item * members_can_create_private_pages

A boolean. Whether members can publish private GitHub Pages sites. Only
for owners.

=item * members_can_create_private_repositories

A boolean. Whether members can create private repositories. Only for
owners.

=item * members_can_create_public_pages

A boolean. Whether members can publish public GitHub Pages sites. Only
for owners.

=item * members_can_create_public_repositories

A boolean. Whether members can create public repositories. Only for
owners.

=item * members_can_create_repositories

A boolean. Whether members can create repositories at all. Only for
owners.

=item * members_can_create_teams

A boolean. Whether members can create teams. Only for owners.

=item * members_can_delete_issues

A boolean. Whether members with admin access can delete issues. Only
for owners.

=item * members_can_delete_repositories

A boolean. Whether members with admin access can delete or transfer
repositories. Only for owners.

=item * members_can_fork_private_repositories

A boolean. Whether members can fork the organization's private
repositories. Only for owners.

=item * members_can_invite_outside_collaborators

A boolean. Whether members can invite people outside the organization
to its repositories. Only for owners.

=item * members_can_view_dependency_insights

A boolean. Whether members can see the organization's dependency
insights. Only for owners.

=item * members_url

A URL template for the organization's members, such as
C<https://api.github.com/orgs/github/members{/member}>.

=item * name

A string. The organization's display name, such as C<GitHub>. Only in
the full record.

=item * node_id

A string. The organization's ID in GitHub's GraphQL API.

=item * owned_private_repos

An integer. How many private repositories the organization owns. Only
for owners.

=item * plan

A hash reference of the organization's GitHub plan, with C<name>,
C<space>, C<private_repos>, C<filled_seats>, and C<seats>. Only for
owners.

=item * private_gists

An integer. How many secret gists the organization has. Only for
owners.

=item * public_gists

An integer. How many public gists the organization has. Only in the
full record.

=item * public_members_url

A URL template for the organization's public members, such as
C<https://api.github.com/orgs/github/public_members{/member}>.

=item * public_repos

An integer. How many public repositories the organization has. Only in
the full record.

=item * readers_can_create_discussions

A boolean. Whether people with read access can start discussions. Only
for owners.

=item * repos_url

A URL. The API URL for the organization's repositories.

=item * secret_scanning_enabled_for_new_repositories

A boolean. Whether secret scanning is turned on for new repositories.
Only for owners and security managers. GitHub is closing this down in
favor of code security configurations.

=item * secret_scanning_push_protection_custom_link

A string. A URL that GitHub shows to people that push protection stops
from pushing a secret. Only for owners.

=item * secret_scanning_push_protection_custom_link_enabled

A boolean. Whether GitHub shows C<secret_scanning_push_protection_custom_link>.
Only for owners.

=item * secret_scanning_push_protection_enabled_for_new_repositories

A boolean. Whether secret scanning push protection is turned on for new
repositories. Only for owners and security managers. GitHub is closing
this down in favor of code security configurations.

=item * total_private_repos

An integer. How many private repositories the organization has. Only
for owners.

=item * twitter_username

A string. The X (Twitter) username from the organization's profile.
Only in the full record.

=item * two_factor_requirement_enabled

A boolean. Whether members must use two-factor authentication. Only
for owners.

=item * type

A string. The kind of account, C<Organization>. Only in the full
record.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the organization was last
updated. Only in the full record.

=item * url

A URL. The organization's API URL.

=item * web_commit_signoff_required

A boolean. Whether commits made on the web must be signed off. Only in
the full record.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * About organizations

L<https://docs.github.com/en/organizations/collaborating-with-groups-in-organizations/about-organizations>

=item * The REST endpoints for organizations

L<https://docs.github.com/en/rest/orgs/orgs?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<organization-simple>, C<organization-full>, and C<team-organization> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
