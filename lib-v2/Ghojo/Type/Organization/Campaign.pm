package Ghojo::Type::Organization::Campaign;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

use Ghojo::Type::Organization::Team;
use Ghojo::Type::User;

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{managers} = [ map { Ghojo::Type::User->new( $_ ) } $data{managers}->@* ]
		if defined $data{managers};

	$data{team_managers} = [ map { Ghojo::Type::Organization::Team->new( $_ ) } $data{team_managers}->@* ]
		if defined $data{team_managers};

	$class->SUPER::new( \%data );
	}

sub _accepts ( $class ) {
	qw(
		alert_stats
		closed_at
		contact_link
		created_at
		description
		ends_at
		managers
		name
		number
		published_at
		state
		team_managers
		updated_at
		);
	}

sub _required ( $class ) {
	qw(
		contact_link
		created_at
		description
		ends_at
		managers
		number
		state
		updated_at
		);
	}

sub _datetime_fields ( $class ) { qw(closed_at created_at ends_at published_at updated_at) }

sub _validate ( $self ) {
	foreach my $field ( $self->_required ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required key <$field>";
		return false;
		}
	return true;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::Campaign - a security campaign in an organization

=head1 SYNOPSIS

	use Ghojo::Type::Organization::Campaign;

	my $campaign = Ghojo::Type::Organization::Campaign->new( {
		number       => 3,
		name         => 'Critical CodeQL alert',
		description  => 'Address critical alerts before they are exploited.',
		managers     => [ { login => 'octocat', id => 1 } ],
		state        => 'open',
		created_at   => '2024-02-14T12:29:18Z',
		updated_at   => '2024-02-14T12:29:18Z',
		ends_at      => '2024-03-14T12:29:18Z',
		contact_link => undef,
		} );

	say $campaign->number;  # 3
	say $campaign->state;   # open

=head1 DESCRIPTION

This represents a security campaign, a group of security alerts in an
organization's repositories that the organization asks its developers
to fix by a certain date. Creating one with C</orgs/{org}/campaigns>
returns one of these.

It comes from these API schemas:

=over 4

=item * C<campaign-summary>

=back

=over 4

=item * new( HASH_REF )

Create a new campaign from HASH_REF, a campaign as GitHub sends it. It
warns about each key that is not a campaign field and leaves it out.
If HASH_REF does not have one of C<contact_link>, C<created_at>,
C<description>, C<ends_at>, C<managers>, C<number>, C<state>, or
C<updated_at>, it warns and returns nothing. C<contact_link> may be
C<undef>, but the key must be there.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * alert_stats

A hash reference with the keys C<open_count>, C<closed_count>, and
C<in_progress_count>, the number of the campaign's alerts in each
state.

=item * closed_at

A L<Ghojo::Type::Value::DateTime>, or C<undef> if the campaign is
still open. When the campaign was closed.

=item * contact_link

A URL, or C<undef>. Where to get help with the campaign.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the campaign was created.

=item * description

A string. What the campaign is for.

=item * ends_at

A L<Ghojo::Type::Value::DateTime>. When the campaign ends.

=item * managers

An array reference of L<Ghojo::Type::User> objects, the users who
manage the campaign.

=item * name

A string. The name of the campaign, such as C<Critical CodeQL alert>.

=item * number

An integer. The campaign's number in the organization.

=item * published_at

A L<Ghojo::Type::Value::DateTime>. When the campaign was published.

=item * state

One of C<open> or C<closed>. Whether the campaign is open.

=item * team_managers

An array reference of L<Ghojo::Type::Organization::Team> objects, the
teams who manage the campaign.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the campaign was last changed.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Organization::Team>

=item * L<Ghojo::Type::User>

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * About security campaigns

L<https://docs.github.com/en/code-security/securing-your-organization/fixing-security-alerts-at-scale/about-security-campaigns>

=item * The REST endpoints for security campaigns

L<https://docs.github.com/en/rest/campaigns/campaigns?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<campaign-summary> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
