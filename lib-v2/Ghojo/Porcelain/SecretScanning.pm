package Ghojo::Porcelain::SecretScanning;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::SecretScanning' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::SecretScanning - the friendly layer for secret scanning

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for secret scanning alerts,
custom patterns, push protection, and scan history: the work that
takes several of the operations in L<Ghojo::Plumbing::SecretScanning>.
L<Ghojo> loads it. It gives Ghojo a method for each operation in
L<Ghojo::Plumbing::SecretScanning>, and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<secret_scanning_list_alerts_for_repo_p>. The twin takes the same
arguments and returns a L<Mojo::Promise> that resolves to the same
result. Every method returns a result; see L<Ghojo::Engine> for the
errors a result can have.

=head2 Methods

=over 4

=item * secret_scanning_bulk_create_org_custom_patterns( org => ORG, patterns => ARRAY_REF )

Create several custom patterns for an organization.

=item * secret_scanning_bulk_create_repo_custom_patterns( owner => OWNER, repo => REPO, patterns => ARRAY_REF )

Create several custom patterns for a repository.

=item * secret_scanning_bulk_delete_org_custom_patterns( org => ORG, patterns => ARRAY_REF [, post_delete_action => ACTION ] )

Delete several of an organization's custom patterns.

=item * secret_scanning_bulk_delete_repo_custom_patterns( owner => OWNER, repo => REPO, patterns => ARRAY_REF [, post_delete_action => ACTION ] )

Delete several of a repository's custom patterns.

=item * secret_scanning_create_push_protection_bypass( owner => OWNER, repo => REPO, reason => REASON, placeholder_id => ID )

Allow a secret that push protection blocked.

=item * secret_scanning_update_alert( owner => OWNER, repo => REPO, alert_number => NUMBER [, state => STATE, resolution => RESOLUTION, resolution_comment => TEXT, assignee => LOGIN, validity => VALIDITY ] )

Resolve, reopen, assign or set the validity of a secret scanning alert.

=item * secret_scanning_update_org_custom_pattern( org => ORG, pattern_id => ID, custom_pattern_version => VERSION [, pattern => REGEX, start_delimiter => REGEX, end_delimiter => REGEX, must_match => ARRAY_REF, must_not_match => ARRAY_REF ] )

Update an organization's custom pattern.

=item * secret_scanning_update_org_pattern_configs( org => ORG [, pattern_config_version => VERSION, provider_pattern_settings => ARRAY_REF, custom_pattern_settings => ARRAY_REF ] )

Update an organization's push protection settings for its patterns.

=item * secret_scanning_update_repo_custom_pattern( owner => OWNER, repo => REPO, pattern_id => ID, custom_pattern_version => VERSION [, pattern => REGEX, start_delimiter => REGEX, end_delimiter => REGEX, must_match => ARRAY_REF, must_not_match => ARRAY_REF ] )

Update a repository's custom pattern.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * secret_scanning_get_alert( owner => OWNER, repo => REPO, alert_number => NUMBER [, hide_secret => BOOLEAN ] )

Get a secret scanning alert.

=item * secret_scanning_get_scan_history( owner => OWNER, repo => REPO )

Get a repository's secret scanning scan history.

=item * secret_scanning_list_alerts_for_org( org => ORG [, state => STATE, secret_type => TYPES, exclude_secret_types => TYPES, exclude_providers => PROVIDERS, providers => PROVIDERS, resolution => RESOLUTIONS, assignee => ASSIGNEE, sort => SORT, direction => DIRECTION, page => N, per_page => N, before => CURSOR, after => CURSOR, validity => VALIDITIES, is_publicly_leaked => BOOLEAN, is_multi_repo => BOOLEAN, hide_secret => BOOLEAN, is_bypassed => BOOLEAN, included_metadata => FIELDS, owner_email_hash => HASH ] )

List an organization's secret scanning alerts.

=item * secret_scanning_list_alerts_for_repo( owner => OWNER, repo => REPO [, state => STATE, secret_type => TYPES, exclude_secret_types => TYPES, exclude_providers => PROVIDERS, providers => PROVIDERS, resolution => RESOLUTIONS, assignee => ASSIGNEE, sort => SORT, direction => DIRECTION, page => N, per_page => N, before => CURSOR, after => CURSOR, validity => VALIDITIES, is_publicly_leaked => BOOLEAN, is_multi_repo => BOOLEAN, hide_secret => BOOLEAN, is_bypassed => BOOLEAN, included_metadata => FIELDS, owner_email_hash => HASH ] )

List a repository's secret scanning alerts.

=item * secret_scanning_list_locations_for_alert( owner => OWNER, repo => REPO, alert_number => NUMBER [, page => N, per_page => N ] )

List where a secret scanning alert's secret was found.

=item * secret_scanning_list_org_custom_patterns( org => ORG [, state => STATE, push_protection => SETTING, sort => SORT, direction => DIRECTION, before => CURSOR, after => CURSOR ] )

List an organization's secret scanning custom patterns.

=item * secret_scanning_list_org_pattern_configs( org => ORG )

Get an organization's push protection settings for its patterns.

=item * secret_scanning_list_repo_custom_patterns( owner => OWNER, repo => REPO [, state => STATE, push_protection => SETTING, sort => SORT, direction => DIRECTION, before => CURSOR, after => CURSOR ] )

List a repository's secret scanning custom patterns.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::SecretScanning>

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
