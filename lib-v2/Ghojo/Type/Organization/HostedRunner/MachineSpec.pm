package Ghojo::Type::Organization::HostedRunner::MachineSpec;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		cpu_cores
		id
		memory_gb
		storage_gb
		);
	}

sub _required ( $class ) {
	qw(
		cpu_cores
		id
		memory_gb
		storage_gb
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

Ghojo::Type::Organization::HostedRunner::MachineSpec - a machine size for GitHub-hosted runners

=head1 SYNOPSIS

	use Ghojo::Type::Organization::HostedRunner::MachineSpec;

	my $spec = Ghojo::Type::Organization::HostedRunner::MachineSpec->new( {
		id         => '4-core',
		cpu_cores  => 4,
		memory_gb  => 16,
		storage_gb => 150,
		} );

	say $spec->id;         # 4-core
	say $spec->memory_gb;  # 16

=head1 DESCRIPTION

This represents a machine size that an organization can pick for a
GitHub-hosted runner. Listing the machine sizes with
C</orgs/{org}/actions/hosted-runners/machine-sizes> returns a list of
these.

It comes from these API schemas:

=over 4

=item * C<actions-hosted-runner-machine-spec>

=back

=over 4

=item * new( HASH_REF )

Create a new machine spec from HASH_REF, a machine spec as GitHub
sends it. It warns about each key that is not a machine spec field
and leaves it out. If HASH_REF does not have one of C<cpu_cores>,
C<id>, C<memory_gb>, or C<storage_gb>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * cpu_cores

An integer. The number of CPU cores.

=item * id

A string. The name of the machine size, such as C<8-core>. Give it as
C<size> when you create a hosted runner.

=item * memory_gb

An integer. The memory, in gigabytes.

=item * storage_gb

An integer. The SSD storage, in gigabytes.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub-hosted runners

L<https://docs.github.com/en/rest/actions/hosted-runners?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions-hosted-runner-machine-spec> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
