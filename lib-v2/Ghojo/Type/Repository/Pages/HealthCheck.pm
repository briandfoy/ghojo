package Ghojo::Type::Repository::Pages::HealthCheck;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		alt_domain
		domain
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Pages::HealthCheck - a DNS health check for a GitHub Pages site

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Pages::HealthCheck;

	my $check = Ghojo::Type::Repository::Pages::HealthCheck->new( {
		domain => {
			host     => 'example.com',
			is_valid => true,
			},
		alt_domain => undef,
		} );

	say $check->domain->{host};  # example.com

=head1 DESCRIPTION

This represents what GitHub found when it checked the DNS of a GitHub
Pages site's custom domain. Getting C</repos/{owner}/{repo}/pages/health>
returns one of these. While GitHub is still running the check, it
answers 202 with an empty object, which becomes one of these with no
fields.

It comes from these API schemas:

=over 4

=item * C<pages-health-check>

=item * C<empty-object>, for the 202 answer

=back

=over 4

=item * new( HASH_REF )

Create a new health check from HASH_REF, a health check as GitHub
sends it. It warns about each key that is not a health check field and
leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * alt_domain

A hash reference, or C<undef>. The same checks as C<domain>, for the
alternate name of the custom domain, such as C<www.example.com> for
C<example.com>.

=item * domain

A hash reference. The checks for the custom domain. It has C<host>,
C<uri>, and C<nameservers> as strings; C<reason>, C<https_error>, and
C<caa_error> as strings or C<undef>; and booleans, some of which may
be C<undef>: C<dns_resolves>, C<is_proxied>, C<is_cloudflare_ip>,
C<is_fastly_ip>, C<is_old_ip_address>, C<is_a_record>,
C<has_cname_record>, C<has_mx_records_present>, C<is_valid_domain>,
C<is_apex_domain>, C<should_be_a_record>,
C<is_cname_to_github_user_domain>,
C<is_cname_to_pages_dot_github_dot_com>, C<is_cname_to_fastly>,
C<is_pointed_to_github_pages_ip>, C<is_non_github_pages_ip_present>,
C<is_pages_domain>, C<is_served_by_pages>, C<is_valid>,
C<responds_to_https>, C<enforces_https>, and C<is_https_eligible>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub Pages

L<https://docs.github.com/en/rest/pages/pages?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<pages-health-check> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
