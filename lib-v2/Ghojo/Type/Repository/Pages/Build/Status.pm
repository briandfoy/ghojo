package Ghojo::Type::Repository::Pages::Build::Status;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		status
		url
		);
	}

sub _required ( $class ) {
	qw(
		status
		url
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

Ghojo::Type::Repository::Pages::Build::Status - the status of a GitHub Pages build request

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Pages::Build::Status;

	my $build = Ghojo::Type::Repository::Pages::Build::Status->new( {
		url    => 'https://api.github.com/repos/github/hello-world/pages/builds/latest',
		status => 'queued',
		} );

	say $build->status;  # queued

=head1 DESCRIPTION

This represents the answer to a request for a GitHub Pages build. It
has only the build's status and the API URL of the latest build.
Requesting a build with C<POST /repos/{owner}/{repo}/pages/builds>
returns one of these. See L<Ghojo::Type::Repository::Pages::Build>
for a full build.

It comes from these API schemas:

=over 4

=item * C<page-build-status>

=back

=over 4

=item * new( HASH_REF )

Create a new build status from HASH_REF, a build status as GitHub
sends it. It warns about each key that is not a build status field
and leaves it out. If HASH_REF does not have one of C<status> or
C<url>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * status

A string. The state of the build, such as C<queued>.

=item * url

A URL. The API URL of the latest build, such as
C<https://api.github.com/repos/github/hello-world/pages/builds/latest>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub Pages

L<https://docs.github.com/en/rest/pages/pages?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<page-build-status> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
