package Ghojo::Type::Repository::Pages::Deployment::Status;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		status
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Pages::Deployment::Status - the status of a GitHub Pages deployment

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Pages::Deployment::Status;

	my $status = Ghojo::Type::Repository::Pages::Deployment::Status->new( {
		status => 'succeed',
		} );

	say $status->status;  # succeed

=head1 DESCRIPTION

This represents where a GitHub Pages deployment is now. Getting a
deployment with
C</repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}>
returns one of these.

It comes from these API schemas:

=over 4

=item * C<pages-deployment-status>

=back

=over 4

=item * new( HASH_REF )

Create a new Pages deployment status from HASH_REF, a Pages deployment
status as GitHub sends it. It warns about each key that is not a Pages
deployment status field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * status

A string. The current status of the deployment: one of
C<deployment_in_progress>, C<syncing_files>, C<finished_file_sync>,
C<updating_pages>, C<purging_cdn>, C<deployment_cancelled>,
C<deployment_failed>, C<deployment_content_failed>,
C<deployment_attempt_error>, C<deployment_lost>, or C<succeed>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub Pages

L<https://docs.github.com/en/rest/pages/pages?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<pages-deployment-status> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
