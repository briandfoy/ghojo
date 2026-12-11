package Ghojo::Porcelain::Orgs;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Orgs' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Orgs - the friendly layer for organizations

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for organizations: the work that
takes several of the operations in L<Ghojo::Plumbing::Orgs>. L<Ghojo>
loads it. It gives Ghojo a method for each operation in
L<Ghojo::Plumbing::Orgs>, and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<orgs_get_p>. The twin takes the same arguments and returns a
L<Mojo::Promise> that resolves to the same result. Every method
returns a result; see L<Ghojo::Engine> for the errors a result can
have.

=head2 Methods

=over 4

=item * orgs_create_artifact_deployment_record( org => ORG, name => NAME, digest => DIGEST, status => STATUS, logical_environment => ENVIRONMENT, deployment_name => NAME [, version => VERSION, physical_environment => ENVIRONMENT, cluster => CLUSTER, tags => HASH_REF, runtime_risks => ARRAY_REF, github_repository => REPO, return_records => BOOLEAN ] )

Create or update ORG's deployment record for an artifact, and get the
records as a list of
L<Ghojo::Type::Organization::ArtifactDeploymentRecord> objects. The
success's C<extras> has C<total_count>.

=item * orgs_create_artifact_storage_record( org => ORG, name => NAME, digest => DIGEST, registry_url => URL [, version => VERSION, artifact_url => URL, path => PATH, repository => REPOSITORY, status => STATUS, github_repository => REPO, return_records => BOOLEAN ] )

Record where one of ORG's artifacts is stored, and get the record as a
list of L<Ghojo::Type::Organization::ArtifactStorageRecord> objects.
The success's C<extras> has C<total_count>.

=item * orgs_create_cluster_deployment_records_job( org => ORG, cluster => CLUSTER, logical_environment => ENVIRONMENT, deployments => ARRAY_REF [, physical_environment => ENVIRONMENT ] )

Start a job that sets the deployment records of one of ORG's clusters,
and get it as a
L<Ghojo::Type::Organization::ClusterDeploymentRecordsJob>. GitHub sets
the records later; check on the job with
C<orgs_get_cluster_deployment_records_job>.

=item * orgs_create_invitation( org => ORG [, invitee_id => ID, email => EMAIL, role => ROLE, team_ids => ARRAY_REF ] )

Invite someone to ORG, by user ID or by email address, and get the
invitation as a L<Ghojo::Type::Organization::Invitation>.

=item * orgs_create_issue_field( org => ORG, name => NAME, data_type => TYPE [, description => TEXT, visibility => VISIBILITY, options => ARRAY_REF ] )

Create an issue field in ORG, and get it as a
L<Ghojo::Type::Organization::IssueField>.

=item * orgs_create_issue_type( org => ORG, name => NAME, is_enabled => BOOLEAN [, description => TEXT, color => COLOR ] )

Create an issue type in ORG, and get it as a
L<Ghojo::Type::Organization::IssueType>.

=item * orgs_create_webhook( org => ORG, name => NAME, config => HASH_REF [, events => ARRAY_REF, active => BOOLEAN ] )

Create a webhook for ORG, and get it as a L<Ghojo::Type::Hook>.

=item * orgs_custom_properties_for_repos_create_or_update_organization_definition( org => ORG, custom_property_name => NAME, value_type => TYPE [, ... ] )

Create or update one of ORG's custom properties, and get it as a
L<Ghojo::Type::Organization::CustomProperty>. The optional arguments
are C<required>, C<default_value>, C<description>, C<allowed_values>,
C<values_editable_by>, C<regex>, and C<require_explicit_values>.

=item * orgs_custom_properties_for_repos_create_or_update_organization_definitions( org => ORG, properties => ARRAY_REF )

Create or update several of ORG's custom properties, and get them as a
list of L<Ghojo::Type::Organization::CustomProperty> objects.

=item * orgs_custom_properties_for_repos_get_organization_definition( org => ORG, custom_property_name => NAME )

Get one of ORG's custom properties, as a
L<Ghojo::Type::Organization::CustomProperty>.

=item * orgs_custom_properties_for_repos_get_organization_definitions( org => ORG )

Get all of ORG's custom properties, as a list of
L<Ghojo::Type::Organization::CustomProperty> objects.

=item * orgs_external_properties_for_repos_register_organization_app_installation( org => ORG, display_name => NAME [, installation_id => ID ] )

Register an app installation for ORG's external custom properties, and
get it as a L<Ghojo::Type::Organization::ExternalPropertyInstallation>.
A caller that isn't a GitHub App installation must give
C<installation_id>.

=item * orgs_get( org => ORG )

Get the organization with login ORG, as a
L<Ghojo::Type::Organization>.

=item * orgs_get_membership_for_authenticated_user( org => ORG )

Get the token user's membership in ORG, as a
L<Ghojo::Type::Organization::Membership>.

=item * orgs_get_membership_for_user( org => ORG, username => USERNAME )

Get USERNAME's membership in ORG, as a
L<Ghojo::Type::Organization::Membership>.

=item * orgs_get_org_role( org => ORG, role_id => ID )

Get one of ORG's organization roles, as a
L<Ghojo::Type::Organization::Role>.

=item * orgs_list( [ since => ID, per_page => N ] )

List the organizations on GitHub, in the order they were created, as
a list of L<Ghojo::Type::Organization> objects.

=item * orgs_list_attestations_bulk( org => ORG, subject_digests => ARRAY_REF [, predicate_type => TYPE, per_page => N, before => CURSOR, after => CURSOR ] )

Get one page of ORG's artifact attestations for several subject
digests, as a L<Ghojo::Type::Attestation::BulkList>.

=item * orgs_list_blocked_users( org => ORG [, per_page => N, page => N ] )

List the users ORG blocks, as a list of L<Ghojo::Type::User> objects.

=item * orgs_list_failed_invitations( org => ORG [, per_page => N, page => N ] )

List ORG's failed invitations, as a list of
L<Ghojo::Type::Organization::Invitation> objects.

=item * orgs_list_for_authenticated_user( [ per_page => N, page => N ] )

List the organizations the token user belongs to, as a list of
L<Ghojo::Type::Organization> objects.

=item * orgs_list_for_user( username => USERNAME [, per_page => N, page => N ] )

List USERNAME's public organization memberships, as a list of
L<Ghojo::Type::Organization> objects.

=item * orgs_list_invitation_teams( org => ORG, invitation_id => ID [, per_page => N, page => N ] )

List the teams an invitation to ORG adds the invitee to, as a list of
L<Ghojo::Type::Organization::Team> objects.

=item * orgs_list_issue_types( org => ORG )

List ORG's issue types, as a list of
L<Ghojo::Type::Organization::IssueType> objects.

=item * orgs_list_members( org => ORG [, filter => FILTER, role => ROLE, per_page => N, page => N ] )

List ORG's members, as a list of L<Ghojo::Type::User> objects.

=item * orgs_list_memberships_for_authenticated_user( [ state => STATE, per_page => N, page => N ] )

List the token user's organization memberships, as a list of
L<Ghojo::Type::Organization::Membership> objects.

=item * orgs_list_org_roles( org => ORG )

List ORG's organization roles, as a list of
L<Ghojo::Type::Organization::Role> objects.

=item * orgs_list_outside_collaborators( org => ORG [, filter => FILTER, per_page => N, page => N ] )

List the people outside ORG who collaborate on its repositories, as a
list of L<Ghojo::Type::User> objects.

=item * orgs_list_pending_invitations( org => ORG [, role => ROLE, invitation_source => SOURCE, per_page => N, page => N ] )

List ORG's pending invitations, as a list of
L<Ghojo::Type::Organization::Invitation> objects.

=item * orgs_list_public_members( org => ORG [, per_page => N, page => N ] )

List ORG's public members, as a list of L<Ghojo::Type::User> objects.

=item * orgs_list_security_manager_teams( org => ORG )

List ORG's security manager teams, as a list of
L<Ghojo::Type::Organization::Team> objects.

=item * orgs_set_membership_for_user( org => ORG, username => USERNAME [, role => ROLE ] )

Invite USERNAME to ORG, or change their role, and get the membership
as a L<Ghojo::Type::Organization::Membership>.

=item * orgs_set_cluster_deployment_records( org => ORG, cluster => CLUSTER, logical_environment => ENVIRONMENT, deployments => ARRAY_REF [, physical_environment => ENVIRONMENT, partial_success => BOOLEAN, return_records => BOOLEAN ] )

Set the deployment records of one of ORG's clusters, and get them as a
list of L<Ghojo::Type::Organization::ArtifactDeploymentRecord>
objects. The success's C<extras> has C<total_count>. With a true
C<partial_success>, GitHub may set only some records; then C<extras>
also has C<errors>, the deployments it skipped.

=item * orgs_update( org => ORG [, ... ] )

Update ORG's profile and member privileges, and get it as a
L<Ghojo::Type::Organization>. The optional arguments are the
organization's settings, such as C<billing_email>, C<company>,
C<email>, C<name>, C<description>, and
C<default_repository_permission>; L<Ghojo::Plumbing::Orgs> lists
them all.

=item * orgs_update_issue_field( org => ORG, issue_field_id => ID [, name => NAME, description => TEXT, visibility => VISIBILITY, options => ARRAY_REF ] )

Update one of ORG's issue fields, and get it as a
L<Ghojo::Type::Organization::IssueField>. An C<options> replaces all
of the field's options.

=item * orgs_update_issue_type( org => ORG, issue_type_id => ID, name => NAME, is_enabled => BOOLEAN [, description => TEXT, color => COLOR ] )

Update one of ORG's issue types, and get it as a
L<Ghojo::Type::Organization::IssueType>.

=item * orgs_update_membership_for_authenticated_user( org => ORG, state => STATE )

Change the token user's membership in ORG, such as accepting an
invitation, and get it as a L<Ghojo::Type::Organization::Membership>.

=item * orgs_update_webhook( org => ORG, hook_id => ID [, config => HASH_REF, events => ARRAY_REF, active => BOOLEAN, name => NAME ] )

Update one of ORG's webhooks, and get it as a L<Ghojo::Type::Hook>.
GitHub overwrites the webhook's secret on every update; give the same
C<secret> in C<config> to keep it.

=item * orgs_update_webhook_config_for_org( org => ORG, hook_id => ID [, url => URL, content_type => TYPE, secret => SECRET, insecure_ssl => SETTING ] )

Update the configuration of one of ORG's webhooks, and get it as a
L<Ghojo::Type::Hook::Config>.

=back

Each of these gets the same kind of response from GitHub. This
response returns no message body.

=over 4

=item * orgs_add_security_manager_team( org => ORG, team_slug => SLUG )

Make the team one of ORG's security managers.

=item * orgs_assign_team_to_org_role( org => ORG, team_slug => SLUG, role_id => ID )

Give the team one of ORG's organization roles.

=item * orgs_assign_user_to_org_role( org => ORG, username => USERNAME, role_id => ID )

Give USERNAME one of ORG's organization roles.

=item * orgs_block_user( org => ORG, username => USERNAME )

Block USERNAME from ORG.

=item * orgs_cancel_invitation( org => ORG, invitation_id => ID )

Cancel one of ORG's invitations.

=item * orgs_convert_member_to_outside_collaborator( org => ORG, username => USERNAME [, async => BOOLEAN ] )

Turn ORG's member USERNAME into an outside collaborator.

=item * orgs_custom_properties_for_repos_create_or_update_organization_values( org => ORG, repository_names => ARRAY_REF, properties => ARRAY_REF )

Set custom property values on those of ORG's repositories.

=item * orgs_custom_properties_for_repos_delete_organization_definition( org => ORG, custom_property_name => NAME )

Remove one of ORG's custom properties.

=item * orgs_delete( org => ORG )

Delete the organization ORG.

=item * orgs_delete_attestations_bulk( org => ORG [, subject_digests => ARRAY_REF, attestation_ids => ARRAY_REF ] )

Delete ORG's artifact attestations in bulk. Give either
C<subject_digests> or C<attestation_ids>, not both; with neither or
both, the result is a failure with L<Ghojo::Error::Validation> and
nothing is sent.

=item * orgs_delete_attestations_by_id( org => ORG, attestation_id => ID )

Delete one of ORG's artifact attestations by ID.

=item * orgs_delete_attestations_by_subject_digest( org => ORG, subject_digest => DIGEST )

Delete ORG's artifact attestations for a subject digest.

=item * orgs_delete_issue_field( org => ORG, issue_field_id => ID )

Delete one of ORG's issue fields.

=item * orgs_delete_issue_type( org => ORG, issue_type_id => ID )

Delete one of ORG's issue types.

=item * orgs_delete_webhook( org => ORG, hook_id => ID )

Delete one of ORG's webhooks.

=item * orgs_disable_selected_repository_immutable_releases_organization( org => ORG, repository_id => ID )

Take the repository out of ORG's selected repositories for immutable
releases.

=item * orgs_enable_or_disable_security_product_on_all_org_repos( org => ORG, security_product => PRODUCT, enablement => ENABLEMENT [, query_suite => SUITE ] )

Turn a security feature on or off for every eligible repository in
ORG. GitHub starts the change and finishes it later. GitHub has
deprecated this in favor of code security configurations.

=item * orgs_enable_selected_repository_immutable_releases_organization( org => ORG, repository_id => ID )

Add the repository to ORG's selected repositories for immutable
releases.

=item * orgs_external_properties_for_repos_create_or_update_organization_values( org => ORG, repository_names => ARRAY_REF, properties => ARRAY_REF )

Set external custom property values on those of ORG's repositories.

=item * orgs_external_properties_for_repos_create_or_update_values_for_organization_property( org => ORG, property_name => NAME, repository_values => ARRAY_REF )

Set one external custom property's values across ORG's repositories.

=item * orgs_external_properties_for_repos_delete_organization_values( org => ORG, property_name => NAME )

Remove one external custom property's values from all of ORG's
repositories.

=item * orgs_ping_webhook( org => ORG, hook_id => ID )

Have GitHub send a C<ping> event to one of ORG's webhooks.

=item * orgs_remove_member( org => ORG, username => USERNAME )

Remove USERNAME from ORG.

=item * orgs_remove_membership_for_user( org => ORG, username => USERNAME )

Remove USERNAME's membership in ORG, or cancel their invitation.

=item * orgs_remove_outside_collaborator( org => ORG, username => USERNAME )

Remove the outside collaborator USERNAME from all of ORG's
repositories.

=item * orgs_remove_public_membership_for_authenticated_user( org => ORG, username => USERNAME )

Hide the token user's membership in ORG.

=item * orgs_remove_security_manager_team( org => ORG, team_slug => SLUG )

Remove the team from ORG's security managers.

=item * orgs_review_pat_grant_request( org => ORG, pat_request_id => ID, action => ACTION [, reason => TEXT ] )

Approve or deny a request for a fine-grained personal access token to
reach ORG. Only a GitHub App can call it.

=item * orgs_revoke_all_org_roles_team( org => ORG, team_slug => SLUG )

Take every one of ORG's organization roles away from the team.

=item * orgs_revoke_all_org_roles_user( org => ORG, username => USERNAME )

Take every one of ORG's organization roles away from USERNAME.

=item * orgs_revoke_org_role_team( org => ORG, team_slug => SLUG, role_id => ID )

Take one of ORG's organization roles away from the team.

=item * orgs_revoke_org_role_user( org => ORG, username => USERNAME, role_id => ID )

Take one of ORG's organization roles away from USERNAME.

=item * orgs_set_immutable_releases_settings( org => ORG, enforced_repositories => POLICY [, selected_repository_ids => ARRAY_REF ] )

Set ORG's immutable releases settings.

=item * orgs_set_immutable_releases_settings_repositories( org => ORG, selected_repository_ids => ARRAY_REF )

Set ORG's selected repositories for immutable releases.

=item * orgs_set_public_membership_for_authenticated_user( org => ORG, username => USERNAME )

Make the token user's membership in ORG public.

=item * orgs_unblock_user( org => ORG, username => USERNAME )

Unblock USERNAME from ORG.

=item * orgs_update_pat_access( org => ORG, pat_id => ID, action => ACTION )

Revoke the access one fine-grained personal access token has to ORG.
Only a GitHub App can call it.

=back

Each of these asks GitHub to do something later. GitHub answers that
it accepted the request, so a success holds nothing and doesn't mean
the work is done.

=over 4

=item * orgs_redeliver_webhook_delivery( org => ORG, hook_id => ID, delivery_id => ID )

Redeliver a delivery for one of ORG's webhooks.

=item * orgs_review_pat_grant_requests_in_bulk( org => ORG, action => ACTION [, pat_request_ids => ARRAY_REF, reason => TEXT ] )

Approve or deny several requests for fine-grained personal access
tokens to reach ORG. Only a GitHub App can call it.

=item * orgs_update_pat_accesses( org => ORG, action => ACTION, pat_ids => ARRAY_REF )

Revoke the access several fine-grained personal access tokens have to
ORG. Only a GitHub App can call it.

=back

Each of these answers yes or no. A success holds true for yes and false
for no.

=over 4

=item * orgs_check_blocked_user( org => ORG, username => USERNAME )

Whether ORG blocks USERNAME.

=item * orgs_check_membership_for_user( org => ORG, username => USERNAME )

Whether USERNAME is a member of ORG.

=item * orgs_check_public_membership_for_user( org => ORG, username => USERNAME )

Whether USERNAME is a public member of ORG.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * orgs_custom_properties_for_repos_get_organization_values( org => ORG [, per_page => N, page => N, repository_query => QUERY ] )

List the custom property values of an organization's repositories.

=item * orgs_external_properties_for_repos_get_organization_app_installations( org => ORG )

Get the app installations registered for an organization's external
custom properties.

=item * orgs_external_properties_for_repos_get_organization_definitions( org => ORG )

Get the external custom properties of an app installation in an
organization.

=item * orgs_get_cluster_deployment_records_job( org => ORG, cluster => CLUSTER, job_id => ID )

Get the status of a cluster deployment records job.

=item * orgs_get_immutable_releases_settings( org => ORG )

Get an organization's immutable releases settings.

=item * orgs_get_immutable_releases_settings_repositories( org => ORG [, page => N, per_page => N ] )

List the repositories selected for an organization's immutable
releases.

=item * orgs_get_org_ruleset_history( org => ORG, ruleset_id => ID [, per_page => N, page => N ] )

Get the history of an organization ruleset.

=item * orgs_get_org_ruleset_version( org => ORG, ruleset_id => ID, version_id => ID )

Get one version of an organization ruleset.

=item * orgs_get_webhook( org => ORG, hook_id => ID )

Get an organization webhook.

=item * orgs_get_webhook_config_for_org( org => ORG, hook_id => ID )

Get an organization webhook's configuration.

=item * orgs_get_webhook_delivery( org => ORG, hook_id => ID, delivery_id => ID )

Get a delivery for an organization webhook.

=item * orgs_list_app_installations( org => ORG [, per_page => N, page => N ] )

List an organization's app installations.

=item * orgs_list_artifact_deployment_records( org => ORG, subject_digest => DIGEST )

List an organization's deployment records for an artifact.

=item * orgs_list_artifact_storage_records( org => ORG, subject_digest => DIGEST )

List an organization's storage records for an artifact.

=item * orgs_list_attestation_repositories( org => ORG [, per_page => N, before => CURSOR, after => CURSOR, predicate_type => TYPE ] )

List the repositories with artifact attestations in an organization.

=item * orgs_list_attestations( org => ORG, subject_digest => DIGEST [, per_page => N, before => CURSOR, after => CURSOR, predicate_type => TYPE ] )

List an organization's artifact attestations for a subject digest.

=item * orgs_list_issue_fields( org => ORG )

List an organization's issue fields.

=item * orgs_list_org_role_teams( org => ORG, role_id => ID [, per_page => N, page => N ] )

List the teams that have an organization role.

=item * orgs_list_org_role_users( org => ORG, role_id => ID [, per_page => N, page => N ] )

List the users that have an organization role.

=item * orgs_list_pat_grant_repositories( org => ORG, pat_id => ID [, per_page => N, page => N ] )

List the repositories a fine-grained personal access token can reach
in an organization.

=item * orgs_list_pat_grant_request_repositories( org => ORG, pat_request_id => ID [, per_page => N, page => N ] )

List the repositories a fine-grained personal access token request
asks for in an organization.

=item * orgs_list_pat_grant_requests( org => ORG [, per_page => N, page => N, sort => SORT, direction => DIRECTION, owner => ARRAY_REF, repository => REPOSITORY, permission => PERMISSION, last_used_before => TIMESTAMP, last_used_after => TIMESTAMP, token_id => ARRAY_REF ] )

List the requests for fine-grained personal access tokens to reach an
organization.

=item * orgs_list_pat_grants( org => ORG [, per_page => N, page => N, sort => SORT, direction => DIRECTION, owner => ARRAY_REF, repository => REPOSITORY, permission => PERMISSION, last_used_before => TIMESTAMP, last_used_after => TIMESTAMP, token_id => ARRAY_REF ] )

List the fine-grained personal access tokens that can reach an
organization.

=item * orgs_list_webhook_deliveries( org => ORG, hook_id => ID [, per_page => N, cursor => CURSOR, status => STATUS ] )

List the deliveries for an organization webhook.

=item * orgs_list_webhooks( org => ORG [, per_page => N, page => N ] )

List an organization's webhooks.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Orgs>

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
