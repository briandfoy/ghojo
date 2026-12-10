package Ghojo::Type::Repository::CodeScanningSarifsReceipt;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		id
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::CodeScanningSarifsReceipt - the receipt for a SARIF upload

=head1 SYNOPSIS

	use Ghojo::Type::Repository::CodeScanningSarifsReceipt;

	my $receipt = Ghojo::Type::Repository::CodeScanningSarifsReceipt->new( {
		id  => '47177e22-5596-11eb-80a1-c1e54ef945c6',
		url => 'https://api.github.com/repos/octocat/hello-world/code-scanning/sarifs/47177e22-5596-11eb-80a1-c1e54ef945c6',
		} );

	say $receipt->id;   # 47177e22-5596-11eb-80a1-c1e54ef945c6

=head1 DESCRIPTION

This represents GitHub's receipt for a code scanning analysis uploaded
as SARIF data. Uploading one with
C</repos/{owner}/{repo}/code-scanning/sarifs> returns one of these.
GitHub processes the upload later; use the C<id> or C<url> to check
whether it has finished.

It comes from these API schemas:

=over 4

=item * C<code-scanning-sarifs-receipt>

=back

=over 4

=item * new( HASH_REF )

Create a new receipt from HASH_REF, a SARIF upload receipt as GitHub
sends it. It warns about each key that is not a receipt field and
leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * id

A string. The ID of the upload, such as
C<47177e22-5596-11eb-80a1-c1e54ef945c6>. Give it to
C</repos/{owner}/{repo}/code-scanning/sarifs/{sarif_id}> to get the
state of the upload.

=item * url

A URL. The API URL for checking the state of the upload, such as
C<https://api.github.com/repos/octocat/hello-world/code-scanning/sarifs/47177e22-5596-11eb-80a1-c1e54ef945c6>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for code scanning

L<https://docs.github.com/en/rest/code-scanning/code-scanning?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<code-scanning-sarifs-receipt> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
