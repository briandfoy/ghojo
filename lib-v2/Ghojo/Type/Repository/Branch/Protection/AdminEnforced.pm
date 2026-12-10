package Ghojo::Type::Repository::Branch::Protection::AdminEnforced;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		enabled
		url
		);
	}

sub _required ( $class ) {
	qw(
		enabled
		url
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

Ghojo::Type::Repository::Branch::Protection::AdminEnforced - whether a branch protection setting is on

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Branch::Protection::AdminEnforced;

	my $setting = Ghojo::Type::Repository::Branch::Protection::AdminEnforced->new( {
		url     => 'https://api.github.com/repos/octocat/Hello-World/branches/master/protection/enforce_admins',
		enabled => true,
		} );

	say $setting->enabled ? 'on' : 'off';

=head1 DESCRIPTION

This represents one branch protection setting that is only on or off.
Turning on admin enforcement with
C</repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins>
returns one of these, and so does turning on required commit
signatures with
C</repos/{owner}/{repo}/branches/{branch}/protection/required_signatures>.

It comes from these API schemas:

=over 4

=item * C<protected-branch-admin-enforced>

=back

=over 4

=item * new( HASH_REF )

Create a new setting from HASH_REF, a setting as GitHub sends it. It
warns about each key that is not a setting field and leaves it out.
If HASH_REF does not have one of C<enabled> or C<url>, it warns and
returns nothing.

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * enabled

A boolean. Whether the setting is on.

=item * url

A string. The API URL of the setting, such as
C<https://api.github.com/repos/octocat/Hello-World/branches/master/protection/enforce_admins>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for protected branches

L<https://docs.github.com/en/rest/branches/branch-protection?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<protected-branch-admin-enforced> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
