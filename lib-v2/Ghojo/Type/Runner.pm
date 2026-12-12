package Ghojo::Type::Runner;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

use Ghojo::Type::Runner::Label;

sub _accepts ( $class ) {
	qw(
		busy
		ephemeral
		id
		labels
		name
		os
		runner_group_id
		status
		version
		);
	}

sub _required ( $class ) {
	qw(
		busy
		id
		labels
		name
		os
		status
		);
	}

sub _validate ( $self ) {
	foreach my $field ( $self->_required ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required key <$field>";
		return false;
		}

	$self->{labels} = [ map { Ghojo::Type::Runner::Label->new( $_ ) } $self->{labels}->@* ]
		if defined $self->{labels};
	return true;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Runner - a self-hosted runner

=head1 SYNOPSIS

	use Ghojo::Type::Runner;

	my $runner = Ghojo::Type::Runner->new( {
		id     => 23,
		name   => 'MBP',
		os     => 'macos',
		status => 'online',
		busy   => true,
		labels => [
			{ id => 5, name => 'self-hosted', type => 'read-only' },
			],
		} );

	say $runner->name;              # MBP
	say $runner->labels->[0]->name; # self-hosted

=head1 DESCRIPTION

This represents a self-hosted runner, a machine that an organization or
a repository sets up to run its GitHub Actions jobs. Getting one with
C</orgs/{org}/actions/runners/{runner_id}> or
C</repos/{owner}/{repo}/actions/runners/{runner_id}> returns one of
these, listing the runners returns a list of these, and a
L<Ghojo::Type::Runner::JitConfig> has one.

It comes from these API schemas:

=over 4

=item * C<runner>

=back

=over 4

=item * new( HASH_REF )

Create a new runner from HASH_REF, a runner as GitHub sends it. It
warns about each key that is not a runner field and leaves it out. If
HASH_REF does not have one of C<busy>, C<id>, C<labels>, C<name>,
C<os>, or C<status>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * busy

A boolean. Whether the runner is running a job now.

=item * ephemeral

A boolean. Whether the runner takes only one job and then goes away.

=item * id

An integer. The ID of the runner.

=item * labels

An array reference of L<Ghojo::Type::Runner::Label> objects, the
runner's labels.

=item * name

A string. The name of the runner, such as C<MBP>.

=item * os

A string. The operating system of the runner, such as C<macos>.

=item * runner_group_id

An integer. The ID of the runner group the runner belongs to.

=item * status

A string. The status of the runner, such as C<online> or C<offline>.

=item * version

A string, or C<undef>. The version of the GitHub Actions runner
software, such as C<2.323.0>. It is C<undef> until the runner has
connected to GitHub at least once.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for self-hosted runners

L<https://docs.github.com/en/rest/actions/self-hosted-runners?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<runner> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
