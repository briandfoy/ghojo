package Ghojo::Type::Repository::Pages::Build;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		commit
		created_at
		duration
		error
		pusher
		status
		updated_at
		url
		);
	}

sub _required ( $class ) {
	qw(
		commit
		created_at
		duration
		error
		pusher
		status
		updated_at
		url
		);
	}

sub _user_fields ( $class ) { qw(pusher) }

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

Ghojo::Type::Repository::Pages::Build - a GitHub Pages build

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Pages::Build;

	my $build = Ghojo::Type::Repository::Pages::Build->new( $hash_from_json );

	say $build->status;            # built
	say $build->commit;            # 351391cdcb88ffae71ec3028c91f375a8036a26b
	say $build->pusher->login;     # octocat

=head1 DESCRIPTION

This represents one build of a repository's GitHub Pages site.
Getting a build, or the latest build, under
C</repos/{owner}/{repo}/pages/builds> returns one of these, and
listing the builds returns a list of them.

It comes from these API schemas:

=over 4

=item * C<page-build>

=back

=over 4

=item * new( HASH_REF )

Create a new Pages build from HASH_REF, a Pages build as GitHub sends
it. It warns about each key that is not a Pages build field and leaves
it out. C<pusher> comes back as a L<Ghojo::Type::User>, and the
timestamps as L<Ghojo::Type::Value::DateTime> objects. If HASH_REF does
not have every one of the fields below, it warns and returns nothing.
A field that is C<undef> stays C<undef>.

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * commit

A string. The SHA of the commit that was built.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the build started.

=item * duration

An integer. How long the build took, in milliseconds.

=item * error

A hash reference with the key C<message>: the error message, or
C<undef> if the build did not fail.

=item * pusher

A L<Ghojo::Type::User>, or C<undef>. The user whose push started the
build.

=item * status

A string. The status of the build, such as C<built>, C<building>, or
C<errored>.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the build last changed.

=item * url

A URL. The API address of the build, such as
C<https://api.github.com/repos/github/developer.github.com/pages/builds/5472601>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub Pages

L<https://docs.github.com/en/rest/pages/pages?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<page-build> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
