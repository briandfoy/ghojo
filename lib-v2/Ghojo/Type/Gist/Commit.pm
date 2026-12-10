package Ghojo::Type::Gist::Commit;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		change_status
		committed_at
		url
		user
		version
		);
	}

sub _user_fields ( $class ) { qw(user) }

sub _datetime_fields ( $class ) { qw(committed_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Gist::Commit - one revision of a gist

=head1 SYNOPSIS

	use Ghojo::Type::Gist::Commit;

	my $commit = Ghojo::Type::Gist::Commit->new( {
		version       => '57a7f021a713b1c5a6a199b54cc514735d2d462f',
		committed_at  => '2010-04-14T02:15:15Z',
		change_status => { total => 180, additions => 180, deletions => 0 },
		} );

	say $commit->version;                     # 57a7f021a713b1c5a6a199b54cc514735d2d462f
	say $commit->change_status->{additions};  # 180

=head1 DESCRIPTION

This represents one revision of a gist. A gist is a git repository,
and each change to its files is a commit in it. The revision's
C<version> is that commit's SHA, which gets that revision of the gist.

Revisions come from the C</gists/{gist_id}/commits> endpoint, which
lists a gist's revisions, and from the C<history> of a full
L<Ghojo::Type::Gist>.

It comes from these API schemas:

=over 4

=item * C<gist-commit>

=back

The C<history> items of the C<gist-simple> schema have the same fields,
though that schema doesn't define them.

=over 4

=item * new( HASH_REF )

Create a new revision from HASH_REF, a gist revision as GitHub sends
it. It warns about each key that is not a revision field and leaves it
out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * change_status

A hash of how many lines the revision changed: C<additions>,
C<deletions>, and their C<total>.

=item * committed_at

A L<Ghojo::Type::Value::DateTime>. When the revision was made.

=item * url

A URL. The API URL for the gist as of this revision.

=item * user

A L<Ghojo::Type::User>. The account that made the revision, or
C<undef> if GitHub doesn't say.

=item * version

A string. The SHA of the revision's commit.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::User>

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for gists, including the one that lists a gist's revisions

L<https://docs.github.com/en/rest/gists/gists?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<gist-commit> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
