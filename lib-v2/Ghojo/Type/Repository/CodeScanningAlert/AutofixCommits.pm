package Ghojo::Type::Repository::CodeScanningAlert::AutofixCommits;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		sha
		target_ref
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::CodeScanningAlert::AutofixCommits - the commit that holds a code scanning autofix

=head1 SYNOPSIS

	use Ghojo::Type::Repository::CodeScanningAlert::AutofixCommits;

	my $commit = Ghojo::Type::Repository::CodeScanningAlert::AutofixCommits->new( {
		target_ref => 'refs/heads/main',
		sha        => '178f4f6090b3fccad4a65b3e83d076a622d59652',
		} );

	say $commit->target_ref;  # refs/heads/main
	say $commit->sha;         # 178f4f6090b3fccad4a65b3e83d076a622d59652

=head1 DESCRIPTION

This represents the commit GitHub made when it committed the Copilot
autofix for a code scanning alert. Committing an autofix with
C</repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/autofix/commits>
returns one of these.

It comes from these API schemas:

=over 4

=item * C<code-scanning-autofix-commits-response>

=back

=over 4

=item * new( HASH_REF )

Create a new autofix commit from HASH_REF, an autofix commit as GitHub
sends it. It warns about each key that is not an autofix commit field
and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * sha

A string. The SHA of the commit that has the autofix, such as
C<178f4f6090b3fccad4a65b3e83d076a622d59652>.

=item * target_ref

A string. The Git reference of the branch that got the commit, such
as C<refs/heads/main>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for code scanning

L<https://docs.github.com/en/rest/code-scanning/code-scanning?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<code-scanning-autofix-commits-response> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
