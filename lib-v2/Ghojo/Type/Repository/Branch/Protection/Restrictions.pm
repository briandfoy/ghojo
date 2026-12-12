package Ghojo::Type::Repository::Branch::Protection::Restrictions;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

use Ghojo::Type::App;
use Ghojo::Type::Organization::Team;
use Ghojo::Type::User;

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Branch::Protection::Restrictions - who may push to a protected branch

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Branch::Protection::Restrictions;

	my $restrictions = Ghojo::Type::Repository::Branch::Protection::Restrictions->new( {
		url       => 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection/restrictions',
		users_url => 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection/restrictions/users',
		teams_url => 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection/restrictions/teams',
		apps_url  => 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection/restrictions/apps',
		users     => [ { login => 'octocat', id => 1 } ],
		teams     => [ { slug => 'justice-league', id => 1 } ],
		apps      => [ { slug => 'octoapp', id => 1 } ],
		} );

	say $restrictions->users->[0]->login;  # octocat
	say $restrictions->teams->[0]->slug;   # justice-league

=head1 DESCRIPTION

This represents the restrictions on a protected branch: the users,
teams, and apps that may push to it. Getting the restrictions with
C</repos/{owner}/{repo}/branches/{branch}/protection/restrictions>
returns one of these.

It comes from these API schemas:

=over 4

=item * C<branch-restriction-policy>

=back

=over 4

=item * new( HASH_REF )

Create new branch restrictions from HASH_REF, the restrictions as
GitHub sends them. Each of C<users> becomes a L<Ghojo::Type::User>,
each of C<teams> a L<Ghojo::Type::Organization::Team>, and each of
C<apps> a L<Ghojo::Type::App>. It warns about each key that is not a
restrictions field and leaves it out. If HASH_REF does not have one of
C<url>, C<users_url>, C<teams_url>, C<apps_url>, C<users>, C<teams>,
or C<apps>, it warns and returns nothing.

=cut

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{users} = [ map { Ghojo::Type::User->new( $_ ) } $data{users}->@* ]
		if defined $data{users};

	$data{teams} = [ map { Ghojo::Type::Organization::Team->new( $_ ) } $data{teams}->@* ]
		if defined $data{teams};

	$data{apps} = [ map { Ghojo::Type::App->new( $_ ) } $data{apps}->@* ]
		if defined $data{apps};

	$class->SUPER::new( \%data );
	}

sub _accepts ( $class ) {
	qw(
		apps
		apps_url
		teams
		teams_url
		url
		users
		users_url
		);
	}

sub _required ( $class ) {
	qw(
		apps
		apps_url
		teams
		teams_url
		url
		users
		users_url
		);
	}

sub _validate ( $self ) {
	foreach my $field ( $self->_required ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required key <$field>";
		return false;
		}
	return true;
	}

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * apps

An array reference of L<Ghojo::Type::App> objects, the GitHub Apps
that may push to the branch.

=item * apps_url

A URL. The API URL of the list of apps that may push to the branch.

=item * teams

An array reference of L<Ghojo::Type::Organization::Team> objects, the
teams that may push to the branch.

=item * teams_url

A URL. The API URL of the list of teams that may push to the branch.

=item * url

A URL. The API URL of these restrictions.

=item * users

An array reference of L<Ghojo::Type::User> objects, the users that may
push to the branch.

=item * users_url

A URL. The API URL of the list of users that may push to the branch.

=back

=head1 SEE ALSO

=over 4

=item * About protected branches

L<https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches>

=item * The REST endpoints for protected branches

L<https://docs.github.com/en/rest/branches/branch-protection?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<branch-restriction-policy> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
