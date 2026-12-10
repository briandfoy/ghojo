package Ghojo::Porcelain::Copilot;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Copilot' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Copilot - the friendly layer for Copilot

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for Copilot seats, usage
metrics, content exclusions, and code review and cloud agent settings:
the work that takes several of the operations in
L<Ghojo::Plumbing::Copilot>. L<Ghojo> loads it. It gives Ghojo a
method for each operation in L<Ghojo::Plumbing::Copilot>, and has no
other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<copilot_list_copilot_seats_p>. The twin takes the same arguments
and returns a L<Mojo::Promise> that resolves to the same result. Every
method returns a result; see L<Ghojo::Engine> for the errors a result
can have.

=head2 Methods

=over 4

=item * copilot_add_copilot_seats_for_teams( org => ORG, selected_teams => ARRAY_REF )

Buy Copilot seats for every member of some teams.

=item * copilot_add_copilot_seats_for_users( org => ORG, selected_usernames => ARRAY_REF )

Buy Copilot seats for some organization members.

=item * copilot_add_organizations_to_enterprise_coding_agent_policy( enterprise => ENTERPRISE [, organizations => ARRAY_REF, custom_properties => ARRAY_REF ] )

Turn on the Copilot cloud agent for some of an enterprise's organizations.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * copilot_cancel_copilot_seat_assignment_for_teams( org => ORG, selected_teams => ARRAY_REF )

Cancel the Copilot seats of every member of some teams.

=item * copilot_cancel_copilot_seat_assignment_for_users( org => ORG, selected_usernames => ARRAY_REF )

Cancel some organization members' Copilot seats.

=item * copilot_copilot_content_exclusion_for_organization( org => ORG )

Get an organization's Copilot content exclusion rules.

=item * copilot_copilot_enterprise_one_day_usage_metrics( enterprise => ENTERPRISE, day => DATE )

Get an enterprise's Copilot usage metrics report for one day.

=item * copilot_copilot_enterprise_repos_one_day_report( enterprise => ENTERPRISE, day => DATE )

Get an enterprise's Copilot repository report for one day.

=item * copilot_copilot_enterprise_usage_metrics( enterprise => ENTERPRISE )

Get an enterprise's latest 28-day Copilot usage metrics report.

=item * copilot_copilot_enterprise_user_teams_one_day_report( enterprise => ENTERPRISE, day => DATE )

Get an enterprise's Copilot user-teams report for one day.

=item * copilot_copilot_organization_one_day_usage_metrics( org => ORG, day => DATE )

Get an organization's Copilot usage metrics report for one day.

=item * copilot_copilot_organization_repos_one_day_report( org => ORG, day => DATE )

Get an organization's Copilot repository report for one day.

=item * copilot_copilot_organization_usage_metrics( org => ORG )

Get an organization's latest 28-day Copilot usage metrics report.

=item * copilot_copilot_organization_user_teams_one_day_report( org => ORG, day => DATE )

Get an organization's Copilot user-teams report for one day.

=item * copilot_copilot_organization_users_one_day_usage_metrics( org => ORG, day => DATE )

Get an organization's per-user Copilot usage metrics report for one day.

=item * copilot_copilot_organization_users_usage_metrics( org => ORG )

Get an organization's latest 28-day per-user Copilot usage metrics report.

=item * copilot_copilot_users_one_day_usage_metrics( enterprise => ENTERPRISE, day => DATE )

Get an enterprise's per-user Copilot usage metrics report for one day.

=item * copilot_copilot_users_usage_metrics( enterprise => ENTERPRISE )

Get an enterprise's latest 28-day per-user Copilot usage metrics report.

=item * copilot_delete_copilot_team_customizations( org => ORG, team_slug => SLUG )

Delete a team's Copilot customizations.

=item * copilot_disable_copilot_coding_agent_for_repository_in_organization( org => ORG, repository_id => ID )

Stop a repository from using the Copilot cloud agent.

=item * copilot_enable_copilot_coding_agent_for_repository_in_organization( org => ORG, repository_id => ID )

Let a repository use the Copilot cloud agent.

=item * copilot_get_copilot_cloud_agent_configuration( owner => OWNER, repo => REPO )

Get a repository's Copilot cloud agent configuration.

=item * copilot_get_copilot_coding_agent_permissions_organization( org => ORG )

Get which of an organization's repositories can use the Copilot cloud agent.

=item * copilot_get_copilot_organization_details( org => ORG )

Get an organization's Copilot seat counts and policies.

=item * copilot_get_copilot_seat_details_for_user( org => ORG, username => USERNAME )

Get an organization member's Copilot seat.

=item * copilot_get_copilot_team_customizations( org => ORG, team_slug => SLUG )

Get a team's Copilot customizations.

=item * copilot_get_enterprise_code_review_policy( enterprise => ENTERPRISE )

Get an enterprise's Copilot code review policy.

=item * copilot_get_organization_code_review_policy( org => ORG )

Get an organization's Copilot code review policy.

=item * copilot_get_organization_code_review_runner( org => ORG )

Get the runner configuration Copilot code review uses for an organization.

=item * copilot_get_organization_code_review_settings( org => ORG )

Get an organization's Copilot code review settings.

=item * copilot_get_repository_code_review_settings( owner => OWNER, repo => REPO )

Get a repository's Copilot code review settings.

=item * copilot_list_copilot_coding_agent_selected_repositories_for_organization( org => ORG [, per_page => N, page => N ] )

List the repositories selected to use the Copilot cloud agent.

=item * copilot_list_copilot_seats( org => ORG [, page => N, per_page => N ] )

List the Copilot seats an organization is billed for.

=item * copilot_remove_organizations_from_enterprise_coding_agent_policy( enterprise => ENTERPRISE [, organizations => ARRAY_REF, custom_properties => ARRAY_REF ] )

Turn off the Copilot cloud agent for some of an enterprise's organizations.

=item * copilot_set_copilot_coding_agent_permissions_organization( org => ORG, enabled_repositories => POLICY )

Set which of an organization's repositories can use the Copilot cloud agent.

=item * copilot_set_copilot_coding_agent_selected_repositories_for_organization( org => ORG, selected_repository_ids => ARRAY_REF )

Replace the repositories selected to use the Copilot cloud agent.

=item * copilot_set_copilot_content_exclusion_for_organization( org => ORG, REPO_NAME => ARRAY_REF [, ... ] )

Set an organization's Copilot content exclusion rules.

=item * copilot_set_copilot_team_customizations( org => ORG, team_slug => SLUG [, pluginAssignments => HASH_REF, extraKnownMarketplaces => HASH_REF ] )

Replace a team's Copilot customizations.

=item * copilot_set_enterprise_code_review_policy( enterprise => ENTERPRISE, policy_state => STATE )

Set an enterprise's Copilot code review policy.

=item * copilot_set_enterprise_coding_agent_policy( enterprise => ENTERPRISE, policy_state => STATE )

Set an enterprise's Copilot cloud agent policy.

=item * copilot_set_organization_code_review_policy( org => ORG, state => STATE )

Set an organization's Copilot code review policy.

=item * copilot_set_organization_code_review_runner( org => ORG, runner_type => TYPE [, runner_labels => ARRAY_REF, runner_group_name => NAME, allow_repository_customization => BOOLEAN ] )

Set the runner configuration Copilot code review uses for an organization.

=item * copilot_update_organization_code_review_settings( org => ORG [, default_review_effort => EFFORT ] )

Update an organization's Copilot code review settings.

=item * copilot_update_repository_code_review_settings( owner => OWNER, repo => REPO [, review_effort => EFFORT, severity_filter => FILTER, custom_instructions_enabled => BOOLEAN, mcp_enabled => BOOLEAN, cross_repo_context_enabled => BOOLEAN ] )

Update a repository's Copilot code review settings.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Copilot>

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
