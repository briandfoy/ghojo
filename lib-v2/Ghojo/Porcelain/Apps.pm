package Ghojo::Porcelain::Apps;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Apps' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Apps - the friendly layer for GitHub Apps

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for GitHub Apps and their
installations, the tokens and grants of OAuth apps, and GitHub
Marketplace plans and subscriptions: the work that takes several of
the operations in L<Ghojo::Plumbing::Apps>. L<Ghojo> loads it. It
gives Ghojo a method for each operation in L<Ghojo::Plumbing::Apps>,
and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<apps_get_by_slug_p>. The twin takes the same arguments and returns a
L<Mojo::Promise> that resolves to the same result. Every method
returns a result; see L<Ghojo::Engine> for the errors a result can
have.

=head2 Methods

=over 4

=item * apps_add_repo_to_installation_for_authenticated_user( installation_id => ID, repository_id => ID )

Add a repository to an installation.

=item * apps_check_token( client_id => CLIENT_ID, access_token => TOKEN )

Check that a token is valid for an application.

=item * apps_create_from_manifest( code => CODE )

Create a GitHub App from a manifest.

=item * apps_create_installation_access_token( installation_id => ID [, repositories => ARRAY_REF, repository_ids => ARRAY_REF, permissions => HASH_REF ] )

Create an access token for one of the app's installations.

=item * apps_delete_authorization( client_id => CLIENT_ID, access_token => TOKEN )

Delete a user's grant for an application.

=item * apps_delete_installation( installation_id => ID )

Uninstall the app from an account. GitHub does it later.

=item * apps_delete_token( client_id => CLIENT_ID, access_token => TOKEN )

Revoke a token for an application.

=item * apps_redeliver_webhook_delivery( delivery_id => ID )

Ask GitHub to redeliver a delivery for the app's webhook. GitHub
redelivers it later.

=item * apps_remove_repo_from_installation_for_authenticated_user( installation_id => ID, repository_id => ID )

Remove a repository from an installation.

=item * apps_revoke_installation_access_token

Revoke the installation token used to make the request.

=item * apps_scope_token( client_id => CLIENT_ID, access_token => TOKEN [, target => LOGIN, target_id => ID, repositories => ARRAY_REF, repository_ids => ARRAY_REF, permissions => HASH_REF ] )

Create a user access token limited to some repositories or permissions.

=item * apps_suspend_installation( installation_id => ID )

Suspend one of the app's installations.

=item * apps_unsuspend_installation( installation_id => ID )

Lift the suspension of one of the app's installations.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * apps_get_authenticated

Get the GitHub App that the credentials belong to.

=item * apps_get_by_slug( app_slug => SLUG )

Get an app by its slug.

=item * apps_get_installation( installation_id => ID )

Get one of the app's installations.

=item * apps_get_org_installation( org => ORG )

Get the app's installation on an organization.

=item * apps_get_repo_installation( owner => OWNER, repo => REPO )

Get the app's installation that covers a repository.

=item * apps_get_subscription_plan_for_account( account_id => ID )

Get the Marketplace plan an account subscribes to.

=item * apps_get_subscription_plan_for_account_stubbed( account_id => ID )

Get the Marketplace plan an account subscribes to, stubbed.

=item * apps_get_user_installation( username => USERNAME )

Get the app's installation on a user's account.

=item * apps_get_webhook_config_for_app

Get the app's webhook configuration.

=item * apps_get_webhook_delivery( delivery_id => ID )

Get a delivery for the app's webhook.

=item * apps_list_accounts_for_plan( plan_id => ID [, sort => SORT, direction => DIRECTION, per_page => N, page => N ] )

List the accounts on a Marketplace plan.

=item * apps_list_accounts_for_plan_stubbed( plan_id => ID [, sort => SORT, direction => DIRECTION, per_page => N, page => N ] )

List the accounts on a Marketplace plan, stubbed.

=item * apps_list_installation_repos_for_authenticated_user( installation_id => ID [, per_page => N, page => N ] )

List the repositories in an installation that the token user can reach.

=item * apps_list_installation_requests_for_authenticated_app( [ per_page => N, page => N ] )

List the app's pending installation requests.

=item * apps_list_installations( [ per_page => N, page => N, since => TIMESTAMP, outdated => OUTDATED ] )

List the app's installations.

=item * apps_list_installations_for_authenticated_user( [ per_page => N, page => N ] )

List the app installations the token user can reach.

=item * apps_list_plans( [ per_page => N, page => N ] )

List the plans in the app's Marketplace listing.

=item * apps_list_plans_stubbed( [ per_page => N, page => N ] )

List the plans in the app's Marketplace listing, stubbed.

=item * apps_list_repos_accessible_to_installation( [ per_page => N, page => N ] )

List the repositories the installation can reach.

=item * apps_list_subscriptions_for_authenticated_user( [ per_page => N, page => N ] )

List the token user's Marketplace subscriptions.

=item * apps_list_subscriptions_for_authenticated_user_stubbed( [ per_page => N, page => N ] )

List the token user's Marketplace subscriptions, stubbed.

=item * apps_list_webhook_deliveries( [ per_page => N, cursor => CURSOR, status => STATUS ] )

List the deliveries for the app's webhook.

=item * apps_reset_token( client_id => CLIENT_ID, access_token => TOKEN )

Replace a token with a new one.

=item * apps_update_webhook_config_for_app( [ url => URL, content_type => TYPE, secret => SECRET, insecure_ssl => SETTING ] )

Update the app's webhook configuration.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Apps>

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
