package Ghojo::Porcelain::Activity;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Activity' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Activity - the friendly layer for activity

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for events, notifications,
starring, and watching: the work that takes several of the operations
in L<Ghojo::Plumbing::Activity>. L<Ghojo> loads it. It gives Ghojo a
method for each operation in L<Ghojo::Plumbing::Activity>, and has no
other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<activity_list_public_events_p>. The twin takes the same arguments
and returns a L<Mojo::Promise> that resolves to the same result. Every
method returns a result; see L<Ghojo::Engine> for the errors a result
can have.

=head2 Methods

=over 4

=item * activity_delete_repo_subscription( owner => OWNER, repo => REPO )

Stop watching a repository.

=item * activity_delete_thread_subscription( thread_id => ID )

Mute a notification thread.

=item * activity_mark_notifications_as_read( [ last_read_at => TIMESTAMP, read => BOOLEAN ] )

Mark the token user's notifications as read. When GitHub marks them
later, the success holds a
L<Ghojo::Type::User::Notification::MarkAsReadResult>.

=item * activity_mark_repo_notifications_as_read( owner => OWNER, repo => REPO [, last_read_at => TIMESTAMP ] )

Mark the token user's notifications in a repository as read. When
GitHub marks them later, the success holds a
L<Ghojo::Type::User::Notification::MarkAsReadResult>.

=item * activity_mark_thread_as_done( thread_id => ID )

Mark a notification thread as done.

=item * activity_mark_thread_as_read( thread_id => ID )

Mark a notification thread as read.

=item * activity_set_repo_subscription( owner => OWNER, repo => REPO [, subscribed => BOOLEAN, ignored => BOOLEAN ] )

Watch or ignore a repository.

=item * activity_set_thread_subscription( thread_id => ID [, ignored => BOOLEAN ] )

Subscribe to or ignore a notification thread.

=item * activity_star_repo_for_authenticated_user( owner => OWNER, repo => REPO )

Star a repository for the token user.

=item * activity_unstar_repo_for_authenticated_user( owner => OWNER, repo => REPO )

Unstar a repository for the token user.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * activity_check_repo_is_starred_by_authenticated_user( owner => OWNER, repo => REPO )

Whether the token user starred a repository.

=item * activity_get_feeds

Get the URLs of the feeds the token user can see.

=item * activity_get_repo_subscription( owner => OWNER, repo => REPO )

Get the token user's subscription to a repository.

=item * activity_get_stargazer_count_for_repo( owner => OWNER, repo => REPO )

Get the number of users who star a repository.

=item * activity_get_stargazer_history_for_repo( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

Get a repository's stars by week.

=item * activity_get_thread( thread_id => ID )

Get a notification thread.

=item * activity_get_thread_subscription_for_authenticated_user( thread_id => ID )

Get the token user's subscription to a notification thread.

=item * activity_list_events_for_authenticated_user( username => USERNAME [, per_page => N, page => N ] )

List a user's events, with private ones for the token user.

=item * activity_list_notifications_for_authenticated_user( [ all => BOOLEAN, is_done => BOOLEAN, participating => BOOLEAN, since => TIMESTAMP, before => TIMESTAMP, page => N, per_page => N ] )

List the token user's notifications.

=item * activity_list_org_events_for_authenticated_user( username => USERNAME, org => ORG [, per_page => N, page => N ] )

List the token user's dashboard events for an organization.

=item * activity_list_public_events( [ per_page => N, page => N ] )

List public events.

=item * activity_list_public_events_for_repo_network( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

List public events for a repository and its forks.

=item * activity_list_public_events_for_user( username => USERNAME [, per_page => N, page => N ] )

List a user's public events.

=item * activity_list_public_org_events( org => ORG [, per_page => N, page => N ] )

List public events for an organization.

=item * activity_list_received_events_for_user( username => USERNAME [, per_page => N, page => N ] )

List the events a user received, with private ones for the token user.

=item * activity_list_received_public_events_for_user( username => USERNAME [, per_page => N, page => N ] )

List the public events a user received.

=item * activity_list_repo_events( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

List a repository's events.

=item * activity_list_repo_notifications_for_authenticated_user( owner => OWNER, repo => REPO [, all => BOOLEAN, is_done => BOOLEAN, participating => BOOLEAN, since => TIMESTAMP, before => TIMESTAMP, per_page => N, page => N ] )

List the token user's notifications in a repository.

=item * activity_list_repos_starred_by_authenticated_user( [ sort => SORT, direction => DIRECTION, per_page => N, page => N ] )

List the repositories the token user starred.

=item * activity_list_repos_starred_by_user( username => USERNAME [, sort => SORT, direction => DIRECTION, per_page => N, page => N ] )

List the repositories a user starred.

=item * activity_list_repos_watched_by_user( username => USERNAME [, per_page => N, page => N ] )

List the repositories a user watches.

=item * activity_list_stargazers_for_repo( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

List the users who starred a repository.

=item * activity_list_watched_repos_for_authenticated_user( [ per_page => N, page => N ] )

List the repositories the token user watches.

=item * activity_list_watchers_for_repo( owner => OWNER, repo => REPO [, per_page => N, page => N ] )

List the users watching a repository.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Activity>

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
