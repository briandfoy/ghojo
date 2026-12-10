package Ghojo::Porcelain::Campaigns;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Campaigns' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Campaigns - the friendly layer for security campaigns

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for security campaigns: the work
that takes several of the operations in L<Ghojo::Plumbing::Campaigns>.
L<Ghojo> loads it. It gives Ghojo a method for each operation in
L<Ghojo::Plumbing::Campaigns>, and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<campaigns_list_org_campaigns_p>. The twin takes the same arguments
and returns a L<Mojo::Promise> that resolves to the same result. Every
method returns a result; see L<Ghojo::Engine> for the errors a result
can have.

=head2 Methods

=over 4

=item * campaigns_create_campaign( org => ORG, name => NAME, description => TEXT, ends_at => DATETIME [, managers => [ LOGIN ], team_managers => [ SLUG ], contact_link => URL, code_scanning_alerts => [ ALERTS ], generate_issues => BOOLEAN, secret_scanning_alerts => [ ALERTS ] ] )

Start a security campaign for an organization's alerts,
and get the new L<Ghojo::Type::Organization::Campaign>. Give exactly
one of C<code_scanning_alerts> or C<secret_scanning_alerts>.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * campaigns_delete_campaign( org => ORG, campaign_number => NUMBER )

Delete a security campaign.

=item * campaigns_get_campaign_summary( org => ORG, campaign_number => NUMBER )

Get one of an organization's security campaigns and its alert counts.

=item * campaigns_list_org_campaigns( org => ORG [, page => N, per_page => N, direction => DIRECTION, state => STATE, sort => SORT ] )

List an organization's security campaigns.

=item * campaigns_update_campaign( org => ORG, campaign_number => NUMBER [, name => NAME, description => TEXT, managers => [ LOGIN ], team_managers => [ SLUG ], ends_at => DATETIME, contact_link => URL, state => STATE ] )

Change a security campaign's details, or open or close it.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Campaigns>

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
