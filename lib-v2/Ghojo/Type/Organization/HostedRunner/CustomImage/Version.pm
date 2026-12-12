package Ghojo::Type::Organization::HostedRunner::CustomImage::Version;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		created_on
		size_gb
		state
		state_details
		version
		);
	}

sub _required ( $class ) {
	qw(
		created_on
		size_gb
		state
		state_details
		version
		);
	}

sub _datetime_fields ( $class ) { qw(created_on) }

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

Ghojo::Type::Organization::HostedRunner::CustomImage::Version - a version of an organization's own image for GitHub-hosted runners

=head1 SYNOPSIS

	use Ghojo::Type::Organization::HostedRunner::CustomImage::Version;

	my $version = Ghojo::Type::Organization::HostedRunner::CustomImage::Version->new( {
		version       => '1.0.0',
		state         => 'Ready',
		size_gb       => 75,
		created_on    => '2024-11-08T20:39:01Z',
		state_details => 'None',
		} );

	say $version->version;  # 1.0.0
	say $version->state;    # Ready

=head1 DESCRIPTION

This represents one version of a custom image that an organization
made for its GitHub-hosted runners (see
L<Ghojo::Type::Organization::HostedRunner::CustomImage>). Getting one
with
C</orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions/{version}>
returns one of these, and listing them with
C</orgs/{org}/actions/hosted-runners/images/custom/{image_definition_id}/versions>
returns a list of these.

It comes from these API schemas:

=over 4

=item * C<actions-hosted-runner-custom-image-version>

=back

=over 4

=item * new( HASH_REF )

Create a new image version from HASH_REF, an image version as GitHub
sends it. It warns about each key that is not an image version field
and leaves it out. If HASH_REF does not have one of C<created_on>,
C<size_gb>, C<state>, C<state_details>, or C<version>, it warns and
returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * created_on

A L<Ghojo::Type::Value::DateTime>. When the version was made.

=item * size_gb

An integer. The size of the version, in gigabytes.

=item * state

A string. The state of the version, such as C<Ready>.

=item * state_details

A string. More about the state of the version, such as C<None>.

=item * version

A string. The version, such as C<1.0.0>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub-hosted runners

L<https://docs.github.com/en/rest/actions/hosted-runners?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions-hosted-runner-custom-image-version> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
