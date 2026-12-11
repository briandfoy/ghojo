package Ghojo::Type::Repository::DependabotRunnerSettings;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		runner_group
		runner_labels
		runner_type
		);
	}

sub _required ( $class ) {
	qw(
		runner_group
		runner_labels
		runner_type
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

Ghojo::Type::Repository::DependabotRunnerSettings - the runner Dependabot uses for a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::DependabotRunnerSettings;

	my $settings = Ghojo::Type::Repository::DependabotRunnerSettings->new( {
		runner_type   => 'labeled',
		runner_labels => [ 'dependabot' ],
		runner_group  => 'dependabot-runners',
		} );

	say $settings->runner_type;   # labeled
	say $settings->runner_group;  # dependabot-runners

=head1 DESCRIPTION

This represents the runner Dependabot uses for a repository: standard
GitHub-hosted runners, or labeled runners with their label and an
optional runner group. It matches the repository's code security
settings page. Getting or setting
C</repos/{owner}/{repo}/dependabot/runner-settings> returns one of
these.

It comes from these API schemas:

=over 4

=item * C<dependabot-runner-settings>

=back

=over 4

=item * new( HASH_REF )

Create new runner settings from HASH_REF, the settings as GitHub sends
them. It warns about each key that is not a runner settings field and
leaves it out. If HASH_REF does not have one of C<runner_group>,
C<runner_labels>, or C<runner_type>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * runner_group

A string, or C<undef>. The runner group Dependabot uses, or C<undef>
for no group.

=item * runner_labels

An array reference of strings. The runner labels Dependabot uses. It
is empty for C<standard> runners.

=item * runner_type

One of C<standard> or C<labeled>. It is C<labeled> when Dependabot
runs on labeled runners. Labeled runners take effect only for private
and internal repositories with GitHub Actions turned on; otherwise
this is C<standard>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for Dependabot runner settings

L<https://docs.github.com/en/rest/dependabot/runner-settings?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<dependabot-runner-settings> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
