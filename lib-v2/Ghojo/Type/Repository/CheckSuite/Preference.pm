package Ghojo::Type::Repository::CheckSuite::Preference;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		preferences
		repository
		);
	}

sub _required ( $class ) {
	qw(
		preferences
		repository
		);
	}

sub _repository_fields ( $class ) { qw(repository) }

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

Ghojo::Type::Repository::CheckSuite::Preference - a repository's preferences for check suites

=head1 SYNOPSIS

	use Ghojo::Type::Repository::CheckSuite::Preference;

	my $preference = Ghojo::Type::Repository::CheckSuite::Preference->new( {
		preferences => {
			auto_trigger_checks => [
				{ app_id => 2, setting => true },
				],
			},
		repository  => { id => 1296269, full_name => 'octocat/Hello-World' },
		} );

	say $preference->repository->full_name;  # octocat/Hello-World

=head1 DESCRIPTION

This represents a repository's preferences for check suites: for each
GitHub App, whether GitHub makes a check suite for it automatically
when someone pushes code. Updating the preferences with
C</repos/{owner}/{repo}/check-suites/preferences> returns one of these.

It comes from these API schemas:

=over 4

=item * C<check-suite-preference>

=back

=over 4

=item * new( HASH_REF )

Create a new check suite preference from HASH_REF, the preferences as
GitHub sends them. It warns about each key that is not a check suite
preference field and leaves it out. If HASH_REF does not have one of
C<preferences> or C<repository>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * preferences

A hash reference. Its C<auto_trigger_checks> key, when it is there, is
an array reference of hash references, one for each GitHub App, with
the keys C<app_id>, the app's ID, and C<setting>, a boolean that says
whether GitHub makes a check suite for that app automatically.

=item * repository

A L<Ghojo::Type::Repository>. The repository the preferences belong
to, with the fields of a minimal repository.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository>

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for check suites

L<https://docs.github.com/en/rest/checks/suites?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<check-suite-preference> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
