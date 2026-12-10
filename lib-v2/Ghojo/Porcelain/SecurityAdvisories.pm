package Ghojo::Porcelain::SecurityAdvisories;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::SecurityAdvisories' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::SecurityAdvisories - the friendly layer for security advisories

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for global and repository
security advisories: the work that takes several of the operations in
L<Ghojo::Plumbing::SecurityAdvisories>. L<Ghojo> loads it. It gives
Ghojo a method for each operation in
L<Ghojo::Plumbing::SecurityAdvisories>, and has no other behaviors
yet.

Each method has a twin whose name ends in C<_p>, such as
C<security_advisories_list_repository_advisories_p>. The twin takes
the same arguments and returns a L<Mojo::Promise> that resolves to the
same result. Every method returns a result; see L<Ghojo::Engine> for
the errors a result can have.

=head2 Methods

=over 4

=item * security_advisories_create_fork( owner => OWNER, repo => REPO, ghsa_id => GHSA_ID )

Make a temporary private fork to fix a repository security advisory.
GitHub makes the fork later, and it can take a few minutes to be
ready.

=item * security_advisories_create_private_vulnerability_report( owner => OWNER, repo => REPO, summary => TEXT, description => TEXT [, vulnerabilities => ARRAY_REF, cwe_ids => ARRAY_REF, severity => SEVERITY, cvss_vector_string => VECTOR, start_private_fork => BOOLEAN ] )

Privately report a vulnerability to a repository's maintainers.

=item * security_advisories_create_repository_advisory( owner => OWNER, repo => REPO, summary => TEXT, description => TEXT, vulnerabilities => ARRAY_REF [, cve_id => CVE_ID, cwe_ids => ARRAY_REF, credits => ARRAY_REF, severity => SEVERITY, cvss_vector_string => VECTOR, start_private_fork => BOOLEAN ] )

Create a draft security advisory for a repository.

=item * security_advisories_create_repository_advisory_comment( owner => OWNER, repo => REPO, ghsa_id => GHSA_ID, body => TEXT )

Comment on a repository security advisory.

=item * security_advisories_create_repository_advisory_cve_request( owner => OWNER, repo => REPO, ghsa_id => GHSA_ID )

Ask GitHub for a CVE number for a repository security advisory.
GitHub handles the request later.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * security_advisories_get_global_advisory( ghsa_id => GHSA_ID )

Get an advisory from the GitHub Advisory Database.

=item * security_advisories_get_repository_advisory( owner => OWNER, repo => REPO, ghsa_id => GHSA_ID )

Get a repository security advisory.

=item * security_advisories_get_repository_advisory_comment( owner => OWNER, repo => REPO, ghsa_id => GHSA_ID, comment_id => ID )

Get a comment on a repository security advisory.

=item * security_advisories_list_global_advisories( [ ghsa_id => GHSA_ID, type => TYPE, cve_id => CVE_ID, ecosystem => ECOSYSTEM, severity => SEVERITY, cwes => CWES, is_withdrawn => BOOLEAN, affects => PACKAGES, published => DATES, updated => DATES, modified => DATES, epss_percentage => EPSS, epss_percentile => EPSS, before => CURSOR, after => CURSOR, direction => DIRECTION, per_page => N, sort => SORT ] )

List the advisories in the GitHub Advisory Database.

=item * security_advisories_list_org_repository_advisories( org => ORG [, direction => DIRECTION, sort => SORT, before => CURSOR, after => CURSOR, per_page => N, state => STATE ] )

List the security advisories of an organization's repositories.

=item * security_advisories_list_repository_advisories( owner => OWNER, repo => REPO [, direction => DIRECTION, sort => SORT, before => CURSOR, after => CURSOR, per_page => N, state => STATE ] )

List a repository's security advisories.

=item * security_advisories_list_repository_advisory_comments( owner => OWNER, repo => REPO, ghsa_id => GHSA_ID [, since => TIMESTAMP, per_page => N, page => N ] )

List the comments on a repository security advisory.

=item * security_advisories_update_repository_advisory( owner => OWNER, repo => REPO, ghsa_id => GHSA_ID [, summary => TEXT, description => TEXT, cve_id => CVE_ID, vulnerabilities => ARRAY_REF, cwe_ids => ARRAY_REF, credits => ARRAY_REF, severity => SEVERITY, cvss_vector_string => VECTOR, state => STATE, collaborating_users => ARRAY_REF, collaborating_teams => ARRAY_REF ] )

Update a repository security advisory.

=item * security_advisories_update_repository_advisory_comment( owner => OWNER, repo => REPO, ghsa_id => GHSA_ID, comment_id => ID, body => TEXT )

Change a comment on a repository security advisory.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::SecurityAdvisories>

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
