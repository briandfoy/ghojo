package Ghojo::Type::Repository::HashAlgorithm;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		hash_algorithm
		);
	}

sub _required ( $class ) {
	qw(
		hash_algorithm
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

Ghojo::Type::Repository::HashAlgorithm - the Git hash algorithm a repository uses

=head1 SYNOPSIS

	use Ghojo::Type::Repository::HashAlgorithm;

	my $hash = Ghojo::Type::Repository::HashAlgorithm->new( {
		hash_algorithm => 'sha1',
		} );

	say $hash->hash_algorithm;  # sha1

=head1 DESCRIPTION

This represents the hash algorithm Git uses for a repository's object
IDs: SHA-1, as most repositories have, or SHA-256. Getting it with
C</repos/{owner}/{repo}/hash-algorithm> returns one of these.

It comes from these API schemas:

=over 4

=item * C<repository-hash-algorithm>

=back

=over 4

=item * new( HASH_REF )

Create a new hash algorithm answer from HASH_REF, the answer as GitHub
sends it. It warns about each key that is not one of its fields and
leaves it out. If HASH_REF does not have C<hash_algorithm>, it warns
and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * hash_algorithm

One of C<sha1> or C<sha256>. The Git hash algorithm the repository
uses.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for repositories

L<https://docs.github.com/en/rest/repos/repos?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<repository-hash-algorithm> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
