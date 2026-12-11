package Ghojo::Type::Repository::CodeScanningDefaultSetup::UpdateResponse;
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

Ghojo::Type::Repository::CodeScanningDefaultSetup::UpdateResponse - the run that applies a change to a repository's code scanning default setup

=head1 SYNOPSIS

	use Ghojo::Type::Repository::CodeScanningDefaultSetup::UpdateResponse;

	my $response = Ghojo::Type::Repository::CodeScanningDefaultSetup::UpdateResponse->new( {
		run_id  => 42,
		run_url => 'https://api.github.com/repos/octoorg/octocat/actions/runs/42',
		} );

	say $response->run_id;   # 42
	say $response->run_url;  # https://api.github.com/repos/octoorg/octocat/actions/runs/42

=head1 DESCRIPTION

This represents the run GitHub starts when you change a repository's
code scanning default setup with
C<PATCH /repos/{owner}/{repo}/code-scanning/default-setup>. GitHub
sends it with a C<202> status when the change starts a run. Use
C<run_url> to follow the run; it is not always an Actions workflow run.

It comes from these API schemas:

=over 4

=item * C<code-scanning-default-setup-update-response>

=back

=over 4

=item * new( HASH_REF )

Create a new update response from HASH_REF, an update response as
GitHub sends it. It warns about each key that is not an update
response field and leaves it out. No field is required, so an empty
HASH_REF makes an object with no fields.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * run_id

An integer. The ID of the run that applies the change, such as C<42>.

=item * run_url

A URL. The API URL of the run, such as
C<https://api.github.com/repos/octoorg/octocat/actions/runs/42>. Its
response has a status and a conclusion.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for code scanning

L<https://docs.github.com/en/rest/code-scanning/code-scanning?apiVersion=2026-03-10#update-a-code-scanning-default-setup-configuration>

=item * GitHub's OpenAPI description of the REST API, which defines the C<code-scanning-default-setup-update-response> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
