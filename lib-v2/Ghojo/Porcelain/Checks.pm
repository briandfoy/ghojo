package Ghojo::Porcelain::Checks;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Checks' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Checks - the friendly layer for check runs and check suites

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for check runs and check suites:
the work that takes several of the operations in
L<Ghojo::Plumbing::Checks>. L<Ghojo> loads it. It gives Ghojo a method
for each operation in L<Ghojo::Plumbing::Checks>, and has no other
behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<checks_list_for_ref_p>. The twin takes the same arguments and
returns a L<Mojo::Promise> that resolves to the same result. Every
method returns a result; see L<Ghojo::Engine> for the errors a result
can have.

=head2 Methods

=over 4

=item * checks_create( owner => OWNER, repo => REPO, name => NAME, head_sha => SHA [, details_url => URL, external_id => ID, status => STATUS, started_at => TIMESTAMP, conclusion => CONCLUSION, completed_at => TIMESTAMP, output => HASH_REF, actions => ARRAY_REF ] )

Create a check run on a commit, and get it as a
L<Ghojo::Type::Repository::CheckSuite::Run>. Only a GitHub App can
do this.

=item * checks_create_suite( owner => OWNER, repo => REPO, head_sha => SHA )

Create a check suite for a commit, and get it, or the suite that
already exists, as a L<Ghojo::Type::Repository::CheckSuite>. Only a
GitHub App can do this.

=item * checks_rerequest_run( owner => OWNER, repo => REPO, check_run_id => ID )

Run a check run again. The success holds nothing.

=item * checks_rerequest_suite( owner => OWNER, repo => REPO, check_suite_id => ID )

Run a check suite again. The success holds nothing.

=item * checks_set_suites_preferences( owner => OWNER, repo => REPO [, auto_trigger_checks => ARRAY_REF ] )

Choose which GitHub Apps create check suites automatically, and get
the new preferences as a
L<Ghojo::Type::Repository::CheckSuite::Preference>.

=item * checks_update( owner => OWNER, repo => REPO, check_run_id => ID [, name => NAME, details_url => URL, external_id => ID, started_at => TIMESTAMP, status => STATUS, conclusion => CONCLUSION, completed_at => TIMESTAMP, output => HASH_REF, actions => ARRAY_REF ] )

Update a check run, and get it as a
L<Ghojo::Type::Repository::CheckSuite::Run>. Only a GitHub App can
do this.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * checks_get( owner => OWNER, repo => REPO, check_run_id => ID )

Get a check run.

=item * checks_get_suite( owner => OWNER, repo => REPO, check_suite_id => ID )

Get a check suite.

=item * checks_list_annotations( owner => OWNER, repo => REPO, check_run_id => ID [, per_page => N, page => N ] )

List the annotations on a check run.

=item * checks_list_for_ref( owner => OWNER, repo => REPO, ref => REF [, check_name => NAME, status => STATUS, filter => FILTER, per_page => N, page => N, app_id => ID ] )

List the check runs for a Git reference.

=item * checks_list_for_suite( owner => OWNER, repo => REPO, check_suite_id => ID [, check_name => NAME, status => STATUS, filter => FILTER, per_page => N, page => N ] )

List the check runs in a check suite.

=item * checks_list_suites_for_ref( owner => OWNER, repo => REPO, ref => REF [, app_id => ID, check_name => NAME, per_page => N, page => N ] )

List the check suites for a Git reference.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Checks>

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
