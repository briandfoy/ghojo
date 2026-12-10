package Ghojo::Type::Repository::Workflow::DispatchResponse;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		html_url
		run_url
		workflow_run_id
		);
	}

sub _validate ( $self ) {
	foreach my $field ( qw(html_url run_url workflow_run_id) ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required field <$field>";
		return false;
		}
	return true;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Workflow::DispatchResponse - the workflow run that a workflow dispatch started

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Workflow::DispatchResponse;

	my $response = Ghojo::Type::Repository::Workflow::DispatchResponse->new( {
		workflow_run_id => 1,
		run_url         => 'https://api.github.com/repos/octo-org/octo-repo/actions/runs/1',
		html_url        => 'https://github.com/octo-org/octo-repo/actions/runs/1',
		} );

	say $response->workflow_run_id;  # 1

=head1 DESCRIPTION

This represents GitHub's answer to a workflow dispatch, which starts a
workflow that runs on the C<workflow_dispatch> event. It says which
workflow run the dispatch started and where to find it.

It comes from these API schemas:

=over 4

=item * C<workflow-dispatch-response>

=back

=over 4

=item * new( HASH_REF )

Create a new dispatch response from HASH_REF, a workflow dispatch
response as GitHub sends it. It warns about each key that is not a
dispatch response field and leaves it out. It warns and returns
nothing if HASH_REF has no C<html_url>, C<run_url> or
C<workflow_run_id> key.

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * html_url

A URL. The web page of the workflow run, such as
C<https://github.com/octo-org/octo-repo/actions/runs/1>.

=item * run_url

A URL. The API URL of the workflow run, such as
C<https://api.github.com/repos/octo-org/octo-repo/actions/runs/1>.

=item * workflow_run_id

An integer. The ID of the workflow run that the dispatch started.

=back

=head1 SEE ALSO

=over 4

=item * Manually running a workflow

L<https://docs.github.com/en/actions/managing-workflow-runs-and-deployments/managing-workflow-runs/manually-running-a-workflow>

=item * The REST endpoints for workflows

L<https://docs.github.com/en/rest/actions/workflows?apiVersion=2026-03-10>

=item * L<Ghojo::Type::Repository::Workflow::Run>

=item * GitHub's OpenAPI description of the REST API, which defines the C<workflow-dispatch-response> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
