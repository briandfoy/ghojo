package Ghojo::Type::Repository::Release::Notes;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		body
		name
		);
	}

sub _required ( $class ) {
	qw(
		body
		name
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

Ghojo::Type::Repository::Release::Notes - release notes that GitHub generates

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Release::Notes;

	my $notes = Ghojo::Type::Repository::Release::Notes->new( {
		name => 'Release v1.0.0 is now available!',
		body => "## What's Changed\n* Fix the parser by \@monalisa\n",
		} );

	say $notes->name;  # Release v1.0.0 is now available!
	say $notes->body;

=head1 DESCRIPTION

This represents the name and body that GitHub generates for a release,
such as the changes since the last release and the people who
contributed. GitHub does not save them; use them when you create a
release. Generating release notes with
C</repos/{owner}/{repo}/releases/generate-notes> returns one of these.

It comes from these API schemas:

=over 4

=item * C<release-notes-content>

=back

=over 4

=item * new( HASH_REF )

Create new release notes from HASH_REF, release notes as GitHub sends
them. It warns about each key that is not a release notes field and
leaves it out. If HASH_REF does not have one of C<body> or C<name>, it
warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * body

A string. The text of the release notes, in Markdown.

=item * name

A string. The generated name of the release, such as
C<Release v1.0.0 is now available!>.

=back

=head1 SEE ALSO

=over 4

=item * Automatically generated release notes

L<https://docs.github.com/en/repositories/releasing-projects-on-github/automatically-generated-release-notes>

=item * The REST endpoints for releases

L<https://docs.github.com/en/rest/releases/releases?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<release-notes-content> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
