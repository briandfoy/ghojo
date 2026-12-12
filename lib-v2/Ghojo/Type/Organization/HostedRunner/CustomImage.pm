package Ghojo::Type::Organization::HostedRunner::CustomImage;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		id
		latest_version
		name
		platform
		source
		state
		total_versions_size
		versions_count
		);
	}

sub _required ( $class ) {
	qw(
		id
		latest_version
		name
		platform
		source
		state
		total_versions_size
		versions_count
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

Ghojo::Type::Organization::HostedRunner::CustomImage - an organization's own image for GitHub-hosted runners

=head1 SYNOPSIS

	use Ghojo::Type::Organization::HostedRunner::CustomImage;

	my $image = Ghojo::Type::Organization::HostedRunner::CustomImage->new( {
		id                  => 1,
		platform            => 'linux-x64',
		name                => 'CustomImage',
		source              => 'custom',
		versions_count      => 4,
		total_versions_size => 200,
		latest_version      => '1.3.0',
		state               => 'Ready',
		} );

	say $image->name;            # CustomImage
	say $image->latest_version;  # 1.3.0

=head1 DESCRIPTION

This represents a custom image that an organization made for its
GitHub-hosted runners. Getting one with
C</orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}>
returns one of these, and listing them with
C</orgs/{org}/actions/hosted-runners/images/custom> returns a list of
these. Each image has versions, which are
L<Ghojo::Type::Organization::HostedRunner::CustomImage::Version>
objects.

It comes from these API schemas:

=over 4

=item * C<actions-hosted-runner-custom-image>

=back

=over 4

=item * new( HASH_REF )

Create a new custom image from HASH_REF, a custom image as GitHub
sends it. It warns about each key that is not a custom image field
and leaves it out. If HASH_REF does not have one of C<id>,
C<latest_version>, C<name>, C<platform>, C<source>, C<state>,
C<total_versions_size>, or C<versions_count>, it warns and returns
nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * id

An integer. The ID of the image. Give it as C<image> when you create
a hosted runner, and as C<image_definition_id> to get the image or
its versions.

=item * latest_version

A string. The newest version of the image, such as C<1.3.0>.

=item * name

A string. The name of the image to show people, such as
C<CustomImage>.

=item * platform

A string. The operating system of the image, such as C<linux-x64>.

=item * source

A string. Who provides the image, such as C<custom>.

=item * state

A string. The state of the image, such as C<Ready>.

=item * total_versions_size

An integer. The size of all of the image's versions together, in
gigabytes.

=item * versions_count

An integer. The number of versions the image has.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub-hosted runners

L<https://docs.github.com/en/rest/actions/hosted-runners?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions-hosted-runner-custom-image> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
