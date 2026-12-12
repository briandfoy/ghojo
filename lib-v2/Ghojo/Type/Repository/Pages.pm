package Ghojo::Type::Repository::Pages;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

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

sub _required ( $class ) {
	qw(
		cname
		custom_404
		public
		status
		url
		);
	}

sub _datetime_fields ( $class ) { qw(pending_domain_unverified_at) }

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

Ghojo::Type::Repository::Pages - a GitHub Pages site

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Pages;

	my $pages = Ghojo::Type::Repository::Pages->new( {
		url        => 'https://api.github.com/repos/github/developer.github.com/pages',
		status     => 'built',
		cname      => 'developer.github.com',
		custom_404 => false,
		public     => true,
		source     => { branch => 'master', path => '/' },
		} );

	say $pages->status;            # built
	say $pages->source->{branch};  # master

=head1 DESCRIPTION

This represents the GitHub Pages site of a repository: where it is
built from, its custom domain, and its HTTPS settings. Getting or
creating the site with C</repos/{owner}/{repo}/pages> returns one of
these.

It comes from these API schemas:

=over 4

=item * C<page>

=back

=over 4

=item * new( HASH_REF )

Create a new Pages site from HASH_REF, a Pages site as GitHub sends
it. It warns about each key that is not a Pages site field and leaves
it out. C<pending_domain_unverified_at> comes back as a
L<Ghojo::Type::Value::DateTime>. If HASH_REF does not have one of
C<cname>, C<custom_404>, C<public>, C<status>, or C<url>, it warns and
returns nothing. A field that is C<undef> stays C<undef>.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * build_type

One of C<legacy> or C<workflow>, or C<undef>. Whether GitHub builds
the site from a branch or a GitHub Actions workflow builds it.

=item * cname

A string, or C<undef>. The site's custom domain, such as
C<example.com>.

=item * custom_404

A boolean. Whether the site has its own 404 page.

=item * html_url

A URL. The web address of the site, such as C<https://example.com>.

=item * https_certificate

A hash reference. The site's HTTPS certificate, with the keys
C<state> (such as C<approved>), C<description> (such as
C<Certificate is approved>), C<domains> (an array reference of the
domain names it covers), and C<expires_at> (a date such as
C<2021-05-22>, as a string).

=item * https_enforced

A boolean. Whether the site is served only over HTTPS.

=item * pending_domain_unverified_at

A L<Ghojo::Type::Value::DateTime>, or C<undef>. When a pending
custom domain becomes unverified.

=item * protected_domain_state

One of C<pending>, C<verified>, or C<unverified>, or C<undef>. Whether
the custom domain is verified.

=item * public

A boolean. Whether anyone on the internet can see the site. If it is
false, only users who can read the repository can.

=item * source

A hash reference. Where the site is built from, with the keys
C<branch> (such as C<main>) and C<path> (C</> or C</docs>).

=item * status

One of C<built>, C<building>, or C<errored>, or C<undef>. The status
of the most recent build.

=item * url

A URL. The API address of the site, such as
C<https://api.github.com/repos/github/hello-world/pages>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub Pages

L<https://docs.github.com/en/rest/pages/pages?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<page>, C<pages-source-hash>, and C<pages-https-certificate> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
