package Ghojo::Type::Repository::CodeQualitySetup::UpdateResponse;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		run_id
		run_url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::CodeQualitySetup::UpdateResponse - the run started by a code quality setup update

=head1 SYNOPSIS

	use Ghojo::Type::Repository::CodeQualitySetup::UpdateResponse;

	my $response = Ghojo::Type::Repository::CodeQualitySetup::UpdateResponse->new( {
		run_id  => 42,
		run_url => 'https://api.github.com/repos/octocat/hello-world/actions/runs/42',
		} );

	say $response->run_id;   # 42

=head1 DESCRIPTION

This represents what GitHub sends back when updating a repository's
code quality setup with C<PATCH /repos/{owner}/{repo}/code-quality/setup>
starts a run. GitHub answers with status 202 and the run's ID and URL;
use C<run_url> to follow the run's status and conclusion. The run is
not always an Actions workflow run.

When the update starts no run, GitHub answers with status 200 and an
empty object. Every field here is optional, so that also makes an
object, with no fields.

It comes from these API schemas:

=over 4

=item * C<code-quality-setup-update-response>

=back

=over 4

=item * new( HASH_REF )

Create a new response from HASH_REF, a code quality setup update
response as GitHub sends it. It warns about each key that is not a
response field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * run_id

An integer. The ID of the run the update started, such as C<42>.

=item * run_url

A URL. The API URL of the run the update started, such as
C<https://api.github.com/repos/octocat/hello-world/actions/runs/42>.
It has the run's status and conclusion.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for code quality

L<https://docs.github.com/en/rest/code-quality/code-quality?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<code-quality-setup-update-response> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
