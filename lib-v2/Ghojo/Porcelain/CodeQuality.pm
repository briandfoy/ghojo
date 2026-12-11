package Ghojo::Porcelain::CodeQuality;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::CodeQuality' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::CodeQuality - the friendly layer for code quality

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for a repository's code quality
findings and setup: the work that takes several of the operations in
L<Ghojo::Plumbing::CodeQuality>. L<Ghojo> loads it. It gives Ghojo a
method for each operation in L<Ghojo::Plumbing::CodeQuality>, and has
no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<code_quality_list_findings_for_repo_p>. The twin takes the same
arguments and returns a L<Mojo::Promise> that resolves to the same
result. Every method returns a result; see L<Ghojo::Engine> for the
errors a result can have.

=head2 Methods

=over 4

=item * code_quality_update_setup( owner => OWNER, repo => REPO [, state => STATE, runner_type => TYPE, runner_label => LABEL, languages => ARRAY_REF, ai_findings_option => OPTION ] )

Change a repository's code quality setup; give at least one of the
optional values. A success holds a
L<Ghojo::Type::Repository::CodeQualitySetup::UpdateResponse>, with the
run's ID and URL when the change starts an analysis run that happens
later.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * code_quality_get_finding( owner => OWNER, repo => REPO, finding_number => NUMBER )

Get one of a repository's code quality findings.

=item * code_quality_get_setup( owner => OWNER, repo => REPO )

Get a repository's code quality setup.

=item * code_quality_list_findings_for_repo( owner => OWNER, repo => REPO [, per_page => N, direction => DIRECTION, before => CURSOR, after => CURSOR, state => STATE ] )

List a repository's code quality findings.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::CodeQuality>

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
