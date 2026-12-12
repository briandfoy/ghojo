package Ghojo::Type::Repository::Traffic::Path;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		count
		path
		title
		uniques
		);
	}

sub _required ( $class ) {
	qw(
		count
		path
		title
		uniques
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

Ghojo::Type::Repository::Traffic::Path - the views of one of a repository's most popular pages

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Traffic::Path;

	my $path = Ghojo::Type::Repository::Traffic::Path->new( {
		path    => '/github/hubot',
		title   => 'github/hubot: A customizable life embetterment robot.',
		count   => 3542,
		uniques => 2225,
		} );

	say $path->path;   # /github/hubot
	say $path->count;  # 3542

=head1 DESCRIPTION

This represents one of the ten pages of a repository that people
viewed most in the last 14 days, with how many times they viewed it.
C</repos/{owner}/{repo}/traffic/popular/paths> returns a list of
these.

It comes from these API schemas:

=over 4

=item * C<content-traffic>

=back

=over 4

=item * new( HASH_REF )

Create a new popular path from HASH_REF, a popular path as GitHub
sends it. It warns about each key that is not a popular path field
and leaves it out. If HASH_REF does not have one of C<count>, C<path>,
C<title>, or C<uniques>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * count

An integer. The number of times people viewed the page.

=item * path

A string. The path of the page on GitHub, such as C</github/hubot>.

=item * title

A string. The title of the page, such as
C<github/hubot: A customizable life embetterment robot.>

=item * uniques

An integer. The number of different people who viewed the page.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for repository traffic

L<https://docs.github.com/en/rest/metrics/traffic?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<content-traffic> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
