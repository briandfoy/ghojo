package Ghojo::Porcelain::CodeScanning;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::CodeScanning' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::CodeScanning - the friendly layer for code scanning

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for code scanning alerts and
their autofixes, analyses and SARIF uploads, CodeQL databases and
variant analyses, default setup, and AI Scan: the work that takes
several of the operations in L<Ghojo::Plumbing::CodeScanning>.
L<Ghojo> loads it. It gives Ghojo a method for each operation in
L<Ghojo::Plumbing::CodeScanning>, and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<code_scanning_list_alerts_for_repo_p>. The twin takes the same
arguments and returns a L<Mojo::Promise> that resolves to the same
result. Every method returns a result; see L<Ghojo::Engine> for the
errors a result can have.

=head2 Methods

=over 4

=item * code_scanning_commit_autofix( owner => OWNER, repo => REPO, alert_number => NUMBER [, target_ref => REF, message => TEXT ] )

Commit a code scanning alert's autofix to a branch, and get a
L<Ghojo::Type::Repository::CodeScanningAlert::AutofixCommits>.

=item * code_scanning_create_autofix( owner => OWNER, repo => REPO, alert_number => NUMBER )

Ask GitHub to make an autofix for a code scanning alert, and get a
L<Ghojo::Type::Repository::CodeScanningAlert::Autofix>. If the alert
has no autofix yet, GitHub makes it later, and the autofix's status is
C<pending>.

=item * code_scanning_create_variant_analysis( owner => OWNER, repo => REPO, language => LANGUAGE, query_pack => BASE64 [, repositories => [ FULL_NAME ], repository_lists => [ LIST ], repository_owners => [ OWNER ] ] )

Run a CodeQL query against many repositories, and get a
L<Ghojo::Type::Repository::VariantAnalysis>. Give exactly one of
C<repositories>, C<repository_lists> or C<repository_owners>.

=item * code_scanning_delete_analysis( owner => OWNER, repo => REPO, analysis_id => ID [, confirm_delete => CONFIRM ] )

Delete a code scanning analysis, and get a
L<Ghojo::Type::Repository::CodeScanningAnalysis::Deletion> with the
URLs for deleting the next analysis in its set. Deleting the last
analysis in a set needs C<confirm_delete> set to C<true>.

=item * code_scanning_delete_codeql_database( owner => OWNER, repo => REPO, language => LANGUAGE )

Delete a repository's CodeQL database for a language. GitHub returns
no message body.

=item * code_scanning_upload_sarif( owner => OWNER, repo => REPO, commit_sha => SHA, ref => REF, sarif => BASE64 [, checkout_uri => URI, started_at => DATETIME, tool_name => NAME, validate => BOOLEAN ] )

Upload code scanning results as SARIF, and get a
L<Ghojo::Type::Repository::CodeScanningSarifsReceipt>. GitHub
processes the upload later.

=item * code_scanning_update_ai_scan_enablement( owner => OWNER, repo => REPO [, pr_scan => SETTING, repository_scan => SETTING ] )

Turn AI Scan on or off for a repository, and get the updated
L<Ghojo::Type::CodeScanning::AiScanEnablement>. Give at least one of
C<pr_scan> and C<repository_scan>.

=item * code_scanning_update_ai_scan_enablement_for_org( org => ORG [, pr_scan => SETTING, repository_scan => SETTING ] )

Turn AI Scan on or off for an organization, and get the updated
L<Ghojo::Type::CodeScanning::AiScanOrgSettings>. Give at least one of
C<pr_scan> and C<repository_scan>.

=item * code_scanning_update_alert( owner => OWNER, repo => REPO, alert_number => NUMBER [, state => STATE, dismissed_reason => REASON, dismissed_comment => TEXT, create_request => BOOLEAN, assignees => [ LOGIN ] ] )

Dismiss or reopen a code scanning alert, or change who it's assigned
to, and get the updated L<Ghojo::Type::Repository::CodeScanningAlert>.
Give at least one of C<state> and C<assignees>.

=item * code_scanning_update_default_setup( owner => OWNER, repo => REPO [, state => STATE, runner_type => TYPE, runner_label => LABEL, query_suite => SUITE, threat_model => MODEL, languages => [ LANGUAGE ] ] )

Change a repository's code scanning default setup, and get a
L<Ghojo::Type::Repository::CodeScanningDefaultSetup::UpdateResponse>.
When the change starts a run, GitHub applies it later, and the object
has the run's ID and URL; otherwise the object has no fields.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * code_scanning_get_ai_scan_enablement( owner => OWNER, repo => REPO )

Get whether AI Scan is on for a repository.

=item * code_scanning_get_ai_scan_enablement_for_org( org => ORG )

Get an organization's AI Scan setting.

=item * code_scanning_get_alert( owner => OWNER, repo => REPO, alert_number => NUMBER )

Get a code scanning alert.

=item * code_scanning_get_analysis( owner => OWNER, repo => REPO, analysis_id => ID )

Get a code scanning analysis.

=item * code_scanning_get_autofix( owner => OWNER, repo => REPO, alert_number => NUMBER )

Get the status of a code scanning alert's autofix.

=item * code_scanning_get_codeql_database( owner => OWNER, repo => REPO, language => LANGUAGE )

Get a repository's CodeQL database for a language.

=item * code_scanning_get_default_setup( owner => OWNER, repo => REPO )

Get a repository's code scanning default setup.

=item * code_scanning_get_sarif( owner => OWNER, repo => REPO, sarif_id => ID )

Get the processing status of a SARIF upload.

=item * code_scanning_get_variant_analysis( owner => OWNER, repo => REPO, codeql_variant_analysis_id => ID )

Get the summary of a CodeQL variant analysis.

=item * code_scanning_get_variant_analysis_repo_task( owner => OWNER, repo => REPO, codeql_variant_analysis_id => ID, repo_owner => OWNER, repo_name => REPO )

Get how one repository is doing in a CodeQL variant analysis.

=item * code_scanning_list_alert_instances( owner => OWNER, repo => REPO, alert_number => NUMBER [, page => N, per_page => N, ref => REF, pr => NUMBER ] )

List the places a code scanning alert was found.

=item * code_scanning_list_alerts_for_org( org => ORG [, tool_name => NAME, tool_guid => GUID, before => CURSOR, after => CURSOR, page => N, per_page => N, direction => DIRECTION, state => STATE, sort => SORT, severity => SEVERITY, assignees => LOGINS ] )

List the code scanning alerts in an organization's repositories.

=item * code_scanning_list_alerts_for_repo( owner => OWNER, repo => REPO [, tool_name => NAME, tool_guid => GUID, page => N, per_page => N, ref => REF, pr => NUMBER, direction => DIRECTION, before => CURSOR, after => CURSOR, sort => SORT, state => STATE, severity => SEVERITY, assignees => LOGINS ] )

List a repository's code scanning alerts.

=item * code_scanning_list_codeql_databases( owner => OWNER, repo => REPO )

List a repository's CodeQL databases.

=item * code_scanning_list_recent_analyses( owner => OWNER, repo => REPO [, tool_name => NAME, tool_guid => GUID, page => N, per_page => N, pr => NUMBER, ref => REF, sarif_id => ID, direction => DIRECTION, sort => SORT ] )

List a repository's code scanning analyses, newest first.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::CodeScanning>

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
