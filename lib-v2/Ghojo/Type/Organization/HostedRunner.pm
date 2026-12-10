package Ghojo::Type::Organization::HostedRunner;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		id
		image_details
		image_gen
		last_active_on
		machine_size_details
		maximum_runners
		name
		platform
		public_ip_enabled
		public_ips
		runner_group_id
		status
		);
	}

sub _required ( $class ) {
	qw(
		id
		image_details
		machine_size_details
		name
		platform
		public_ip_enabled
		status
		);
	}

sub _datetime_fields ( $class ) { qw(last_active_on) }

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

Ghojo::Type::Organization::HostedRunner - a GitHub-hosted runner for an organization

=head1 SYNOPSIS

	use Ghojo::Type::Organization::HostedRunner;

	my $runner = Ghojo::Type::Organization::HostedRunner->new( {
		id                   => 5,
		name                 => 'my-github-hosted-runner',
		image_details        => { id => 'ubuntu-20.04', source => 'github' },
		machine_size_details => { id => '4-core', cpu_cores => 4 },
		status               => 'Ready',
		platform             => 'linux-x64',
		public_ip_enabled    => false,
		} );

	say $runner->name;    # my-github-hosted-runner
	say $runner->status;  # Ready

=head1 DESCRIPTION

This represents a GitHub-hosted runner, sometimes called a larger
runner, that an organization pays for and that GitHub runs. Creating
one with C</orgs/{org}/actions/hosted-runners> returns one of these.

It comes from these API schemas:

=over 4

=item * C<actions-hosted-runner>

=back

=over 4

=item * new( HASH_REF )

Create a new hosted runner from HASH_REF, a hosted runner as GitHub
sends it. It warns about each key that is not a hosted runner field
and leaves it out. If HASH_REF does not have one of C<id>,
C<image_details>, C<machine_size_details>, C<name>, C<platform>,
C<public_ip_enabled>, or C<status>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * id

An integer. The hosted runner's ID.

=item * image_details

A hash reference, or C<undef>. The image the runner uses, with the
keys C<id> (such as C<ubuntu-20.04>), C<size_gb>, C<display_name>,
C<source> (one of C<github>, C<partner>, or C<custom>), and
C<version>.

=item * image_gen

A boolean. Whether the runner makes custom images.

=item * last_active_on

A L<Ghojo::Type::Value::DateTime>, or C<undef>. When the runner was
last used.

=item * machine_size_details

A hash reference. The machine the runner uses, with the keys C<id>
(such as C<8-core>, which is what you give as C<size> when you create
a runner), C<cpu_cores>, C<memory_gb>, and C<storage_gb>.

=item * maximum_runners

An integer. The most runners this one scales up to.

=item * name

A string. The name of the runner, such as
C<my-github-hosted-runner>.

=item * platform

A string. The operating system of the image, such as C<linux-x64>.

=item * public_ip_enabled

A boolean. Whether the runner has static public IP addresses.

=item * public_ips

An array reference of hash references, one for each public IP range,
with the keys C<enabled>, C<prefix> (such as C<20.80.208.150>), and
C<length>.

=item * runner_group_id

An integer. The ID of the runner group the runner belongs to.

=item * status

One of C<Ready>, C<Provisioning>, C<Shutdown>, C<Deleting>, or
C<Stuck>. The state of the runner.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub-hosted runners

L<https://docs.github.com/en/rest/actions/hosted-runners?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions-hosted-runner> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
