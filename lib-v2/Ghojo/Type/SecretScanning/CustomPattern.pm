package Ghojo::Type::SecretScanning::CustomPattern;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		created_at
		custom_pattern_version
		end_delimiter
		id
		must_match
		must_not_match
		name
		pattern
		push_protection_enabled
		slug
		start_delimiter
		state
		updated_at
		);
	}

sub _required ( $class ) {
	qw(
		id
		name
		pattern
		push_protection_enabled
		slug
		state
		);
	}

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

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

Ghojo::Type::SecretScanning::CustomPattern - a secret scanning custom pattern

=head1 SYNOPSIS

	use Ghojo::Type::SecretScanning::CustomPattern;

	my $pattern = Ghojo::Type::SecretScanning::CustomPattern->new( {
		id                      => 1,
		name                    => 'Example Custom Pattern',
		pattern                 => 'updated_secret_[0-9A-Z]{16}',
		slug                    => 'example_custom_pattern',
		state                   => 'published',
		push_protection_enabled => true,
		} );

	say $pattern->name;   # Example Custom Pattern
	say $pattern->state;  # published

=head1 DESCRIPTION

This represents a custom pattern that secret scanning looks for in an
organization's or a repository's code. Bulk creating patterns with
C</orgs/{org}/secret-scanning/custom-patterns> or
C</repos/{owner}/{repo}/secret-scanning/custom-patterns> returns one
of these for each pattern it created.

It comes from these API schemas:

=over 4

=item * C<secret-scanning-custom-pattern>

=back

=over 4

=item * new( HASH_REF )

Create a new custom pattern from HASH_REF, a custom pattern as GitHub
sends it. It warns about each key that is not a custom pattern field
and leaves it out. If HASH_REF does not have one of C<id>, C<name>,
C<pattern>, C<push_protection_enabled>, C<slug>, or C<state>, it warns
and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the pattern was created.

=item * custom_pattern_version

A string, or C<undef>. The version of the pattern. Give it back when
you change or delete the pattern so that you don't overwrite someone
else's change.

=item * end_delimiter

A string, or C<undef>. The regular expression that must come right
after a secret.

=item * id

An integer. The custom pattern's ID.

=item * must_match

An array reference of strings, or C<undef>. Regular expressions that a
secret must match.

=item * must_not_match

An array reference of strings, or C<undef>. Regular expressions that a
secret must not match.

=item * name

A string. The name of the pattern, such as C<Example Custom Pattern>.

=item * pattern

A string. The regular expression that finds the secret.

=item * push_protection_enabled

A boolean. Whether push protection blocks pushes that hold a secret
this pattern finds.

=item * slug

A string. A URL-friendly name for the pattern, made from its name,
such as C<example_custom_pattern>.

=item * start_delimiter

A string, or C<undef>. The regular expression that must come right
before a secret.

=item * state

One of C<published> or C<unpublished>. Whether the pattern is
published.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the pattern last changed.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for secret scanning custom patterns

L<https://docs.github.com/en/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<secret-scanning-custom-pattern> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
