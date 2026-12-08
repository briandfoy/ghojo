package Ghojo::Type::Repository::Pages;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		build_type
		cname
		custom_404
		html_url
		https_certificate
		https_enforced
		pending_domain_unverified_at
		protected_domain_state
		public
		source
		status
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Pages - a GitHub Pages site

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<page>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * build_type

One of C<legacy>, C<workflow>. The process in which the Page will be built.

=item * cname

A string. The Pages site's custom domain.

=item * custom_404

A boolean. Whether the Page has a custom 404 page.

=item * html_url

A URL. The web address the Page can be accessed from.

=item * https_certificate

An object.

=item * https_enforced

A boolean. Whether https is enabled on the domain.

=item * pending_domain_unverified_at

A timestamp. The timestamp when a pending domain becomes unverified.

=item * protected_domain_state

One of C<pending>, C<verified>, C<unverified>. The state if the domain is verified.

=item * public

A boolean. Whether the GitHub Pages site is publicly visible.

=item * source

An object.

=item * status

One of C<built>, C<building>, C<errored>. The status of the most recent build of the Page.

=item * url

A URL. The API address for accessing this Page resource.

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
