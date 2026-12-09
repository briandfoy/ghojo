package Ghojo::Type::RateLimitResource;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		limit
		name
		remaining
		reset
		used
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::RateLimitResource - one named rate-limit budget

=head1 SYNOPSIS

	use Ghojo::Type::RateLimitResource;

	my $resource = Ghojo::Type::RateLimitResource->new( {
		name      => 'core',
		limit     => 5000,
		used      => 1,
		remaining => 4999,
		reset     => 1691591363,
		} );

	say $resource->remaining, ' of ', $resource->limit;  # 4999 of 5000
	say 'This is the core budget' if $resource->is_core;

=head1 DESCRIPTION

This represents one of GitHub's rate-limit budgets, such as the core
REST API, search, or GraphQL, along with the name of that budget.
GitHub names each budget by its key in the C<resources> of the
C</rate_limit> overview, and does not put the name in the budget
itself.

It comes from these API schemas:

=over 4

=item * C<rate-limit>

=back

=over 4

=item * new( HASH_REF )

Create a new budget from HASH_REF, a budget as GitHub sends it with
its C<name> added. It warns about each key that is not a budget field
and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * limit

An integer. The most requests the budget allows in its period.

=item * name

A string. The name of the budget, such as C<core> or C<search>.

=item * remaining

An integer. How many requests are left in the budget for this period.

=item * reset

An integer. The time, in epoch seconds, when the budget's period ends
and C<remaining> goes back up to C<limit>.

=item * used

An integer. How many requests the budget has used in this period.

=back

=head2 Methods

Each of these returns true if the budget has that name, and false
otherwise.

=over 4

=item * is_actions_runner_registration

The budget for registering self-hosted runners for GitHub Actions.

=cut

sub is_actions_runner_registration ( $self ) { $self->_is( 'actions_runner_registration' ) }

=item * is_code_scanning_autofix

The budget for code scanning autofix.

=cut

sub is_code_scanning_autofix ( $self ) { $self->_is( 'code_scanning_autofix' ) }

=item * is_code_search

The budget for the code search API.

=cut

sub is_code_search ( $self ) { $self->_is( 'code_search' ) }

=item * is_copilot_usage_records

The budget for Copilot usage records.

=cut

sub is_copilot_usage_records ( $self ) { $self->_is( 'copilot_usage_records' ) }

=item * is_core

The budget for most of the REST API.

=cut

sub is_core ( $self ) { $self->_is( 'core' ) }

=item * is_dependency_sbom

The budget for exporting a software bill of materials.

=cut

sub is_dependency_sbom ( $self ) { $self->_is( 'dependency_sbom' ) }

=item * is_dependency_snapshots

The budget for submitting dependency snapshots.

=cut

sub is_dependency_snapshots ( $self ) { $self->_is( 'dependency_snapshots' ) }

=item * is_graphql

The budget for the GraphQL API.

=cut

sub is_graphql ( $self ) { $self->_is( 'graphql' ) }

=item * is_integration_manifest

The budget for the GitHub App manifest endpoint.

=cut

sub is_integration_manifest ( $self ) { $self->_is( 'integration_manifest' ) }

=item * is_scim

The budget for the SCIM API.

=cut

sub is_scim ( $self ) { $self->_is( 'scim' ) }

=item * is_search

The budget for the search API, other than code search.

=cut

sub is_search ( $self ) { $self->_is( 'search' ) }

=item * is_source_import

The budget for the source import API.

=cut

sub is_source_import ( $self ) { $self->_is( 'source_import' ) }

=back

=cut

sub _is ( $self, $name ) { ( $self->name // '' ) eq $name }

=head1 SEE ALSO

=over 4

=item * Rate limits for the REST API

L<https://docs.github.com/en/rest/using-the-rest-api/rate-limits-for-the-rest-api?apiVersion=2026-03-10>

=item * The REST endpoint for rate limits

L<https://docs.github.com/en/rest/rate-limit/rate-limit?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<rate-limit> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
