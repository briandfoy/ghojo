package Ghojo::Porcelain::Dependabot;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Dependabot' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Dependabot - the friendly layer for Dependabot

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for Dependabot: the work that
takes several of the operations in L<Ghojo::Plumbing::Dependabot>.
L<Ghojo> loads it. It gives Ghojo a method for each operation in
L<Ghojo::Plumbing::Dependabot>, and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<dependabot_get_repo_secret_p>. The twin takes the same arguments and
returns a L<Mojo::Promise> that resolves to the same result. Every
method returns a result; see L<Ghojo::Engine> for the errors a result
can have.

=head2 Methods

=over 4

=item * dependabot_get_org_public_key( org => ORG )

Get the key that encrypts the organization's Dependabot secrets, as a
L<Ghojo::Type::Secret::PublicKey>.

=item * dependabot_get_org_secret( org => ORG, secret_name => NAME )

Get the organization's Dependabot secret NAME, without its value, as a
L<Ghojo::Type::Secret>.

=item * dependabot_get_repo_public_key( owner => OWNER, repo => REPO )

Get the key that encrypts the repository's Dependabot secrets, as a
L<Ghojo::Type::Secret::PublicKey>.

=item * dependabot_get_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME )

Get the repository's Dependabot secret NAME, without its value, as a
L<Ghojo::Type::Secret>.

=item * dependabot_list_org_secrets( org => ORG [, per_page => COUNT, page => PAGE ] )

List the organization's Dependabot secrets, as a list of
L<Ghojo::Type::Secret> objects.

=item * dependabot_list_repo_secrets( owner => OWNER, repo => REPO [, per_page => COUNT, page => PAGE ] )

List the repository's Dependabot secrets, as a list of
L<Ghojo::Type::Secret> objects.

=item * dependabot_set_repository_runner_settings( owner => OWNER, repo => REPO, runner_type => TYPE [, runner_labels => ARRAY_REF, runner_group => GROUP ] )

Set the runner Dependabot uses for the repository, and get the new
settings as a L<Ghojo::Type::Repository::DependabotRunnerSettings>.

=item * dependabot_update_alert( owner => OWNER, repo => REPO, alert_number => NUMBER [, state => STATE, dismissed_reason => REASON, dismissed_comment => COMMENT, assignees => ARRAY_REF, agent_assignment => HASH_REF ] )

Update a Dependabot alert, and get the updated alert as a
L<Ghojo::Type::Repository::DependabotAlert>. Give at least one of
C<state> or C<assignees>.

=back

Each of these succeeds with a 201 or a 204. This response returns no
message body.

=over 4

=item * dependabot_add_selected_repo_to_org_secret( org => ORG, secret_name => NAME, repository_id => ID )

Let the repository with ID use the organization's Dependabot secret
NAME.

=item * dependabot_create_or_update_org_secret( org => ORG, secret_name => NAME, visibility => VISIBILITY [, encrypted_value => VALUE, key_id => KEY_ID, selected_repository_ids => ARRAY_REF ] )

Create or update the organization's Dependabot secret NAME. VALUE must
already be encrypted with the organization's public key, and KEY_ID
is that key's ID.

=item * dependabot_create_or_update_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME [, encrypted_value => VALUE, key_id => KEY_ID ] )

Create or update the repository's Dependabot secret NAME. VALUE must
already be encrypted with the repository's public key, and KEY_ID is
that key's ID.

=item * dependabot_delete_org_secret( org => ORG, secret_name => NAME )

Delete the organization's Dependabot secret NAME.

=item * dependabot_delete_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME )

Delete the repository's Dependabot secret NAME.

=item * dependabot_remove_selected_repo_from_org_secret( org => ORG, secret_name => NAME, repository_id => ID )

Stop the repository with ID from using the organization's Dependabot
secret NAME.

=item * dependabot_set_repository_access_default_level( org => ORG, default_level => LEVEL )

Set an organization's default repository access level for Dependabot.

=item * dependabot_set_repository_access_default_level_for_enterprise( enterprise => ENTERPRISE, default_level => LEVEL )

Set an enterprise's default repository access level for Dependabot.

=item * dependabot_set_selected_repos_for_org_secret( org => ORG, secret_name => NAME, selected_repository_ids => ARRAY_REF )

Replace the repositories that can use the organization's Dependabot
secret NAME with the ones with those IDs.

=item * dependabot_update_repository_access_for_enterprise( enterprise => ENTERPRISE [, repository_ids_to_add => ARRAY_REF, repository_ids_to_remove => ARRAY_REF ] )

Update the list of repositories Dependabot can access in an
enterprise.

=item * dependabot_update_repository_access_for_org( org => ORG [, repository_ids_to_add => ARRAY_REF, repository_ids_to_remove => ARRAY_REF ] )

Update the list of repositories Dependabot can access in an
organization.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * dependabot_get_alert( owner => OWNER, repo => REPO, alert_number => NUMBER )

Get a Dependabot alert.

=item * dependabot_get_repository_runner_settings( owner => OWNER, repo => REPO )

Get a repository's Dependabot runner settings.

=item * dependabot_list_alerts_for_enterprise( enterprise => ENTERPRISE [, classification => CLASSIFICATIONS, state => STATES, severity => SEVERITIES, ecosystem => ECOSYSTEMS, package => PACKAGES, epss_percentage => EPSS, has => HAS, assignee => ASSIGNEES, scope => SCOPE, relationship => RELATIONSHIPS, sort => SORT, direction => DIRECTION, before => CURSOR, after => CURSOR, per_page => COUNT ] )

List an enterprise's Dependabot alerts.

=item * dependabot_list_alerts_for_org( org => ORG [, classification => CLASSIFICATIONS, state => STATES, severity => SEVERITIES, ecosystem => ECOSYSTEMS, package => PACKAGES, epss_percentage => EPSS, artifact_registry_url => URLS, artifact_registry => REGISTRIES, has => HAS, assignee => ASSIGNEES, runtime_risk => RISKS, scope => SCOPE, relationship => RELATIONSHIPS, sort => SORT, direction => DIRECTION, before => CURSOR, after => CURSOR, per_page => COUNT ] )

List an organization's Dependabot alerts.

=item * dependabot_list_alerts_for_repo( owner => OWNER, repo => REPO [, classification => CLASSIFICATIONS, state => STATES, severity => SEVERITIES, ecosystem => ECOSYSTEMS, package => PACKAGES, manifest => MANIFESTS, epss_percentage => EPSS, has => HAS, assignee => ASSIGNEES, scope => SCOPE, relationship => RELATIONSHIPS, sort => SORT, direction => DIRECTION, before => CURSOR, after => CURSOR, per_page => COUNT ] )

List a repository's Dependabot alerts.

=item * dependabot_list_selected_repos_for_org_secret( org => ORG, secret_name => NAME [, page => PAGE, per_page => COUNT ] )

List the repositories that can use an organization's Dependabot
secret.

=item * dependabot_repository_access_for_enterprise( enterprise => ENTERPRISE [, page => PAGE, per_page => COUNT ] )

List the repositories Dependabot can access in an enterprise.

=item * dependabot_repository_access_for_org( org => ORG [, page => PAGE, per_page => COUNT ] )

List the repositories Dependabot can access in an organization.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Dependabot>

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
