# orgs session: questions and notes

Organizations: the `Organization` type, its sub-types, and
`Ghojo::Plumbing::Orgs`. Nothing is committed. No tests were run;
`podchecker` passes on every `.pm` listed below.

## 1. Open questions, and the call I made meanwhile

1. **The `orgs` category holds more than `orgs/` operations.** By
   `x-github` category it has 129 operations: 107 `orgs/`, 9
   `api-insights/`, 6 `hosted-compute/`, and 7 `repos/` (organization
   rulesets). I put all 129 in `Ghojo::Plumbing::Orgs`, since the rule
   is one module per category. The Ghojo methods keep the operationId
   names (`repos_get_org_rulesets`, `api_insights_get_summary_stats`).
   Should the `repos/` ruleset operations live in `Plumbing::Repos`
   instead? The repos session will not find them by prefix.
2. **`orgs/check-membership-for-user` answers 204, 302, or 404.** 302
   means the requester isn't a member and GitHub redirects to the
   public-membership check. I set `success => [ 204 ]` and
   `returns => 'boolean'`. The engine will need to decide what a 302
   is (probably: follow it, or treat it as "ask the public check").
3. **`returns` for no-body operations.** I used `returns => undef` and
   `media_types => []` for every 204-only operation. `orgs/delete`
   answers 202 with an empty JSON object; I gave it
   `media_types => [ 'application/json' ]` and `returns => undef`.
4. **`orgs/list-org-roles` isn't paged but is wrapped.** It sends
   `{ total_count, roles => [...] }` with no Link header. I set
   `pages => false` and `list_key => 'roles'`. The Users POD said
   `list_key` is "for a paged list"; I reworded it in Orgs' POD to
   "for a list that GitHub wraps in an object".
5. **Scopes.** I listed a scope only where the schema's description
   names one for the operation (`admin:org` for the organization-role
   and issue-type writes). `orgs/get` says owners need `admin:org` for
   the full record, but it works without it, so I left `scopes => []`,
   the way `users/get-by-username` does. Blocks, invitations, and
   memberships need owner rights but the schema names no scope; I left
   them empty.
6. **Mixed-type body parameters.** `default_value` on a custom property
   is a string or an array of strings. I typed it `string`.
7. **`Organization::Role->organization` is a user.** The schema makes
   it `nullable-simple-user`, so it comes back as a
   `Ghojo::Type::User`, not a `Ghojo::Type::Organization`. I followed
   the schema.
8. **Issue type `color` is a color name** (`gray`, `blue`, ...), not a
   hex value. I kept it a plain string rather than a
   `Ghojo::Type::Value::Color`; Color's name map may not have GitHub's
   eight names in the same meaning.
9. **`orgs/list-org-role-teams` and `orgs/list-org-role-users`** send
   `team-role-assignment` and `user-role-assignment`: a team or user
   plus `assignment` and `inherited_from`. Team and User don't accept
   those keys, so they'd carp. I left both as stubs. Do you want small
   types for them (`Organization::Role::TeamAssignment`, and so on), or
   should Team and User accept the extra keys?

## 2. What I skipped, and why

* `Organization::RunnerGroup` and `Organization::CopilotSeat`: their
  operations are in the `actions` and `copilot` categories, so I left
  them for those sessions.
* `orgs/update`: about 30 body parameters, several deprecated; left a
  stub.
* Stubs for want of a type: webhooks (11 operations), issue fields
  (4), API insights (9), attestations and artifact metadata (13),
  personal access token grants and requests (8), immutable releases
  settings (6), external custom properties (6), hosted compute (6),
  `orgs/list-app-installations`, and
  `orgs/custom-properties-for-repos-get-organization-values` (it sends
  `org-repo-custom-property-values`).
* Rulesets: the 7 `repos/` operations and the 2 `orgs/` ruleset history
  ones. No ruleset type yet, and they may belong to the repos session
  (question 1).
* `orgs/enable-or-disable-security-product-on-all-org-repos`: GitHub is
  closing it down in favor of code security configurations.
* `orgs/list-org-role-teams` and `orgs/list-org-role-users`: see
  question 9.
* Live tests for lists, booleans, and writes: the engine can't send
  query or body parameters, read 204s, or read JSON arrays yet. The
  live subtests only call `orgs_get`, on the public `github`
  organization.

## 3. Changes I'd want in the shared files

* `lib-v2/Ghojo/Plumbing.pm`: add `Ghojo::Plumbing::Orgs` to the
  section list and the POD (see section 4). `Ghojo::Porcelain::Orgs`
  installs the `orgs_*` methods, so the "Ghojo methods" subtest in
  `t-v2/plumbing/orgs.t` and its live subtests need
  `Ghojo::Porcelain` from the license-meta merge before they can pass.
* `lib-v2/Ghojo/Engine.pm` (already noted by the issues and pulls
  sessions): send query and body parameters; handle 204 with
  `returns => undef`; handle `returns => 'boolean'` (204 true, 404
  false, and decide 302 for `orgs/check-membership-for-user`); handle
  JSON arrays, `pages`, and `list_key`.
* `lib-v2/Ghojo/Type/Base.pm`: nothing needed. Membership and Team
  build their `organization` (and Team its `parent`) in their own
  `new`, the way `Repository::Workflow::Run` does.
* The issues session may want `Ghojo::Type::Organization::IssueType`
  for an issue's `type` field; it is filled out now.

## 4. POD for the shared files

### `Ghojo::Plumbing`: section list and POD

Add `Orgs` to the list that `Ghojo::Plumbing->sections` returns, in
alphabetical order, and this item to the POD list:

```
=item * L<Ghojo::Plumbing::Orgs>
```

### `Ghojo.pm`: under "Plumbing methods"

```
=item * orgs_get( org => ORG )

=item * orgs_get_p( org => ORG )

Get the organization with login ORG, as a L<Ghojo::Type::Organization>.
See L<Ghojo::Plumbing::Orgs>.

=item * orgs_list( since => ID, per_page => N )

=item * orgs_list_p( since => ID, per_page => N )

List every organization on GitHub, in the order they were created, as
L<Ghojo::Type::Organization> objects. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_list_for_authenticated_user( per_page => N, page => N )

=item * orgs_list_for_authenticated_user_p( per_page => N, page => N )

List the organizations the token's user belongs to, as
L<Ghojo::Type::Organization> objects. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_list_for_user( username => USERNAME, per_page => N, page => N )

=item * orgs_list_for_user_p( username => USERNAME, per_page => N, page => N )

List USERNAME's public organization memberships, as
L<Ghojo::Type::Organization> objects. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_delete( org => ORG )

=item * orgs_delete_p( org => ORG )

Delete the organization ORG. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_list_members( org => ORG, filter => FILTER, role => ROLE, per_page => N, page => N )

=item * orgs_list_members_p( org => ORG, filter => FILTER, role => ROLE, per_page => N, page => N )

List ORG's members, as L<Ghojo::Type::User> objects. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_check_membership_for_user( org => ORG, username => USERNAME )

=item * orgs_check_membership_for_user_p( org => ORG, username => USERNAME )

Tell whether USERNAME is a member of ORG. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_remove_member( org => ORG, username => USERNAME )

=item * orgs_remove_member_p( org => ORG, username => USERNAME )

Remove USERNAME from ORG. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_get_membership_for_user( org => ORG, username => USERNAME )

=item * orgs_get_membership_for_user_p( org => ORG, username => USERNAME )

Get USERNAME's membership in ORG, as a
L<Ghojo::Type::Organization::Membership>. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_set_membership_for_user( org => ORG, username => USERNAME, role => ROLE )

=item * orgs_set_membership_for_user_p( org => ORG, username => USERNAME, role => ROLE )

Invite USERNAME to ORG, or change their role, and return the
membership as a L<Ghojo::Type::Organization::Membership>. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_remove_membership_for_user( org => ORG, username => USERNAME )

=item * orgs_remove_membership_for_user_p( org => ORG, username => USERNAME )

Remove USERNAME's membership in ORG, or cancel their invitation. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_list_public_members( org => ORG, per_page => N, page => N )

=item * orgs_list_public_members_p( org => ORG, per_page => N, page => N )

List ORG's public members, as L<Ghojo::Type::User> objects. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_check_public_membership_for_user( org => ORG, username => USERNAME )

=item * orgs_check_public_membership_for_user_p( org => ORG, username => USERNAME )

Tell whether USERNAME is a public member of ORG. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_set_public_membership_for_authenticated_user( org => ORG, username => USERNAME )

=item * orgs_set_public_membership_for_authenticated_user_p( org => ORG, username => USERNAME )

Make the token's user a public member of ORG. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_remove_public_membership_for_authenticated_user( org => ORG, username => USERNAME )

=item * orgs_remove_public_membership_for_authenticated_user_p( org => ORG, username => USERNAME )

Hide the token's user's membership in ORG. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_list_memberships_for_authenticated_user( state => STATE, per_page => N, page => N )

=item * orgs_list_memberships_for_authenticated_user_p( state => STATE, per_page => N, page => N )

List the token's user's organization memberships, as
L<Ghojo::Type::Organization::Membership> objects. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_get_membership_for_authenticated_user( org => ORG )

=item * orgs_get_membership_for_authenticated_user_p( org => ORG )

Get the token's user's membership in ORG, as a
L<Ghojo::Type::Organization::Membership>. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_update_membership_for_authenticated_user( org => ORG, state => 'active' )

=item * orgs_update_membership_for_authenticated_user_p( org => ORG, state => 'active' )

Accept the token's user's invitation to ORG, and return the membership
as a L<Ghojo::Type::Organization::Membership>. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_list_pending_invitations( org => ORG, role => ROLE, invitation_source => SOURCE, per_page => N, page => N )

=item * orgs_list_pending_invitations_p( org => ORG, role => ROLE, invitation_source => SOURCE, per_page => N, page => N )

List ORG's pending invitations, as
L<Ghojo::Type::Organization::Invitation> objects. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_list_failed_invitations( org => ORG, per_page => N, page => N )

=item * orgs_list_failed_invitations_p( org => ORG, per_page => N, page => N )

List ORG's failed invitations, as
L<Ghojo::Type::Organization::Invitation> objects. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_create_invitation( org => ORG, invitee_id => ID | email => EMAIL, role => ROLE, team_ids => [ ID, ... ] )

=item * orgs_create_invitation_p( org => ORG, invitee_id => ID | email => EMAIL, role => ROLE, team_ids => [ ID, ... ] )

Invite someone to ORG, and return the invitation as a
L<Ghojo::Type::Organization::Invitation>. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_cancel_invitation( org => ORG, invitation_id => ID )

=item * orgs_cancel_invitation_p( org => ORG, invitation_id => ID )

Cancel one of ORG's invitations. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_list_invitation_teams( org => ORG, invitation_id => ID, per_page => N, page => N )

=item * orgs_list_invitation_teams_p( org => ORG, invitation_id => ID, per_page => N, page => N )

List the teams an invitation adds the invitee to, as
L<Ghojo::Type::Organization::Team> objects. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_list_blocked_users( org => ORG, per_page => N, page => N )

=item * orgs_list_blocked_users_p( org => ORG, per_page => N, page => N )

List the users ORG blocks, as L<Ghojo::Type::User> objects. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_check_blocked_user( org => ORG, username => USERNAME )

=item * orgs_check_blocked_user_p( org => ORG, username => USERNAME )

Tell whether ORG blocks USERNAME. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_block_user( org => ORG, username => USERNAME )

=item * orgs_block_user_p( org => ORG, username => USERNAME )

Block USERNAME from ORG. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_unblock_user( org => ORG, username => USERNAME )

=item * orgs_unblock_user_p( org => ORG, username => USERNAME )

Unblock USERNAME from ORG. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_list_outside_collaborators( org => ORG, filter => FILTER, per_page => N, page => N )

=item * orgs_list_outside_collaborators_p( org => ORG, filter => FILTER, per_page => N, page => N )

List the people outside ORG who collaborate on its repositories, as
L<Ghojo::Type::User> objects. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_convert_member_to_outside_collaborator( org => ORG, username => USERNAME, async => BOOLEAN )

=item * orgs_convert_member_to_outside_collaborator_p( org => ORG, username => USERNAME, async => BOOLEAN )

Turn ORG's member USERNAME into an outside collaborator. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_remove_outside_collaborator( org => ORG, username => USERNAME )

=item * orgs_remove_outside_collaborator_p( org => ORG, username => USERNAME )

Remove the outside collaborator USERNAME from all of ORG's
repositories. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_list_org_roles( org => ORG )

=item * orgs_list_org_roles_p( org => ORG )

List ORG's organization roles, as L<Ghojo::Type::Organization::Role>
objects. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_get_org_role( org => ORG, role_id => ID )

=item * orgs_get_org_role_p( org => ORG, role_id => ID )

Get one of ORG's organization roles, as a
L<Ghojo::Type::Organization::Role>. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_assign_team_to_org_role( org => ORG, team_slug => SLUG, role_id => ID )

=item * orgs_assign_team_to_org_role_p( org => ORG, team_slug => SLUG, role_id => ID )

Give a team an organization role. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_revoke_org_role_team( org => ORG, team_slug => SLUG, role_id => ID )

=item * orgs_revoke_org_role_team_p( org => ORG, team_slug => SLUG, role_id => ID )

Take an organization role away from a team. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_revoke_all_org_roles_team( org => ORG, team_slug => SLUG )

=item * orgs_revoke_all_org_roles_team_p( org => ORG, team_slug => SLUG )

Take every organization role away from a team. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_assign_user_to_org_role( org => ORG, username => USERNAME, role_id => ID )

=item * orgs_assign_user_to_org_role_p( org => ORG, username => USERNAME, role_id => ID )

Give a member an organization role. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_revoke_org_role_user( org => ORG, username => USERNAME, role_id => ID )

=item * orgs_revoke_org_role_user_p( org => ORG, username => USERNAME, role_id => ID )

Take an organization role away from a member. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_revoke_all_org_roles_user( org => ORG, username => USERNAME )

=item * orgs_revoke_all_org_roles_user_p( org => ORG, username => USERNAME )

Take every organization role away from a member. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_list_issue_types( org => ORG )

=item * orgs_list_issue_types_p( org => ORG )

List ORG's issue types, as L<Ghojo::Type::Organization::IssueType>
objects. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_create_issue_type( org => ORG, name => NAME, is_enabled => BOOLEAN, description => TEXT, color => COLOR )

=item * orgs_create_issue_type_p( org => ORG, name => NAME, is_enabled => BOOLEAN, description => TEXT, color => COLOR )

Create an issue type in ORG, and return it as a
L<Ghojo::Type::Organization::IssueType>. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_update_issue_type( org => ORG, issue_type_id => ID, name => NAME, is_enabled => BOOLEAN, description => TEXT, color => COLOR )

=item * orgs_update_issue_type_p( org => ORG, issue_type_id => ID, name => NAME, is_enabled => BOOLEAN, description => TEXT, color => COLOR )

Update one of ORG's issue types, and return it as a
L<Ghojo::Type::Organization::IssueType>. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_delete_issue_type( org => ORG, issue_type_id => ID )

=item * orgs_delete_issue_type_p( org => ORG, issue_type_id => ID )

Delete one of ORG's issue types. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_custom_properties_for_repos_get_organization_definitions( org => ORG )

=item * orgs_custom_properties_for_repos_get_organization_definitions_p( org => ORG )

List ORG's custom properties, as
L<Ghojo::Type::Organization::CustomProperty> objects. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_custom_properties_for_repos_create_or_update_organization_definitions( org => ORG, properties => [ HASH_REF, ... ] )

=item * orgs_custom_properties_for_repos_create_or_update_organization_definitions_p( org => ORG, properties => [ HASH_REF, ... ] )

Create or update several of ORG's custom properties, and return them
as L<Ghojo::Type::Organization::CustomProperty> objects. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_custom_properties_for_repos_get_organization_definition( org => ORG, custom_property_name => NAME )

=item * orgs_custom_properties_for_repos_get_organization_definition_p( org => ORG, custom_property_name => NAME )

Get one of ORG's custom properties, as a
L<Ghojo::Type::Organization::CustomProperty>. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_custom_properties_for_repos_create_or_update_organization_definition( org => ORG, custom_property_name => NAME, value_type => TYPE, ... )

=item * orgs_custom_properties_for_repos_create_or_update_organization_definition_p( org => ORG, custom_property_name => NAME, value_type => TYPE, ... )

Create or update one of ORG's custom properties, and return it as a
L<Ghojo::Type::Organization::CustomProperty>. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_custom_properties_for_repos_delete_organization_definition( org => ORG, custom_property_name => NAME )

=item * orgs_custom_properties_for_repos_delete_organization_definition_p( org => ORG, custom_property_name => NAME )

Remove one of ORG's custom properties. See L<Ghojo::Plumbing::Orgs>.

=item * orgs_custom_properties_for_repos_create_or_update_organization_values( org => ORG, repository_names => [ NAME, ... ], properties => [ HASH_REF, ... ] )

=item * orgs_custom_properties_for_repos_create_or_update_organization_values_p( org => ORG, repository_names => [ NAME, ... ], properties => [ HASH_REF, ... ] )

Set custom property values on up to 30 of ORG's repositories. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_list_security_manager_teams( org => ORG )

=item * orgs_list_security_manager_teams_p( org => ORG )

List ORG's security manager teams, as
L<Ghojo::Type::Organization::Team> objects. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_add_security_manager_team( org => ORG, team_slug => SLUG )

=item * orgs_add_security_manager_team_p( org => ORG, team_slug => SLUG )

Make a team one of ORG's security managers. See
L<Ghojo::Plumbing::Orgs>.

=item * orgs_remove_security_manager_team( org => ORG, team_slug => SLUG )

=item * orgs_remove_security_manager_team_p( org => ORG, team_slug => SLUG )

Remove a team from ORG's security managers. See
L<Ghojo::Plumbing::Orgs>.
```

The 78 stubs go under "Stubs", two items each, in the same form as the
users stubs (`=item * orgs_update` and `=item * orgs_update_p`, and so
on). Their names are the operationIds in `Ghojo::Plumbing::Orgs` with
`/` and `-` turned into `_`. The "Stubs" paragraph should then point at
both `Ghojo::Plumbing::Users` and `Ghojo::Plumbing::Orgs`.

## 5. Files I created or changed

| File                                                     | What                                   |
| -------------------------------------------------------- | -------------------------------------- |
| `lib-v2/Ghojo/Plumbing/Orgs.pm`                          | New: 129 operations, 51 implemented    |
| `lib-v2/Ghojo/Porcelain/Orgs.pm`                         | New: installs the `orgs_*` methods     |
| `lib-v2/Ghojo/Type/Organization.pm`                      | Filled out                             |
| `lib-v2/Ghojo/Type/Organization/Membership.pm`           | Filled out; builds `organization`      |
| `lib-v2/Ghojo/Type/Organization/Invitation.pm`           | Filled out                             |
| `lib-v2/Ghojo/Type/Organization/Team.pm`                 | Filled out; builds two nested fields   |
| `lib-v2/Ghojo/Type/Organization/Team/Membership.pm`      | Filled out                             |
| `lib-v2/Ghojo/Type/Organization/Role.pm`                 | Filled out                             |
| `lib-v2/Ghojo/Type/Organization/IssueType.pm`            | Filled out                             |
| `lib-v2/Ghojo/Type/Organization/CustomProperty.pm`       | Filled out                             |
| `lib-v2/Ghojo/Type/Organization/CustomProperty/Value.pm` | Filled out                             |
| `t-v2/types/organization.t`                              | New                                    |
| `t-v2/types/organization/membership.t`                   | New                                    |
| `t-v2/types/organization/invitation.t`                   | New                                    |
| `t-v2/types/organization/team.t`                         | New                                    |
| `t-v2/types/organization/team/membership.t`              | New                                    |
| `t-v2/types/organization/role.t`                         | New                                    |
| `t-v2/types/organization/issue_type.t`                   | New                                    |
| `t-v2/types/organization/custom_property.t`              | New                                    |
| `t-v2/types/organization/custom_property/value.t`        | New                                    |
| `t-v2/plumbing/orgs.t`                                   | New: table checks, live `orgs_get`     |
| `docs/superpowers/questions/orgs.md`                     | This file                              |
