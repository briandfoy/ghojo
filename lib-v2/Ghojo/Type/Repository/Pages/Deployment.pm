package Ghojo::Type::Repository::Pages::Deployment;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		id
		page_url
		preview_url
		status_url
		);
	}

sub _required ( $class ) {
	qw(
		id
		page_url
		status_url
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

Ghojo::Type::Repository::Pages::Deployment - a GitHub Pages deployment

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Pages::Deployment;

	my $deployment = Ghojo::Type::Repository::Pages::Deployment->new( {
		id         => '4fd754f7e594640989b406850d0bc8f06a121251',
		status_url => 'https://api.github.com/repos/github/developer.github.com/pages/deployments/4fd754f7e594640989b406850d0bc8f06a121251/status',
		page_url   => 'developer.github.com',
		} );

	say $deployment->id;        # 4fd754f7e594640989b406850d0bc8f06a121251
	say $deployment->page_url;  # developer.github.com

=head1 DESCRIPTION

This represents a GitHub Pages deployment that a repository started.
Creating one with C</repos/{owner}/{repo}/pages/deployments> returns
one of these.

It comes from these API schemas:

=over 4

=item * C<page-deployment>

=back

=over 4

=item * new( HASH_REF )

Create a new Pages deployment from HASH_REF, a Pages deployment as
GitHub sends it. It warns about each key that is not a Pages
deployment field and leaves it out. If HASH_REF does not have one of
C<id>, C<page_url>, or C<status_url>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * id

An integer or a string. The ID of the deployment, which is the Git
SHA of the deployed commit.

=item * page_url

A string. The URL of the deployed GitHub Pages site, such as
C<developer.github.com>.

=item * preview_url

A string. The URL of the deployed GitHub Pages preview, such as
C<monalisa-1231a2312sa32-23sda74.drafts.github.io>.

=item * status_url

A string. The API URL that reports the status of the deployment.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub Pages

L<https://docs.github.com/en/rest/pages/pages?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<page-deployment> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
