package Ghojo::Type::Runner::JitConfig;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

use Ghojo::Type::Runner;

sub _accepts ( $class ) {
	qw(
		encoded_jit_config
		runner
		);
	}

sub _required ( $class ) {
	qw(
		encoded_jit_config
		runner
		);
	}

sub _validate ( $self ) {
	foreach my $field ( $self->_required ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required key <$field>";
		return false;
		}

	$self->{runner} = Ghojo::Type::Runner->new( $self->{runner} ) if defined $self->{runner};
	return true;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Runner::JitConfig - the configuration for a just-in-time runner

=head1 SYNOPSIS

	use Ghojo::Type::Runner::JitConfig;

	my $jit = Ghojo::Type::Runner::JitConfig->new( {
		encoded_jit_config => 'abc123',
		runner             => {
			id   => 23,
			name => 'New runner',
			},
		} );

	say $jit->runner->name;       # New runner
	say $jit->encoded_jit_config; # abc123

=head1 DESCRIPTION

This represents the configuration GitHub makes for a new just-in-time
self-hosted runner: the runner it registered, and the configuration to
give the runner application when it starts. The
C</orgs/{org}/actions/runners/generate-jitconfig> and
C</repos/{owner}/{repo}/actions/runners/generate-jitconfig> endpoints
send it.

It comes from these API schemas:

=over 4

=item * the C<actions_runner_jitconfig> response, which has no schema
of its own in C<components/schemas>

=back

=over 4

=item * new( HASH_REF )

Create a new just-in-time runner configuration from HASH_REF, the
configuration as GitHub sends it. It warns about each key that is not
a field and leaves it out. If HASH_REF has no C<encoded_jit_config> or
no C<runner>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * encoded_jit_config

A string. The runner configuration, encoded in Base64. Give it to the
runner application when it starts. Keep it out of logs.

=item * runner

A L<Ghojo::Type::Runner>. The runner GitHub registered.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Runner>

=back

=head1 SEE ALSO

=over 4

=item * Self-hosted runners

L<https://docs.github.com/en/actions/hosting-your-own-runners/managing-self-hosted-runners/about-self-hosted-runners>

=item * The REST endpoints for self-hosted runners

L<https://docs.github.com/en/rest/actions/self-hosted-runners?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions_runner_jitconfig> response in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
