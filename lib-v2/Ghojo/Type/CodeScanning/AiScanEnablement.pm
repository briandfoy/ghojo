package Ghojo::Type::CodeScanning::AiScanEnablement;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		pr_scan
		repository_scan
		);
	}

sub _required ( $class ) {
	qw(
		pr_scan
		);
	}

sub _validate ( $self ) {
	foreach my $field ( $self->_required ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required key <$field>";
		return false;
		}
	return true;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::CodeScanning::AiScanEnablement - whether AI Scan is enabled for a repository

=head1 SYNOPSIS

	use Ghojo::Type::CodeScanning::AiScanEnablement;

	my $scan = Ghojo::Type::CodeScanning::AiScanEnablement->new( {
		pr_scan         => 'enabled',
		repository_scan => 'disabled',
		} );

	say $scan->pr_scan;          # enabled
	say $scan->repository_scan;  # disabled

=head1 DESCRIPTION

This represents a repository's AI Scan setting: whether code scanning
uses AI Scan on pull requests, and whether it uses AI Scan on the whole
repository. Getting the setting with
C</repos/{owner}/{repo}/code-scanning/ai-scan> returns one of these,
and so does updating it with a C<PATCH> to the same path.

It comes from these API schemas:

=over 4

=item * C<code-scanning-ai-scan-enablement>

=back

=over 4

=item * new( HASH_REF )

Create a new AI Scan enablement from HASH_REF, the setting as GitHub
sends it. It warns about each key that is not an AI Scan enablement
field and leaves it out. If HASH_REF does not have C<pr_scan>, it
warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * pr_scan

A string, C<enabled> or C<disabled>. Whether AI Scan runs on the
repository's pull requests.

=item * repository_scan

A string, C<enabled> or C<disabled>. Whether AI Scan runs on the whole
repository.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for code scanning

L<https://docs.github.com/en/rest/code-scanning/code-scanning?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<code-scanning-ai-scan-enablement> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
