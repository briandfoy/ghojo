package Ghojo::Type::Organization::HostedRunner::Limits;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		public_ips
		);
	}

sub _required ( $class ) {
	qw(
		public_ips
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

Ghojo::Type::Organization::HostedRunner::Limits - an organization's limits for GitHub-hosted runners

=head1 SYNOPSIS

	use Ghojo::Type::Organization::HostedRunner::Limits;

	my $limits = Ghojo::Type::Organization::HostedRunner::Limits->new( {
		public_ips => { maximum => 50, current_usage => 17 },
		} );

	say $limits->public_ips->{maximum};        # 50
	say $limits->public_ips->{current_usage};  # 17

=head1 DESCRIPTION

This represents the limits on an organization's GitHub-hosted runners,
and how much of each the organization uses. Getting them with
C</orgs/{org}/actions/hosted-runners/limits> returns one of these.

It comes from these API schemas:

=over 4

=item * C<actions-hosted-runner-limits>

=back

=over 4

=item * new( HASH_REF )

Create a new limits object from HASH_REF, the limits as GitHub sends
them. It warns about each key that is not a limits field and leaves it
out. If HASH_REF does not have C<public_ips>, it warns and returns
nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * public_ips

A hash reference. The limit on static public IP addresses, with the
keys C<maximum>, the most the organization's hosted runners can use,
and C<current_usage>, the number they use now.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub-hosted runners

L<https://docs.github.com/en/rest/actions/hosted-runners?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions-hosted-runner-limits> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
