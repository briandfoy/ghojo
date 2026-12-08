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

=encoding utf8

=head1 NAME

Ghojo::Type::Organization - a GitHub organization

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<organization-simple>

=item * C<organization-full>

=item * C<team-organization>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * advanced_security_enabled_for_new_repositories

A boolean. **Endpoint closing down notice.** Please use code security configurations instead. Only in C<organization-full>.

=item * archived_at

A timestamp. Not in C<organization-simple>.

=item * avatar_url

A string.

=item * billing_email

A string. Not in C<organization-simple>.

=item * blog

A URL. Not in C<organization-simple>.

=item * collaborators

An integer. The number of collaborators on private repositories. Not in C<organization-simple>.

=item * company

A string. Not in C<organization-simple>.

=item * created_at

A timestamp. Not in C<organization-simple>.

=item * default_repository_branch

A string. The default branch for repositories created in this organization. Only in C<organization-full>.

=item * default_repository_permission

A string. Not in C<organization-simple>.

=item * dependabot_alerts_enabled_for_new_repositories

A boolean. **Endpoint closing down notice.** Please use code security configurations instead. Only in C<organization-full>.

=item * dependabot_security_updates_enabled_for_new_repositories

A boolean. **Endpoint closing down notice.** Please use code security configurations instead. Only in C<organization-full>.

=item * dependency_graph_enabled_for_new_repositories

A boolean. **Endpoint closing down notice.** Please use code security configurations instead. Only in C<organization-full>.

=item * deploy_keys_enabled_for_repositories

A boolean. Controls whether or not deploy keys may be added and used for repositories in the organization. Only in C<organization-full>.

=item * description

A string.

=item * disk_usage

An integer. Not in C<organization-simple>.

=item * display_commenter_full_name_setting_enabled

A boolean. Only in C<organization-full>.

=item * email

A string. Not in C<organization-simple>.

=item * events_url

A URL.

=item * followers

An integer. Not in C<organization-simple>.

=item * following

An integer. Not in C<organization-simple>.

=item * has_organization_projects

A boolean. Not in C<organization-simple>.

=item * has_repository_projects

A boolean. Not in C<organization-simple>.

=item * hooks_url

A string.

=item * html_url

A URL. Not in C<organization-simple>.

=item * id

An integer.

=item * is_verified

A boolean. Not in C<organization-simple>.

=item * issues_url

A string.

=item * location

A string. Not in C<organization-simple>.

=item * login

A string.

=item * members_allowed_repository_creation_type

A string. Not in C<organization-simple>.

=item * members_can_change_repo_visibility

A boolean. Only in C<organization-full>.

=item * members_can_create_internal_repositories

A boolean. Not in C<organization-simple>.

=item * members_can_create_pages

A boolean. Not in C<organization-simple>.

=item * members_can_create_private_pages

A boolean. Not in C<organization-simple>.

=item * members_can_create_private_repositories

A boolean. Not in C<organization-simple>.

=item * members_can_create_public_pages

A boolean. Not in C<organization-simple>.

=item * members_can_create_public_repositories

A boolean. Not in C<organization-simple>.

=item * members_can_create_repositories

A boolean. Not in C<organization-simple>.

=item * members_can_create_teams

A boolean. Only in C<organization-full>.

=item * members_can_delete_issues

A boolean. Only in C<organization-full>.

=item * members_can_delete_repositories

A boolean. Only in C<organization-full>.

=item * members_can_fork_private_repositories

A boolean. Not in C<organization-simple>.

=item * members_can_invite_outside_collaborators

A boolean. Only in C<organization-full>.

=item * members_can_view_dependency_insights

A boolean. Only in C<organization-full>.

=item * members_url

A string.

=item * name

A string. Not in C<organization-simple>.

=item * node_id

A string.

=item * owned_private_repos

An integer. Not in C<organization-simple>.

=item * plan

An object. Not in C<organization-simple>.

=item * private_gists

An integer. Not in C<organization-simple>.

=item * public_gists

An integer. Not in C<organization-simple>.

=item * public_members_url

A string.

=item * public_repos

An integer. Not in C<organization-simple>.

=item * readers_can_create_discussions

A boolean. Only in C<organization-full>.

=item * repos_url

A URL.

=item * secret_scanning_enabled_for_new_repositories

A boolean. **Endpoint closing down notice.** Please use code security configurations instead. Only in C<organization-full>.

=item * secret_scanning_push_protection_custom_link

A string. An optional URL string to display to contributors who are blocked from pushing a secret. Only in C<organization-full>.

=item * secret_scanning_push_protection_custom_link_enabled

A boolean. Whether a custom link is shown to contributors who are blocked from pushing a secret by push protection. Only in C<organization-full>.

=item * secret_scanning_push_protection_enabled_for_new_repositories

A boolean. **Endpoint closing down notice.** Please use code security configurations instead. Only in C<organization-full>.

=item * total_private_repos

An integer. Not in C<organization-simple>.

=item * twitter_username

A string. Not in C<organization-simple>.

=item * two_factor_requirement_enabled

A boolean. Not in C<organization-simple>.

=item * type

A string. Not in C<organization-simple>.

=item * updated_at

A timestamp. Not in C<organization-simple>.

=item * url

A URL.

=item * web_commit_signoff_required

A boolean. Not in C<organization-simple>.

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
