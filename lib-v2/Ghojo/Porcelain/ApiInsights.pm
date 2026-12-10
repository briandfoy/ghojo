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

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * api_insights_get_route_stats_by_actor( org => ORG, actor_type => TYPE, actor_id => ID, min_timestamp => TIMESTAMP [, max_timestamp => TIMESTAMP, page => N, per_page => N, direction => DIRECTION, sort => ARRAY_REF, api_route_substring => TEXT ] )

Get an organization's API route stats for one actor.

=item * api_insights_get_subject_stats( org => ORG, min_timestamp => TIMESTAMP [, max_timestamp => TIMESTAMP, page => N, per_page => N, direction => DIRECTION, sort => ARRAY_REF, subject_name_substring => TEXT ] )

Get an organization's API stats by subject.

=item * api_insights_get_summary_stats( org => ORG, min_timestamp => TIMESTAMP [, max_timestamp => TIMESTAMP ] )

Get a summary of an organization's API use.

=item * api_insights_get_summary_stats_by_actor( org => ORG, actor_type => TYPE, actor_id => ID, min_timestamp => TIMESTAMP [, max_timestamp => TIMESTAMP ] )

Get a summary of an organization's API use by one actor.

=item * api_insights_get_summary_stats_by_user( org => ORG, user_id => ID, min_timestamp => TIMESTAMP [, max_timestamp => TIMESTAMP ] )

Get a summary of an organization's API use by one user.

=item * api_insights_get_time_stats( org => ORG, min_timestamp => TIMESTAMP, timestamp_increment => INCREMENT [, max_timestamp => TIMESTAMP ] )

Get an organization's API use over time.

=item * api_insights_get_time_stats_by_actor( org => ORG, actor_type => TYPE, actor_id => ID, min_timestamp => TIMESTAMP, timestamp_increment => INCREMENT [, max_timestamp => TIMESTAMP ] )

Get an organization's API use over time by one actor.

=item * api_insights_get_time_stats_by_user( org => ORG, user_id => ID, min_timestamp => TIMESTAMP, timestamp_increment => INCREMENT [, max_timestamp => TIMESTAMP ] )

Get an organization's API use over time by one user.

=item * api_insights_get_user_stats( org => ORG, user_id => ID, min_timestamp => TIMESTAMP [, max_timestamp => TIMESTAMP, page => N, per_page => N, direction => DIRECTION, sort => ARRAY_REF, actor_name_substring => TEXT ] )

Get an organization's API stats for one user.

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
