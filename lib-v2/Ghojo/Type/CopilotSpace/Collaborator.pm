package Ghojo::Type::CopilotSpace::Collaborator;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		actor_type
		avatar_url
		description
		email
		events_url
		followers_url
		following_url
		gists_url
		gravatar_id
		html_url
		id
		login
		members_url
		name
		node_id
		notification_setting
		organization_id
		organizations_url
		parent
		privacy
		received_events_url
		repos_url
		repositories_url
		role
		site_admin
		slug
		starred_at
		starred_url
		subscriptions_url
		type
		url
		user_view_type
		);
	}

sub _user_required ( $class ) {
	qw(
		actor_type
		avatar_url
		events_url
		followers_url
		following_url
		gists_url
		gravatar_id
		html_url
		id
		login
		node_id
		organizations_url
		received_events_url
		repos_url
		role
		site_admin
		starred_url
		subscriptions_url
		type
		url
		);
	}

sub _team_required ( $class ) {
	qw(
		actor_type
		id
		name
		node_id
		role
		slug
		type
		);
	}

sub _datetime_fields ( $class ) { qw(starred_at) }

sub _validate ( $self ) {
	my @required = ( $self->{actor_type} // '' ) eq 'Team'
		? $self->_team_required
		: $self->_user_required;

	foreach my $field ( @required ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required key <$field>";
		return false;
		}
	return true;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::CopilotSpace::Collaborator - a user or team that collaborates on a Copilot Space

=head1 SYNOPSIS

	use Ghojo::Type::CopilotSpace::Collaborator;

	my $collaborator = Ghojo::Type::CopilotSpace::Collaborator->new( {
		actor_type => 'Team',
		role       => 'reader',
		id         => 1,
		node_id    => 'MDQ6VGVhbTE=',
		name       => 'Developers',
		slug       => 'developers',
		type       => 'Team',
		} );

	say $collaborator->actor_type;  # Team
	say $collaborator->role;        # reader

=head1 DESCRIPTION

This represents a collaborator on a Copilot Space, and the role it has
there. Adding a collaborator to a space with
C</orgs/{org}/copilot-spaces/{space_number}/collaborators> or
C</users/{username}/copilot-spaces/{space_number}/collaborators>
returns one of these.

A collaborator is either a user or a team, and C<actor_type> says
which. Which fields have values depends on that:

=over 4

=item * A user

C<actor_type> is C<User>. It has the fields of a user, such as
C<login>, C<avatar_url>, and C<site_admin>, plus C<actor_type> and
C<role>.

=item * A team

C<actor_type> is C<Team>. It has the fields of a team, such as
C<slug>, C<privacy>, and C<members_url>, plus C<actor_type> and
C<role>.

=back

It comes from these API schemas:

=over 4

=item * C<copilot-space-collaborator>

=back

=over 4

=item * new( HASH_REF )

Create a new collaborator from HASH_REF, a Copilot Space collaborator
as GitHub sends it. It warns about each key that is not a collaborator
field and leaves it out.

If C<actor_type> is C<Team>, HASH_REF must have C<actor_type>, C<id>,
C<name>, C<node_id>, C<role>, C<slug>, and C<type>. Otherwise it is a
user, and HASH_REF must have C<actor_type>, C<avatar_url>,
C<events_url>, C<followers_url>, C<following_url>, C<gists_url>,
C<gravatar_id>, C<html_url>, C<id>, C<login>, C<node_id>,
C<organizations_url>, C<received_events_url>, C<repos_url>, C<role>,
C<site_admin>, C<starred_url>, C<subscriptions_url>, C<type>, and
C<url>. If it does not, C<new> warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * actor_type

One of C<User> or C<Team>. Whether the collaborator is a user or a
team.

=item * avatar_url

A URL. A user's avatar image. Only for a user.

=item * description

A string, or C<undef>. A team's description. Only for a team.

=item * email

A string, or C<undef>. A user's public email address. Only for a user.

=item * events_url

A URL template. A user's events. Only for a user.

=item * followers_url

A URL. A user's followers. Only for a user.

=item * following_url

A URL template. The accounts a user follows. Only for a user.

=item * gists_url

A URL template. A user's gists. Only for a user.

=item * gravatar_id

A string, or C<undef>. A user's Gravatar ID. Only for a user.

=item * html_url

A URL. The web page of the user or team.

=item * id

An integer. The ID of the user or team.

=item * login

A string. A user's login, such as C<octocat>. Only for a user.

=item * members_url

A URL template. A team's members. Only for a team.

=item * name

A string. A team's name, such as C<Developers>. For a user it is the
user's display name, or C<undef>.

=item * node_id

A string. The GraphQL node ID of the user or team.

=item * notification_setting

A string. A team's notification setting, such as
C<notifications_enabled>. Only for a team.

=item * organization_id

An integer. The ID of the organization a team belongs to. Only for a
team.

=item * organizations_url

A URL. A user's organizations. Only for a user.

=item * parent

A hash reference, or C<undef>. A team's parent team. Only for a team.

=item * privacy

A string. A team's privacy, such as C<closed>. Only for a team.

=item * received_events_url

A URL. The events a user received. Only for a user.

=item * repos_url

A URL. A user's repositories. Only for a user.

=item * repositories_url

A URL. A team's repositories. Only for a team.

=item * role

One of C<reader>, C<writer>, or C<admin>. The role the collaborator
has in the space.

=item * site_admin

A boolean. Whether a user is a GitHub site administrator. Only for a
user.

=item * slug

A string. A team's slug, such as C<developers>. Only for a team.

=item * starred_at

A L<Ghojo::Type::Value::DateTime>, or C<undef>. When a user starred a
repository, in lists of stargazers. Only for a user.

=item * starred_url

A URL template. The repositories a user starred. Only for a user.

=item * subscriptions_url

A URL. The repositories a user watches. Only for a user.

=item * type

A string. For a user, the kind of account, such as C<User>. For a
team, C<Team>.

=item * url

A URL. The API URL of the user or team.

=item * user_view_type

A string. How much of a user's profile shows, such as C<public>. Only
for a user.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for Copilot Space collaborators

L<https://docs.github.com/en/rest/copilot-spaces/collaborators?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<copilot-space-collaborator> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
