package Ghojo::Type::Runner::Application;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		architecture
		download_url
		filename
		os
		sha256_checksum
		temp_download_token
		);
	}

sub _required ( $class ) {
	qw(
		architecture
		download_url
		filename
		os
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

Ghojo::Type::Runner::Application - a download of the self-hosted runner software

=head1 SYNOPSIS

	use Ghojo::Type::Runner::Application;

	my $download = Ghojo::Type::Runner::Application->new( {
		os           => 'linux',
		architecture => 'x64',
		download_url => 'https://github.com/actions/runner/releases/download/v2.164.0/actions-runner-linux-x64-2.164.0.tar.gz',
		filename     => 'actions-runner-linux-x64-2.164.0.tar.gz',
		} );

	say $download->filename;  # actions-runner-linux-x64-2.164.0.tar.gz

=head1 DESCRIPTION

This represents one package of the GitHub Actions runner software that
you can download to set up a self-hosted runner, for one operating
system and architecture. Listing them with
C</orgs/{org}/actions/runners/downloads> or
C</repos/{owner}/{repo}/actions/runners/downloads> returns a list of
these.

It comes from these API schemas:

=over 4

=item * C<runner-application>

=back

=over 4

=item * new( HASH_REF )

Create a new runner download from HASH_REF, a runner download as
GitHub sends it. It warns about each key that is not a runner download
field and leaves it out. If HASH_REF does not have one of
C<architecture>, C<download_url>, C<filename>, or C<os>, it warns and
returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * architecture

A string. The processor architecture, such as C<x64> or C<arm64>.

=item * download_url

A URL. Where to download the package.

=item * filename

A string. The name of the package file, such as
C<actions-runner-linux-x64-2.164.0.tar.gz>.

=item * os

A string. The operating system, such as C<linux>, C<osx>, or C<win>.

=item * sha256_checksum

A string. The SHA-256 checksum of the package.

=item * temp_download_token

A string. A short-lived bearer token to download the package with, if
the download needs one.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for self-hosted runners

L<https://docs.github.com/en/rest/actions/self-hosted-runners?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<runner-application> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
