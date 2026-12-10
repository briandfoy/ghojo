package Ghojo::Type::Repository::CodeScanningAlert::Autofix;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		description
		started_at
		status
		);
	}

sub _required ( $class ) {
	qw(
		description
		started_at
		status
		);
	}

sub _datetime_fields ( $class ) { qw(started_at) }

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

Ghojo::Type::Repository::CodeScanningAlert::Autofix - the autofix for a code scanning alert

=head1 SYNOPSIS

	use Ghojo::Type::Repository::CodeScanningAlert::Autofix;

	my $autofix = Ghojo::Type::Repository::CodeScanningAlert::Autofix->new( {
		status      => 'success',
		description => 'This fixes an XSS vulnerability by escaping the user input.',
		started_at  => '2024-02-14T12:29:18Z',
		} );

	say $autofix->status;       # success
	say $autofix->description;  # This fixes an XSS vulnerability ...

=head1 DESCRIPTION

This represents the state of the Copilot autofix for a code scanning
alert on a repository's default branch. Getting the autofix with
C<GET /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/autofix>
returns one of these, and so does creating one with C<POST> to the
same path. While GitHub is still making the autofix, its C<status> is
C<pending> and its C<description> is C<undef>.

It comes from these API schemas:

=over 4

=item * C<code-scanning-autofix>

=back

=over 4

=item * new( HASH_REF )

Create a new autofix from HASH_REF, an autofix as GitHub sends it. It
warns about each key that is not an autofix field and leaves it out.
If HASH_REF does not have one of C<description>, C<started_at>, or
C<status>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * description

A string, or C<undef>. What the autofix changes, such as
C<This fixes an XSS vulnerability by escaping the user input.> It is
C<undef> until the autofix is ready.

=item * started_at

A L<Ghojo::Type::Value::DateTime>. When GitHub started making the
autofix.

=item * status

One of C<pending>, C<error>, C<success>, or C<outdated>. The state of
the autofix.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for code scanning

L<https://docs.github.com/en/rest/code-scanning/code-scanning?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<code-scanning-autofix> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
