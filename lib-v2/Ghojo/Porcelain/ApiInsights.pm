package Ghojo::Porcelain::ApiInsights;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::ApiInsights' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::ApiInsights - the friendly layer for API insights

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for an organization's API
insights: the work that takes several of the operations in
L<Ghojo::Plumbing::ApiInsights>. L<Ghojo> loads it. It gives Ghojo a
method for each operation in L<Ghojo::Plumbing::ApiInsights>, and has
no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<api_insights_get_summary_stats_p>. The twin takes the same arguments
and returns a L<Mojo::Promise> that resolves to the same result. Every
method returns a result; see L<Ghojo::Engine> for the errors a result
can have.

Each TIMESTAMP is a UTC time such as C<2026-01-01T00:00:00Z>. The
period starts at C<min_timestamp> and ends at C<max_timestamp>, if you
give one. An ACTOR_TYPE is one of C<installation>, C<classic_pat>,
C<fine_grained_pat>, C<oauth_app>, or C<github_app_user_to_server>.
These need a token from an administrator of ORG. GitHub's numbers can
lag the requests by several hours.

=head2 Methods

=over 4

=item * api_insights_get_route_stats_by_actor( org => ORG, actor_type => ACTOR_TYPE, actor_id => ID, min_timestamp => TIMESTAMP [, max_timestamp => TIMESTAMP, page => N, per_page => N, direction => DIRECTION, sort => ARRAY_REF, api_route_substring => TEXT ] )

Get how much the actor with ID used each API route in ORG during the
period, as a list of
L<Ghojo::Type::Organization::ApiInsights::RouteStats> objects. With
C<api_route_substring>, get only the routes that contain TEXT, in any
case. C<sort> names the fields to sort by, and C<direction> is C<asc>
or C<desc>.

=item * api_insights_get_subject_stats( org => ORG, min_timestamp => TIMESTAMP [, max_timestamp => TIMESTAMP, page => N, per_page => N, direction => DIRECTION, sort => ARRAY_REF, subject_name_substring => TEXT ] )

Get how much each subject, such as an app installation or a user, used
ORG's API during the period, as a list of
L<Ghojo::Type::Organization::ApiInsights::SubjectStats> objects. With
C<subject_name_substring>, get only the subjects whose names contain
TEXT, in any case. C<sort> names the fields to sort by, and
C<direction> is C<asc> or C<desc>.

=item * api_insights_get_summary_stats( org => ORG, min_timestamp => TIMESTAMP [, max_timestamp => TIMESTAMP ] )

Get how many API requests went to ORG during the period, and how many
GitHub rate limited, as a
L<Ghojo::Type::Organization::ApiInsights::SummaryStats>.

=item * api_insights_get_summary_stats_by_actor( org => ORG, actor_type => ACTOR_TYPE, actor_id => ID, min_timestamp => TIMESTAMP [, max_timestamp => TIMESTAMP ] )

Get how many API requests the actor with ID made to ORG during the
period, and how many GitHub rate limited, as a
L<Ghojo::Type::Organization::ApiInsights::SummaryStats>.

=item * api_insights_get_summary_stats_by_user( org => ORG, user_id => ID, min_timestamp => TIMESTAMP [, max_timestamp => TIMESTAMP ] )

Get how many API requests the user with ID made to ORG during the
period, and how many GitHub rate limited, as a
L<Ghojo::Type::Organization::ApiInsights::SummaryStats>.

=item * api_insights_get_time_stats( org => ORG, min_timestamp => TIMESTAMP, timestamp_increment => INCREMENT [, max_timestamp => TIMESTAMP ] )

Get how many API requests went to ORG in each slice of the period, as
a list of L<Ghojo::Type::Organization::ApiInsights::TimeStats>
objects. INCREMENT is the length of a slice, such as C<5m> or C<1h>.

=item * api_insights_get_time_stats_by_actor( org => ORG, actor_type => ACTOR_TYPE, actor_id => ID, min_timestamp => TIMESTAMP, timestamp_increment => INCREMENT [, max_timestamp => TIMESTAMP ] )

Get how many API requests the actor with ID made to ORG in each slice
of the period, as a list of
L<Ghojo::Type::Organization::ApiInsights::TimeStats> objects.
INCREMENT is the length of a slice, such as C<5m> or C<1h>.

=item * api_insights_get_time_stats_by_user( org => ORG, user_id => ID, min_timestamp => TIMESTAMP, timestamp_increment => INCREMENT [, max_timestamp => TIMESTAMP ] )

Get how many API requests the user with ID made to ORG in each slice
of the period, as a list of
L<Ghojo::Type::Organization::ApiInsights::TimeStats> objects.
INCREMENT is the length of a slice, such as C<5m> or C<1h>.

=item * api_insights_get_user_stats( org => ORG, user_id => ID, min_timestamp => TIMESTAMP [, max_timestamp => TIMESTAMP, page => N, per_page => N, direction => DIRECTION, sort => ARRAY_REF, actor_name_substring => TEXT ] )

Get how much each actor, such as an app or a token, used ORG's API for
the user with ID during the period, as a list of
L<Ghojo::Type::Organization::ApiInsights::UserStats> objects. With
C<actor_name_substring>, get only the actors whose names contain TEXT,
in any case. C<sort> names the fields to sort by, and C<direction> is
C<asc> or C<desc>.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::ApiInsights>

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
