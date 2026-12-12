package Ghojo::Type::Organization::HostedRunner::CuratedImage;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		display_name
		id
		platform
		size_gb
		source
		);
	}

sub _required ( $class ) {
	qw(
		display_name
		id
		platform
		size_gb
		source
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

Ghojo::Type::Organization::HostedRunner::CuratedImage - a GitHub-owned or partner image for GitHub-hosted runners

=head1 SYNOPSIS

	use Ghojo::Type::Organization::HostedRunner::CuratedImage;

	my $image = Ghojo::Type::Organization::HostedRunner::CuratedImage->new( {
		id           => 'ubuntu-20.04',
		platform     => 'linux-x64',
		size_gb      => 86,
		display_name => '20.04',
		source       => 'github',
		} );

	say $image->id;      # ubuntu-20.04
	say $image->source;  # github

=head1 DESCRIPTION

This represents an image, made by GitHub or by one of its partners,
that an organization can use for a GitHub-hosted runner. Listing the
images with C</orgs/{org}/actions/hosted-runners/images/github-owned>
or C</orgs/{org}/actions/hosted-runners/images/partner> returns a list
of these.

It comes from these API schemas:

=over 4

=item * C<actions-hosted-runner-curated-image>

=back

=over 4

=item * new( HASH_REF )

Create a new image from HASH_REF, an image as GitHub sends it. It
warns about each key that is not an image field and leaves it out. If
HASH_REF does not have one of C<display_name>, C<id>, C<platform>,
C<size_gb>, or C<source>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * display_name

A string. The name of the image to show people, such as C<20.04>.

=item * id

A string. The ID of the image, such as C<ubuntu-20.04>. Give it as
C<image> when you create a hosted runner.

=item * platform

A string. The operating system of the image, such as C<linux-x64>.

=item * size_gb

An integer. The size of the image, in gigabytes.

=item * source

One of C<github>, C<partner>, or C<custom>. Who provides the image.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub-hosted runners

L<https://docs.github.com/en/rest/actions/hosted-runners?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions-hosted-runner-curated-image> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
